class_name interactable
extends Node3D

var usingControl = false
var usingControlLocal = false

func interactAction(_player : CharacterBody3D):
	print("default interact")

@rpc("any_peer", "call_local",)
func RPCusingControlTrue():
	usingControl = true
	position.y -= 0.1

@rpc("any_peer", "call_local")
func RPCusingControlFalse():
	usingControl = false
	position.y += 0.1
