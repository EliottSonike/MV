extends Node2D
## Galerie de tous les effets PVFX : lance la scène (F6).
## Flèches = se déplacer, molette = zoom.

const CELLULE := Vector2(180, 150)
const PAR_LIGNE := 10

@onready var camera : Camera2D = $Camera2D


func _ready() -> void:
	var ligne := 0
	for famille in DirAccess.get_directories_at(Vfx.RACINE):
		if famille.begins_with("_"):
			continue
		var titre := Label.new()
		titre.text = famille.to_upper()
		titre.position = Vector2(8, ligne * CELLULE.y + 8)
		add_child(titre)
		var col := 1
		for nom in DirAccess.get_directories_at(Vfx.RACINE + famille):
			var sf := load(Vfx.RACINE + famille + "/" + nom + "/effet.tres") as SpriteFrames
			if sf == null:
				continue
			var v := Vfx.new()
			v.forcer_boucle = true
			v.effet = sf
			v.position = Vector2(col * CELLULE.x + CELLULE.x / 2, ligne * CELLULE.y + CELLULE.y / 2)
			add_child(v)
			var etiquette := Label.new()
			etiquette.text = nom
			etiquette.add_theme_font_size_override("font_size", 10)
			etiquette.position = Vector2(col * CELLULE.x + 4, ligne * CELLULE.y + CELLULE.y - 20)
			add_child(etiquette)
			col += 1
			if col > PAR_LIGNE:
				col = 1
				ligne += 1
		ligne += 1


func _process(delta : float) -> void:
	var d := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	camera.position += d * 700.0 * delta / camera.zoom.x


func _unhandled_input(event : InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			camera.zoom *= 1.1
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			camera.zoom /= 1.1
