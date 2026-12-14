extends interactable

@export var raycast : ShapeCast3D
@onready var sendStartSignal = $"/root/sceneSwitcher/startGameSignal"
var player = null
var moneyGained := 0
var interacting = false

var rescourceAsteroid = null
var material = null

func _ready() -> void:
	interacting = false
	position.y = 0.108
	raycast.collide_with_areas = true
	sendStartSignal.connect("startGame", Callable(self, "start"))

func start():
	interacting = false

func interactAction(_player : CharacterBody3D):
	if interacting:
		return
	interacting = true
	position.y -= 0.1
	# loop thorugh everything its interacting with
	for i in range(raycast.get_collision_count()):
		if raycast.get_collider(i) == null:
			continue
		# if its rescource asteroid consume it
		if raycast.get_collider(i).get_parent().has_method("consume"):
			moneyGained = raycast.get_collider(i).get_parent().consume()
			await get_tree().create_timer(2.0).timeout
	# reset
	await get_tree().create_timer(0.5).timeout
	position.y += 0.1
	interacting = false

#func _process(_delta: float) -> void:
	## loop through each collision asteroid
	#for i in range(raycast.get_collision_count()):
		#if raycast.get_collider(i) == null:
			#return
		#rescourceAsteroid = raycast.get_collider(i).get_parent()
		#
		## if its a rescource planet change its colour
		#if rescourceAsteroid.has_method("consume"):
			#material = raycast.get_collider(i).get_parent().get_active_material(0)
			#material = material.duplicate()
			#material.albedo_color = Color.WHITE
			#rescourceAsteroid.set_surface_override_material(0, material)
