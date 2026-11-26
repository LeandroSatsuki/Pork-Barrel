extends Node
## Sons PROVISÓRIOS gerados por código (greybox). O feedback faz parte do feel.
## Cada som é um AudioStreamWAV montado na largada; nada de arquivo externo.
## PLACEHOLDER: todos os sons (troca na fase de áudio, skill game-audio).

const RATE := 22050

var sons := {}
var _pool: Array[AudioStreamPlayer] = []
var _i := 0
var _chiado: AudioStreamPlayer
var _combo := 0
var _combo_t := 0.0


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	for k in 12:
		var p := AudioStreamPlayer.new()
		add_child(p)
		_pool.append(p)
	sons["bip"] = _wav(_tom(880.0, 0.06, 1, 0.25))
	sons["clique"] = _wav(_tom(1200.0, 0.03, 1, 0.2))
	sons["moeda"] = _wav(_moeda())
	sons["ding"] = _wav(_ding())
	sons["martelo"] = _wav(_martelo())
	sons["arroto"] = _wav(_arroto())
	sons["puf"] = _wav(_ruido(0.18, 0.5, 0.35))
	sons["carimbo"] = _wav(_carimbo())
	sons["tique"] = _wav(_tom(2200.0, 0.015, 1, 0.25))
	sons["sino"] = _wav(_sino())
	sons["gota"] = _wav(_varre(1400.0, 500.0, 0.12, 0.3))
	sons["pegar"] = _wav(_varre(300.0, 700.0, 0.06, 0.3))
	sons["estalo"] = _wav(_varre(180.0, 1500.0, 0.07, 0.4))   # r30: o "pop" do grude arrancado
	sons["grude"] = _wav(_varre(220.0, 480.0, 0.09, 0.22))    # r30: chiclete esticando (o tom sobe com o progresso)
	sons["soltar"] = _wav(_varre(600.0, 250.0, 0.08, 0.25))
	sons["arremesso"] = _wav(_ruido(0.12, 0.25, 0.25))
	sons["erro"] = _wav(_tom(180.0, 0.15, 1, 0.3))
	sons["linha"] = _wav(_tom(660.0, 0.04, 0, 0.2))
	sons["selo"] = _wav(_carimbo())
	sons["tique_pedido"] = _wav(_tom(1600.0, 0.02, 1, 0.12))
	_chiado = AudioStreamPlayer.new()
	var ch := _wav(_ruido(0.5, 0.9, 0.5, true))
	ch.loop_mode = AudioStreamWAV.LOOP_FORWARD
	ch.loop_end = int(0.5 * RATE)
	_chiado.stream = ch
	_chiado.volume_db = -80.0
	add_child(_chiado)


func _process(delta: float) -> void:
	var real := delta / maxf(Engine.time_scale, 0.0001)
	if _combo_t > 0.0:
		_combo_t -= real
		if _combo_t <= 0.0:
			_combo = 0


## Para tudo ao sair (sons ainda tocando no fechamento vazavam o playback e sujavam o log).
func _exit_tree() -> void:
	for p: AudioStreamPlayer in _pool:
		p.stop()
		p.stream = null
	_chiado.stop()
	_chiado.stream = null
	sons.clear()


func tocar(nome: String, pitch := 1.0, db := 0.0) -> void:
	if Jogo.lab.has("dbg-sem-som"):
		return
	if not sons.has(nome):
		return
	var p := _pool[_i]
	_i = (_i + 1) % _pool.size()
	p.stream = sons[nome]
	p.pitch_scale = pitch
	p.volume_db = db
	p.play()


## Tilintar com tom subindo meio tom por moeda seguida (combo); volta após Feel combo_reset.
func moeda() -> void:
	tocar("moeda", pow(2.0, minf(_combo, 24) / 12.0), -4.0)
	_combo += 1
	_combo_t = Feel.f("combo_reset")


## Chiado do esfregão: volume e tom pela velocidade do mouse (0..1).
func chiado(intensidade: float) -> void:
	# sem play()/stop() a cada quadro: o laço fica tocando e só pausa (parar e recomeçar
	# o stream travava o quadro no fim da esfregada)
	if intensidade <= 0.01:
		_chiado.volume_db = -80.0
		_chiado.stream_paused = true
		return
	if not _chiado.playing:
		_chiado.play()
	_chiado.stream_paused = false
	_chiado.volume_db = linear_to_db(clampf(intensidade, 0.05, 1.0)) - 6.0
	_chiado.pitch_scale = 0.8 + 0.6 * clampf(intensidade, 0.0, 1.0)


# ---------- síntese ----------

func _wav(amostras: PackedFloat32Array) -> AudioStreamWAV:
	var b := PackedByteArray()
	b.resize(amostras.size() * 2)
	for k in amostras.size():
		b.encode_s16(k * 2, int(clampf(amostras[k], -1.0, 1.0) * 32000.0))
	var w := AudioStreamWAV.new()
	w.format = AudioStreamWAV.FORMAT_16_BITS
	w.mix_rate = RATE
	w.stereo = false
	w.data = b
	return w


