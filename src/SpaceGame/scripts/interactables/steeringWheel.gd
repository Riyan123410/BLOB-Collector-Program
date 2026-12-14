extends interactable

var direction = 0

func interactAction(_player : CharacterBody3D):
	if !usingControl and !_player.usingAnything:
		_player.enableMovement = false
		_player.usingAnything = true
		usingControlLocal = true
		rpc("RPCusingControlTrue")
	elif usingControlLocal:
		_player.enableMovement = true
		usingControlLocal = false
		_player.usingAnything = false
		rpc("RPCusingControlFalse")
