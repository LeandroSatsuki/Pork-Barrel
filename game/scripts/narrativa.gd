class_name Narrativa
extends RefCounted
## Lê res://dados/narrativa.json, a fonte única das falas (conceito/narrativa-r1.md §3, D025).
## Toda fala é [EN, PT]; {kw}...{/kw} marca a palavra-chave da pista secreta.

const SEGURADOS := ["ulrich", "gertrude", "bodo"]   # mesma ordem de seg_0..seg_2 no txt.gd

static var _d: Dictionary = {}


static func d() -> Dictionary:
	if _d.is_empty():
		var t := FileAccess.get_file_as_string("res://dados/narrativa.json")
		var v: Variant = JSON.parse_string(t) if t != "" else null
		if typeof(v) == TYPE_DICTIONARY:
			_d = v
		else:
			push_error("NARRATIVA: res://dados/narrativa.json ilegível")
	return _d


static func t(par: Variant) -> String:
	if par is Array:
		return str((par as Array)[Txt.lang])
	return str(par)


## Texto para RichTextLabel: a palavra-chave em ouro e sublinhada.
static func bbcode(texto: String) -> String:
	if not bool(Feel.FEEL.get("pistas_na_fase", false)):
		return sem_kw(texto)   # r6 (D026): sem pista na fase, a palavra-chave não é destacada
	var ouro := UI.cor("ouro_3").to_html(false)
	return texto.replace("{kw}", "[color=#%s][u]" % ouro).replace("{/kw}", "[/u][/color]")


static func sem_kw(texto: String) -> String:
	return texto.replace("{kw}", "").replace("{/kw}", "")


static func abertura() -> Array:
	return d().get("abertura", [])


## r16 (D037): cada capítulo = 2 semanas promovidas (1–2 Forja, 3–4 Moinho...).
static func capitulo_n(semana: int) -> int:
	return int((maxi(semana, 1) - 1) / 2) + 1


static func capitulo(semana: int) -> String:
	var caps: Array = d().get("capitulos", [])
	if caps.is_empty():
		return ""
	return t((caps[clampi(capitulo_n(semana) - 1, 0, caps.size() - 1)] as Dictionary)["nome"])


## O cenário do capítulo (narrativa.json "capitulos[].cenario"); "" depois do último capítulo escrito.
static func cenario_do_capitulo(cap: int) -> String:
	var caps: Array = d().get("capitulos", [])
	if cap >= 1 and cap <= caps.size():
		return str((caps[cap - 1] as Dictionary).get("cenario", ""))
	return ""


## r16: o segurado do contrato pelo id (o moinho tem os seus); cai no índice antigo (seg_0..2).
static func seg_id(c: Dictionary) -> String:
	if c.has("segurado_id"):
		return str(c["segurado_id"])
	return SEGURADOS[clampi(int(c.get("segurado", 0)), 0, SEGURADOS.size() - 1)]


static func seg_nome(c: Dictionary) -> String:
	var s := segurado(seg_id(c))
	return t(s["nome"]) if s.has("nome") else Txt.t("seg_%d" % int(c.get("segurado", 0))).split(", ")[0]


static func seg_oficio(c: Dictionary) -> String:
	var s := segurado(seg_id(c))
	if s.has("oficio"):
		return t(s["oficio"])
	var p: PackedStringArray = Txt.t("seg_%d" % int(c.get("segurado", 0))).split(", ", true, 1)
	return p[1] if p.size() > 1 else ""


static func segurado(id: String) -> Dictionary:
	return (d().get("segurados", {}) as Dictionary).get(id, {})


## Sorteia a fala de abertura do contrato para o acontecimento (determinística pelo rng do contrato).
static func escolher_fala(sinistro: String, rng: RandomNumberGenerator, cenario := "") -> Dictionary:
	# r16: o cenário tem relatos próprios (aberturas_por_cenario); sem eles, os gerais
	var lista: Array = ((d().get("aberturas_por_cenario", {}) as Dictionary).get(cenario, {}) as Dictionary).get(sinistro, [])
	if lista.is_empty():
		lista = (d().get("aberturas_contrato", {}) as Dictionary).get(sinistro, [])
	if lista.is_empty():
		return {}
	return lista[rng.randi_range(0, lista.size() - 1)]


static func pista(id: String) -> Dictionary:
	return (d().get("pistas", {}) as Dictionary).get(id, {})


## faixa: feliz | desconfiado | furioso. Com "foi o gato", o furioso prefere a linha do gato.
static func reacao(faixa: String, gato: bool, rng: RandomNumberGenerator, cenario := "") -> String:
	var lr: Dictionary = d().get("laudo_reacoes", {})
	var lista: Array = ((lr.get("por_cenario", {}) as Dictionary).get(cenario, {}) as Dictionary).get(faixa, [])
	if lista.is_empty():
		lista = lr.get(faixa, [])
	if lista.is_empty():
		return ""
	var i := rng.randi_range(0, lista.size() - 1)
	if faixa == "furioso":
		for k in lista.size():
			var tx := t(lista[k]).to_lower()
			if gato and (tx.contains("gato") or tx.contains("cat")):
				i = k
	return t(lista[i])


## r6: episódios — listas de cenas por gatilho em "episodios" (abertura, fim_semana_N_promovido,
## fim_semana_promovido, novo_capitulo_N...). Sem o gatilho no JSON, usa o formato antigo (fallback).
static func episodio(gatilho: String, fallback: Array = []) -> Array:
	var eps: Dictionary = d().get("episodios", {})
	if eps.has(gatilho):
		return eps[gatilho]
	return fallback


static func tem_episodio(gatilho: String) -> bool:
	return (d().get("episodios", {}) as Dictionary).has(gatilho)


## Falas no formato do Dialogo (com "efeito" opcional), filtrando "se_pistas_min".
static func para_dialogo(lista: Array, n_pistas := 0) -> Array:
	var out: Array = []
	for l: Dictionary in lista:
		if n_pistas < int(l.get("se_pistas_min", 0)):
			continue
		var fala := Dialogo.fala(str(l.get("quem", "")), str(l.get("expr", "")), l.get("fala", ""), l.get("efeito", {}))
		fala["quadro"] = str(l.get("quadro", ""))
		out.append(fala)
	return out


static func fim_semana(promovido: bool, n_pistas: int) -> Array:
	var lista: Array = (d().get("fim_semana", {}) as Dictionary).get("promovido" if promovido else "demitido", [])
	return lista.filter(func(f: Dictionary) -> bool: return n_pistas >= int(f.get("se_pistas_min", 0)))