func _env(k: int, n: int, ataque := 0.005) -> float:
	var t := float(k) / RATE
	var dur := float(n) / RATE
	var a := minf(1.0, t / ataque)
	return a * pow(1.0 - t / dur, 2.0)


## forma: 0 seno, 1 quadrada
func _tom(hz: float, dur: float, forma: int, vol: float) -> PackedFloat32Array:
	var n := int(dur * RATE)
	var s := PackedFloat32Array()
	s.resize(n)
	for k in n:
		var ph := fmod(hz * k / RATE, 1.0)
		var v := sin(TAU * ph) if forma == 0 else (1.0 if ph < 0.5 else -1.0)
		s[k] = v * vol * _env(k, n)
	return s


func _varre(hz0: float, hz1: float, dur: float, vol: float) -> PackedFloat32Array:
	var n := int(dur * RATE)
	var s := PackedFloat32Array()
	s.resize(n)
	var ph := 0.0
	for k in n:
		var hz := lerpf(hz0, hz1, float(k) / n)
		ph += hz / RATE
		s[k] = sin(TAU * ph) * vol * _env(k, n)
	return s


func _ruido(dur: float, brilho: float, vol: float, laco := false) -> PackedFloat32Array:
	var n := int(dur * RATE)
	var s := PackedFloat32Array()
	s.resize(n)
	var rng := RandomNumberGenerator.new()
	rng.seed = 7
	var lp := 0.0
	for k in n:
		lp = lerpf(lp, rng.randf_range(-1.0, 1.0), brilho)
		s[k] = lp * vol * (1.0 if laco else _env(k, n, 0.002))
	return s


func _moeda() -> PackedFloat32Array:
	var n := int(0.14 * RATE)
	var s := PackedFloat32Array()
	s.resize(n)
	for k in n:
		var t := float(k) / RATE
		var e := exp(-t * 28.0)
		s[k] = (sin(TAU * 1320.0 * t) * 0.6 + sin(TAU * 1980.0 * t) * 0.4) * e * 0.35
	return s


func _ding() -> PackedFloat32Array:
	var n := int(0.5 * RATE)
	var s := PackedFloat32Array()
	s.resize(n)
	for k in n:
		var t := float(k) / RATE
		var e := exp(-t * 7.0)
		var nota := 1046.5 if t < 0.07 else 1568.0
		s[k] = (sin(TAU * nota * t) + 0.4 * sin(TAU * nota * 2.0 * t)) * e * 0.3
	return s


func _martelo() -> PackedFloat32Array:
	var n := int(0.22 * RATE)
	var s := PackedFloat32Array()
	s.resize(n)
	var rng := RandomNumberGenerator.new()
	rng.seed = 3
	for k in n:
		var t := float(k) / RATE
		var baque := sin(TAU * lerpf(160.0, 60.0, minf(t / 0.08, 1.0)) * t) * exp(-t * 30.0)
		var metal := (sin(TAU * 2350.0 * t) + sin(TAU * 3170.0 * t) * 0.6) * exp(-t * 22.0) * 0.35
		var estalo := rng.randf_range(-1.0, 1.0) * exp(-t * 120.0)
		s[k] = (baque * 0.7 + metal + estalo * 0.4) * 0.5
	return s


func _arroto() -> PackedFloat32Array:
	var n := int(0.45 * RATE)
	var s := PackedFloat32Array()
	s.resize(n)
	var ph := 0.0
	for k in n:
		var t := float(k) / RATE
		var hz := 95.0 + 25.0 * sin(t * 38.0) - 40.0 * t
		ph += hz / RATE
		var saw := fmod(ph, 1.0) * 2.0 - 1.0
		s[k] = saw * 0.4 * _env(k, n, 0.02)
	return s


func _carimbo() -> PackedFloat32Array:
	var n := int(0.3 * RATE)
	var s := PackedFloat32Array()
	s.resize(n)
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	var lp := 0.0
	for k in n:
		var t := float(k) / RATE
		lp = lerpf(lp, rng.randf_range(-1.0, 1.0), 0.15)
		s[k] = (sin(TAU * 70.0 * t) * exp(-t * 18.0) + lp * exp(-t * 25.0) * 1.5) * 0.6
	return s


func _sino() -> PackedFloat32Array:
	var n := int(1.2 * RATE)
	var s := PackedFloat32Array()
	s.resize(n)
	for k in n:
		var t := float(k) / RATE
		var e := exp(-t * 3.0)
		s[k] = (sin(TAU * 880.0 * t) + 0.5 * sin(TAU * 2210.0 * t) + 0.3 * sin(TAU * 1320.0 * t)) * e * 0.22
	return s
