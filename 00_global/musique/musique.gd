extends Node
## Musique (autoload « Musique ») : choisit la piste selon la zone de la salle courante.
## - même zone → la musique continue sans redémarrer d'une salle à l'autre ;
## - zone différente → fondu enchaîné ;
## - zone sans musique déclarée → fondu vers le silence.
## Pour jouer une piste à la main (boss, game over…) : Musique.jouer("game_over/sadness_bonus_stage.mp3")

const DOSSIER := "res://assets/audio/musique/"

## Dossier de niveaux (res://levels/<dossier>/) → piste (relative à DOSSIER).
const PISTES_ZONES := {
	"00_dungeon": "intro_outro/keyblade.mp3",
	"01_water": "eau/end_of_the_journey.ogg",
	"02_forest": "foret/graveyard.mp3",
	"03_towers": "tours_1/starry.mp3",
	# "04_hell": "enfers/empty_head.mp3",   # fichier à ajouter
}

## Salles précises qui ont leur propre piste (prioritaire sur la zone).
## Clé = chemin depuis res://levels/ sans « .tscn ».
const PISTES_SALLES := {
	"03_towers/tower_1": "tours_1/starry.mp3",
	# "03_towers/tower_2": "tours_2/….mp3",
	# "03_towers/tower_3": "tours_3/….mp3",
}

@export var volume_db : float = -8.0
@export var duree_fondu : float = 1.5

var _lecteurs : Array[AudioStreamPlayer] = []
var _actif : int = 0
var piste_actuelle : String = ""


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	for i in 2:
		var p := AudioStreamPlayer.new()
		p.bus = &"Master"
		p.volume_db = -80.0
		add_child(p)
		_lecteurs.append(p)
	get_tree().scene_changed.connect(_sur_changement_de_scene)
	_sur_changement_de_scene.call_deferred()


func _sur_changement_de_scene() -> void:
	var scene := get_tree().current_scene
	if scene == null:
		return
	var chemin := scene.scene_file_path
	var salle := chemin.trim_prefix("res://levels/").trim_suffix(".tscn")
	if PISTES_SALLES.has(salle):
		jouer(PISTES_SALLES[salle])
		return
	for zone in PISTES_ZONES:
		if chemin.contains("/levels/%s/" % zone):
			jouer(PISTES_ZONES[zone])
			return
	arreter()


## Lance une piste en fondu enchaîné (ne fait rien si elle joue déjà).
func jouer(piste : String) -> void:
	if piste == piste_actuelle:
		return
	var flux := load(DOSSIER + piste) as AudioStream
	if flux == null:
		push_warning("Musique : piste introuvable " + DOSSIER + piste)
		return
	if "loop" in flux:
		flux.loop = true
	piste_actuelle = piste
	var ancien := _lecteurs[_actif]
	_actif = 1 - _actif
	var nouveau := _lecteurs[_actif]
	nouveau.stream = flux
	nouveau.volume_db = -40.0
	nouveau.play()
	var tw := create_tween().set_parallel(true)
	tw.tween_property(nouveau, "volume_db", volume_db, duree_fondu)
	if ancien.playing:
		tw.tween_property(ancien, "volume_db", -60.0, duree_fondu)
		tw.chain().tween_callback(func() -> void:
			if ancien != _lecteurs[_actif]:
				ancien.stop())


## Coupe la musique en fondu.
func arreter() -> void:
	piste_actuelle = ""
	for p in _lecteurs:
		if p.playing:
			var tw := create_tween()
			tw.tween_property(p, "volume_db", -60.0, duree_fondu)
			tw.tween_callback(p.stop)
