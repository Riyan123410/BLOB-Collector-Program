extends Control

signal resume()
signal mainMenu()

@onready var sendStartSignal = $"/root/sceneSwitcher/startGameSignal"

func _on_resume_pressed() -> void:
	emit_signal("resume")

func _on_main_menu_pressed() -> void:
	emit_signal("mainMenu")


func _on_color_picker_button_color_changed(colour: Color) -> void:
	sendStartSignal.changeColourFunc(colour)
