class_name Cenario
extends RefCounted
## r8 (D033): um cenário é dados (res://dados/cenarios/<id>.json): salas, portas, mobília e, por tamanho P/M/G,
## quais salas existem e onde ficam a carroça, a estante e o painel. O Gerador espalha as provas pelas salas,
## a Sala monta a geometria e o robô de laboratório anda de sala em sala pelas portas (rota()).

static var _cache: Dictionary = {}
static var atual: Dictionary = {}     # o cenário do contrato em jogo (para o texto do laudo)


## r16 (D037): o cenário do contrato. Capítulo 1 (semanas 1–2) Forja, 2 (3–4) Moinho; depois do último
## cenário pronto, sorteia entre os que existem (Torre, Porto e Mansão ainda não existem).
static func existe(id: String) -> bool:
	return id != "" and FileAccess.file_exists("res://dados/cenarios/%s.json" % id)


static func da_semana(semana: int, seed_c: int) -> String:
	var lab_c := str(Jogo.lab.get("cenario", ""))
	if existe(lab_c):
		return lab_c
	var id := Narrativa.cenario_do_capitulo(Narrativa.capitulo_n(semana))
	if existe(id):
		return id
	var prontos := ["forja", "moinho", "torre"].filter(func(x: String) -> bool: return existe(x))
	# r25 (M1): capítulo sem cenário próprio sorteia entre os já abertos
	var abertos: Array = Jogo.abertos.filter(func(x: String) -> bool: return existe(x))
	if not abertos.is_empty():
		prontos = abertos
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([seed_c, "cenario"])
	return prontos[rng.randi_range(0, prontos.size() - 1)]


static func _bruto(id: String) -> Dictionary:
	if not _cache.has(id):
		var t := FileAccess.get_file_as_string("res://dados/cenarios/%s.json" % id)
		var v: Variant = JSON.parse_string(t) if t != "" else null
		if typeof(v) != TYPE_DICTIONARY:
			push_error("CENARIO ilegível: " + id)
			v = {}
		_cache[id] = v
	return _cache[id]


## r28: altura do chão numa rampa do cenário (a carreira do Porto); fora de rampa, 0.
static func chao_y(cen: Dictionary, x: float, z: float) -> float:
	for rp: Dictionary in cen.get("rampas", []):
		var r: Array = rp["ret"]
		if x >= float(r[0]) and x <= float(r[2]) and z >= float(r[1]) and z <= float(r[3]):
			var k := clampf((z - float(rp["z0"])) / (float(rp["z1"]) - float(rp["z0"])), 0.0, 1.0)
			return lerpf(float(rp["y0"]), float(rp["y1"]), k)
	return 0.0


## r28: o cenário tem este tamanho? (o Porto e a Mansão estreiam com P e M)
static func tem_tamanho(id: String, tam: String) -> bool:
	return (_bruto(id).get("tamanhos", {}) as Dictionary).has(tam)


static func v2(a: Variant) -> Vector2:
	var l: Array = a
	return Vector2(float(l[0]), float(l[1])) if l.size() == 2 else Vector2(float(l[0]), float(l[2]))


static func v3(a: Variant) -> Vector3:
	var l: Array = a
	return Vector3(float(l[0]), float(l[1]), float(l[2])) if l.size() == 3 else Vector3(float(l[0]), 0.0, float(l[1]))


