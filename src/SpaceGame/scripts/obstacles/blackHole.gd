extends Asteroid

@export var pullRange : Area3D
static var blackHolesInRange := 0
var inRange := false
var dead := false


func _ready() -> void:
	await get_tree().process_frame
	sendStartSignal.connect("startGame", Callable(self, "_deleteInRange").bind(hitbox))

func _physics_process(_delta: float) -> void:
	#print(blackHolesInRange)
	self.look_at(spaceShip.global_position)
	
	if !multiplayer.is_server():
		return

	# Check collision 
	var hit = _collideWithShip(hitbox)

	# If it dies remove it from range
	if hit and !dead:
		if inRange:
			blackHolesInRange -= 1
		inRange = false
		dead = true
		return

	# Dead black holes do nothing
	if dead:
		return
	
	# Check pull range
	if !isInPullRange():
		if blackHolesInRange == 0:
			spaceShip.addBlackHoleVelocity(Vector3.ZERO)
		return
	
	# Apply pull
	var dir = (global_position - spaceShip.global_position).normalized()
	var push = dir * 0.5
	spaceShip.addBlackHoleVelocity(push)


func isInPullRange() -> bool:
	if dead:
		return false

	var inside = pullRange.overlaps_area(tempArea)

	# Entering
	if inside and !inRange:
		blackHolesInRange += 1
		inRange = true

	# Exiting
	elif !inside and inRange:
		blackHolesInRange -= 1
		if blackHolesInRange < 0:
			blackHolesInRange = 0
		inRange = false

	return inside
