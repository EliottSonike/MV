extends PointLight2D
## Fait vaciller doucement une lumière (intensité + taille), comme une flamme.

@export var amplitude : float = 0.15
@export var vitesse : float = 9.0

var _energie_base : float
var _taille_base : float
var _t : float


func _ready() -> void:
	_energie_base = energy
	_taille_base = texture_scale
	_t = randf() * 100.0


func _process(delta : float) -> void:
	_t += delta * vitesse
	var n := sin(_t) * 0.5 + sin(_t * 2.3 + 1.7) * 0.3 + sin(_t * 5.1) * 0.2
	energy = _energie_base * (1.0 + amplitude * n)
	texture_scale = _taille_base * (1.0 + amplitude * 0.3 * n)
