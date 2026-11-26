extends RefCounted

static func write_scene(root: Node, bounds: AABB, output_file: String, camera_mask: int = 0xFFFFF) -> Error:
	var nodes: Array[Node] = [root]
	var triangles: Array[Dictionary] = []
	var coverage := {"mesh_instances": 0, "surfaces": 0, "skinned_skipped": 0, "other_geometry_skipped": 0, "non_triangles_skipped": 0, "decals_in_bounds": 0, "compressed_surfaces": 0, "extra_material_passes": 0}
	while not nodes.is_empty():
		var node: Node = nodes.pop_back()
		nodes.append_array(node.get_children())
		var visual := node as VisualInstance3D
		if visual == null or not visual.is_visible_in_tree() or (visual.layers & camera_mask) == 0:
			continue
		if not bounds.intersects(visual.global_transform * visual.get_aabb()):
			continue
		if visual is Decal:
			coverage["decals_in_bounds"] += 1
			continue
		var instance := visual as MeshInstance3D
		if instance == null:
			if visual is GeometryInstance3D:
				coverage["other_geometry_skipped"] += 1
			continue
		if instance.mesh == null:
			continue
		if instance.skin != null:
			coverage["skinned_skipped"] += 1
			continue
		coverage["mesh_instances"] += 1
		var transform := instance.global_transform
		var mirrored := transform.basis.determinant() < 0.0
		for surface in instance.mesh.get_surface_count():
			if instance.mesh is ArrayMesh and (instance.mesh as ArrayMesh).surface_get_primitive_type(surface) != Mesh.PRIMITIVE_TRIANGLES:
				coverage["non_triangles_skipped"] += 1
				continue
			var arrays := instance.mesh.surface_get_arrays(surface)
			if arrays.size() < Mesh.ARRAY_MAX or not arrays[Mesh.ARRAY_VERTEX] is PackedVector3Array:
				coverage["non_triangles_skipped"] += 1
				continue
			var points: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
			var indices := PackedInt32Array()
			if arrays[Mesh.ARRAY_INDEX] is PackedInt32Array:
				indices = arrays[Mesh.ARRAY_INDEX]
			var count := indices.size() if not indices.is_empty() else points.size()
			if count % 3 != 0:
				coverage["non_triangles_skipped"] += 1
				continue
			coverage["surfaces"] += 1
			var material := instance.get_active_material(surface)
			var cull := "back"
			var depth := "standard"
			if material is BaseMaterial3D:
				var base := material as BaseMaterial3D
				cull = ["back", "front", "none"][base.cull_mode]
				if base.no_depth_test or base.transparency != BaseMaterial3D.TRANSPARENCY_DISABLED or base.depth_draw_mode != BaseMaterial3D.DEPTH_DRAW_OPAQUE_ONLY:
					depth = "custom"
			elif material != null:
				cull = "unknown"
				depth = "custom"
			if instance.material_overlay != null or (material != null and material.next_pass != null):
				coverage["extra_material_passes"] += 1
				depth = "custom"
			var grid := float(instance.get_meta("z_fight_grid_m", 0.0))
			if instance.mesh is ArrayMesh:
				var array_mesh := instance.mesh as ArrayMesh
				if (array_mesh.surface_get_format(surface) & Mesh.ARRAY_FLAG_COMPRESS_ATTRIBUTES) != 0:
					var cooked := RenderingServer.mesh_get_surface(array_mesh.get_rid(), surface)
					if cooked.has("aabb") and cooked["aabb"] is AABB:
						var size: Vector3 = (cooked["aabb"] as AABB).size
						grid = maxf(grid, (transform.basis.x.length()*size.x + transform.basis.y.length()*size.y + transform.basis.z.length()*size.z)/65535.0)
						coverage["compressed_surfaces"] += 1
			var id := str(instance.get_path()) + "/s" + str(surface) + "/t"
			var source := instance.mesh.resource_path
			if source.is_empty():
				source = instance.mesh.get_class()
			var material_name := ""
			if material != null:
				material_name = material.resource_name if not material.resource_name.is_empty() else material.get_class()
				if material is BaseMaterial3D and (material as BaseMaterial3D).albedo_texture != null:
					material_name += " " + (material as BaseMaterial3D).albedo_texture.resource_path
			for offset in range(0, count, 3):
				var tri: Array = []
				var tri_bounds := AABB()
				for corner in 3:
					var slot := offset + corner
					var index := indices[slot] if not indices.is_empty() else slot
					if index < 0 or index >= points.size():
						return ERR_INVALID_DATA
					var vertex := transform * points[index]
					tri_bounds = AABB(vertex, Vector3.ZERO) if corner == 0 else tri_bounds.expand(vertex)
					tri.append([vertex.x, vertex.y, vertex.z])
				if bounds.intersects(tri_bounds):
					triangles.append({"id": id + str(offset / 3), "points": tri, "cull": cull, "depth": depth, "mirrored": mirrored, "grid_m": grid, "source": source, "material": material_name})
	if triangles.is_empty():
		return ERR_DOES_NOT_EXIST
	var file := FileAccess.open(output_file, FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	file.store_string(JSON.stringify({"triangles": triangles, "coverage": coverage}))
	return file.get_error()
