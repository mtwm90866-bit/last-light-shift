extends Node2D

var fuse_a := true
var fuse_b := true
var pump := true
var heat := true
var load_units := 3

func _ready() -> void:
	update_status()

func toggle_fuse(letter: String) -> void:
	if letter == "A":
		fuse_a = not fuse_a
	elif letter == "B":
		fuse_b = not fuse_b
	update_status()

func toggle_pump() -> void:
	pump = not pump
	update_status()

func toggle_heat() -> void:
	heat = not heat
	update_status()

func update_status() -> void:
	var affected := 0
	load_units = 0
	if fuse_a:
		load_units += 1
	if fuse_b:
		load_units += 1
	if pump:
		load_units += 1
	if heat:
		load_units += 1

	if not fuse_a:
		affected += 8
	if not fuse_b:
		affected += 5
	if not pump:
		affected += 12
	if not heat:
		affected += 21

	var voltage := 220
	if load_units > 3:
		voltage = 205
	elif load_units < 2:
		voltage = 228

	$Cabinet/VoltageLabel.text = "GRID: %d V | LOAD: %d/4" % [voltage, load_units]
	$Cabinet/Residents.text = "Residents affected: %d" % affected
	$Cabinet/Status.text = "Watch: %s\nStatus: %s" % [
		"voltage stable" if voltage >= 210 else "high grid stress",
		"all systems online" if affected == 0 else "distribution required"
	]