## O cenário pronto para um tamanho: salas (só as que existem), obstáculos e exclusões da mobília somados,
## carroça, offsets da estante e do painel, trilha do roubo, portas válidas.
static func de(id: String, tam: String) -> Dictionary:
	var b := _bruto(id)
	var t: Dictionary = (b.get("tamanhos", {}) as Dictionary).get(tam, {})
	var mob: Dictionary = (b.get("mobilia", {}) as Dictionary).get(str(t.get("mobilia", "")), {})
	var salas := {}
	var ordem: Array = []
	# r38 (CR-11, D080): a planta é uma só (a do maior tamanho); o tamanho só diz que salas ficam travadas
	var travadas: Array = t.get("travadas", [])
	for sid: String in t.get("salas", []):
		var s: Dictionary = ((b["salas"] as Dictionary)[sid] as Dictionary).duplicate(true)
		var r: Array = s["ret"]
		s["id"] = sid
		s["rect"] = Rect2(float(r[0]), float(r[1]), float(r[2]) - float(r[0]), float(r[3]) - float(r[1]))
		var obst: Array = []
		for o: Array in s.get("obst", []):
			var op := v2(o[0])
			if t.has("barril") and op.distance_to(Vector2(-1.5, -1.9)) < 0.05:
				op = v2(t["barril"])   # r44b: o baú/barril do roubo mudou de lugar neste tamanho; o obstáculo vai junto
			obst.append([op, float(o[1])])
		for o: Array in (mob.get("obst", {}) as Dictionary).get(sid, []):
			obst.append([v2(o[0]), float(o[1])])
		s["obst"] = obst
		var sp: Array = []
		for q: Array in s.get("sem_provas", []):   # r18: faixas sem prova de chão (o canal, o pé da escada...)
			sp.append(Rect2(float(q[0]), float(q[1]), float(q[2]) - float(q[0]), float(q[3]) - float(q[1])))
		s["sem_provas"] = sp
		var par := {}
		for pid: String in (s.get("paredes", {}) as Dictionary).keys():
			var p: Dictionary = s["paredes"][pid]
			var excl: Array = (p.get("excl", []) as Array).duplicate()
			excl.append_array((mob.get("excl", {}) as Dictionary).get(pid, []))
			# r32: "paredes_recuo" = quanto a face da arte fica à frente do plano do greybox (Porto: 14 cm); a prova
			# de parede nasce na face da arte, não escondida atrás dela
			var nrm := v3(p["normal"])
			var rec := float(b.get("paredes_recuo", 0.0))
			var pl := float(p["plano"]) + (nrm.x + nrm.z) * rec
			par[pid] = {"normal": nrm, "plano": pl, "u": p.get("u", [-2.4, 2.4]), "excl": excl, "sala": sid}
		s["paredes"] = par
		var mc := {}
		for k: String in (s.get("marcos", {}) as Dictionary).keys():
			mc[k] = v2(s["marcos"][k])
		s["marcos"] = mc
		if travadas.has(sid):
			s["provas"] = false
			s["danos_chao"] = false
			s["paredes"] = {}
			s["travada"] = true
		salas[sid] = s
		ordem.append(sid)
	var portas: Array = []
	var travas: Array = []
	for p: Dictionary in b.get("portas", []):
		if salas.has(p["a"]) and salas.has(p["b"]):
			var tipo := ""
			for tv: Dictionary in t.get("travas", []):
				if tv.has("pos"):
					continue   # trava com posição própria (não é desta porta)
				if (tv.get("a", "") == p["a"] and tv.get("b", "") == p["b"]) or (tv.get("a", "") == p["b"] and tv.get("b", "") == p["a"]):
					tipo = str(tv.get("tipo", "tabuas"))
			if tipo != "":
				travas.append({"a": p["a"], "b": p["b"], "pos": v2(p["pos"]), "normal": v2(p["normal"]), "tipo": tipo,
					"y": float(p.get("y", 0.0)), "largura": float(p.get("largura", 1.2))})
				continue   # porta travada: não é caminho (o robô e a rota não passam)
			portas.append({"a": p["a"], "b": p["b"], "pos": v2(p["pos"]), "normal": v2(p["normal"])})
	for tv: Dictionary in t.get("travas", []):
		if tv.has("pos"):   # trava fora da lista de portas (pé de escada, alçapão): posição e lado aberto explícitos
			travas.append({"a": str(tv.get("a", "")), "b": str(tv.get("b", "")), "pos": v2(tv["pos"]), "normal": v2(tv["normal"]),
				"tipo": str(tv.get("tipo", "tabuas")), "y": float(tv.get("y", 0.0)), "largura": float(tv.get("largura", 1.2)),
				"aberto": v2(tv["aberto"]) if tv.has("aberto") else Vector2.INF, "arte_giro": float(tv.get("arte_giro", 0.0))})
	var trilha: Array = []
	for q: Array in t.get("trilha_roubo", []):
		var qp := v2(q)
		var em_travada := false
		for sid2: String in salas.keys():
			var sl2: Dictionary = salas[sid2]
			if bool(sl2.get("travada", false)) and (sl2["rect"] as Rect2).has_point(qp):
				em_travada = true
		if not em_travada:
			trilha.append(qp)   # r38 (CR-11): o rastro do roubo não passa por sala travada
	return {
		"id": id, "tamanho": tam, "salas": salas, "ordem": ordem, "portas": portas, "travas": travas,
		"carroca": v3(t.get("carroca", [0, 0, 4.6])), "estante_off": v3(mob.get("estante_off", [0, 0, 0])),
		"painel_off": v3(mob.get("painel_off", [0, 0, 0])), "mobilia": str(t.get("mobilia", "oficina")),
		"estante_pos": mob.get("estante_pos", []), "estante_rot": float(mob.get("estante_rot", -90.0)),
		"trilha_roubo": trilha, "barril": t.get("barril", []), "luz": str(t.get("luz", "")), "ceu_fora": str(t.get("ceu_fora", "")), "pecas": b.get("pecas", {}), "fundo": t.get("fundo", {}),
		"ambiente": b.get("ambiente", []),
		"kit": str(b.get("kit", "res://assets/modelos/kit")), "canais": t.get("canais", []), "densidade": b.get("densidade", {}), "andares": t.get("andares", []), "ligacoes": t.get("ligacoes", []),
		"devolucao": t.get("devolucao", []), "rampas": b.get("rampas", []), "mare": b.get("mare", {}),   # r28: o Porto
		"ondas": t.get("ondas", []),   # r29: a Mansão
		"deco": _deco(id, tam),   # r32 (D072): células da decoração montada (obstáculo de geração)
		"deco_grade": deco_grade(_deco(id, tam)),
		"ancoras": b.get("ancoras", {}), "jardim": b.get("jardim", {}), "trocar_danos": b.get("trocar_danos", {}), "pocos": b.get("pocos", []), "espirais": b.get("espirais", []), "atanor": b.get("atanor", {}), "pe_escada": b.get("pe_escada", []), "luz_janela": b.get("luz_janela", {}),
	}


