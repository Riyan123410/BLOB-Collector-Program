extends interactable

var player = null

func interactAction(_player : CharacterBody3D):
	if !usingControl and !_player.usingAnything:
		player = _player
		player.enableMovement = false
		player.usingAnything = true
		usingControlLocal = true
		rpc("RPCusingControlTrue")

func _process(_delta: float) -> void:
	if usingControlLocal and Input.is_action_just_released("interact"):
		player.enableMovement = true
		player.usingAnything = false
		usingControlLocal = false
		rpc("RPCusingControlFalse")
