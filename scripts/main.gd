extends Node

var shifted := false

func _ready() -> void:
	$ControlPanel/Cabinet/FuseA.pressed.connect(_on_fuse_a)
	$ControlPanel/Cabinet/FuseB.pressed.connect(_on_fuse_b)
	$ControlPanel/Cabinet/Pump.pressed.connect(_on_pump)
	$ControlPanel/Cabinet/Heaters.pressed.connect(_on_heat)

func _on_fuse_a() -> void:
	$ControlPanel.toggle_fuse("A")

func _on_fuse_b() -> void:
	$ControlPanel.toggle_fuse("B")

func _on_pump() -> void:
	$ControlPanel.toggle_pump()

func _on_heat() -> void:
	$ControlPanel.toggle_heat()