## r32 (D072): as caixas (AABB) de toda decoração montada no cenário, medidas pelo teste "deco_dump"
## (dados/cenarios/deco/<id>.json, por tamanho). --lab-sem-deco desliga (o "antes" do teste).
static var _deco_cache := {}
static func _deco(id: String, tam: String) -> Array:
	if Jogo.lab.has("sem-deco"):
		return []
	return deco_lista(id, tam)


## As células de decoração numa grade (chave = célula de 0,4 m) para consulta rápida no gerador.
static func deco_grade(lista: Array) -> Dictionary:
	var g := {}
	for a: AABB in lista:
		var k := Vector2i(int(floor((a.position.x + 0.01) / 0.4)), int(floor((a.position.z + 0.01) / 0.4)))
		if not g.has(k):
			g[k] = []
		(g[k] as Array).append(a)
	return g


static func deco_lista(id: String, tam: String) -> Array:
	if not _deco_cache.has(id):
		var t := FileAccess.get_file_as_string("res://dados/cenarios/deco/%s.json" % id)
		var v: Variant = JSON.parse_string(t) if t != "" else null
		_deco_cache[id] = v if typeof(v) == TYPE_DICTIONARY else {}
	var out: Array = []
	for q: Array in (_deco_cache[id] as Dictionary).get(tam, []):
		out.append(AABB(Vector3(float(q[0]), float(q[1]), float(q[2])), Vector3(float(q[3]) - float(q[0]), float(q[4]) - float(q[1]), float(q[5]) - float(q[2]))))
	return out


## Salas onde o gerador pode pôr provas (com área para sorteio).
## r38 (CR-11): a sala existe na planta e está aberta neste tamanho (a planta é a mesma nos 3; a trava fecha).
static func aberta(cen: Dictionary, sid: String) -> bool:
	return (cen.get("salas", {}) as Dictionary).has(sid) and not bool((cen["salas"][sid] as Dictionary).get("travada", false))


static func salas_provas(cen: Dictionary, so_teto := false) -> Array:
	var out: Array = []
	for sid: String in cen["ordem"]:
		var s: Dictionary = cen["salas"][sid]
		if bool(s.get("provas", true)) and (not so_teto or bool(s.get("teto", false))):
			out.append(s)
	return out


static func todas_paredes(cen: Dictionary) -> Dictionary:
	var out := {}
	for sid: String in cen["ordem"]:
		out.merge((cen["salas"][sid] as Dictionary)["paredes"])
	return out


static func sala_de(cen: Dictionary, p: Vector2) -> String:
	var melhor := ""
	var md := 1e9
	for sid: String in cen["ordem"]:
		var r: Rect2 = cen["salas"][sid]["rect"]
		if r.has_point(p):
			return sid
		var c := Vector2(clampf(p.x, r.position.x, r.end.x), clampf(p.y, r.position.y, r.end.y))
		if c.distance_to(p) < md:
			md = c.distance_to(p)
			melhor = sid
	return melhor


## Pontos de passagem (xz) de "de" até "ate", porta por porta (busca em largura entre salas).
static func rota(cen: Dictionary, de: Vector2, ate: Vector2) -> Array:
	var a := sala_de(cen, de)
	var z := sala_de(cen, ate)
	if a == z or a == "" or z == "":
		return []
	var veio := {a: null}
	var fila: Array = [a]
	while not fila.is_empty():
		var s: String = fila.pop_front()
		if s == z:
			break
		for p: Dictionary in cen["portas"]:
			var o := ""
			if p["a"] == s:
				o = p["b"]
			elif p["b"] == s:
				o = p["a"]
			if o != "" and not veio.has(o):
				veio[o] = [s, p]
				fila.append(o)
	if not veio.has(z):
		return []
	var cam: Array = []
	var cur := z
	while veio[cur] != null:
		var par: Array = veio[cur]
		var p: Dictionary = par[1]
		var n: Vector2 = p["normal"]
		var lado := 1.0 if p["b"] == cur else -1.0   # a normal aponta de a para b
		cam.push_front(p["pos"] + n * 0.8 * lado)
		cam.push_front(p["pos"] - n * 0.8 * lado)
		cur = par[0]
	return cam
