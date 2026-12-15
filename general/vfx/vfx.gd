class_name Vfx extends AnimatedSprite2D
## Joue un effet du pack PVFX Foundry (res://assets/vfx/).
## Un effet « one-shot » se supprime tout seul à la fin, un effet en boucle reste.
##
## Exemple depuis n'importe quel script :
##     Vfx.jouer("movement/footstep-puff", global_position)
##     Vfx.jouer("impacts/hit-spark", point, self)
##     Vfx.jouer("ui/loot-beam", pos, null, "legendary")   # variante de couleur
##
## Ou en scène : ajoute un nœud Vfx et glisse un effet.tres dans « Effet ».

const RACINE := "res://assets/vfx/"

## Le SpriteFrames de l'effet (fichier effet.tres d'un dossier d'effet).
@export var effet : SpriteFrames : set = set_effet
## Force la boucle (pour un effet posé en décor ou la galerie).
@export var forcer_boucle : bool = false


static func jouer(id : String, position_globale : Vector2, parent : Node = null, variante : String = "") -> Vfx:
	var chemin := RACINE + id + ("/variants/" + variante if variante != "" else "") + "/effet.tres"
	var sf := load(chemin) as SpriteFrames
	if sf == null:
		push_warning("Vfx : effet introuvable " + chemin)
		return null
	var v := Vfx.new()
	v.effet = sf
	if parent == null:
		parent = (Engine.get_main_loop() as SceneTree).current_scene
	parent.add_child(v)
	v.global_position = position_globale
	return v


func set_effet(v : SpriteFrames) -> void:
	effet = v
	sprite_frames = v
	if v:
		offset = v.get_meta("pivot_offset", Vector2.ZERO)
		animation = &"default"


func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	if sprite_frames == null:
		return
	if forcer_boucle:
		sprite_frames = sprite_frames.duplicate()
		sprite_frames.set_animation_loop(&"default", true)
	elif not sprite_frames.get_animation_loop(&"default"):
		animation_finished.connect(queue_free)
	play(&"default")
