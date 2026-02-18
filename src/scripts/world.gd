@tool
extends Node3D

@export var pillar_scene: PackedScene
@export var grid_radius: int = 4 # How many rings of pillars to spawn
@export var hex_distance: float = 100.0 # Scale this down from 2km for your game's playable scale

func _ready():
	if pillar_scene:
		generate_hex_grid()

func generate_hex_grid():
	# Loop to create a hexagonal grid
	for q in range(-grid_radius, grid_radius + 1):
		for r in range(-grid_radius, grid_radius + 1):
			# Hexagonal coordinate constraint
			if abs(q + r) <= grid_radius:
				spawn_pillar(q, r)

func spawn_pillar(q: int, r: int):
	# D_hex is 2000 meters (the distance between pillar centers)
	var x = hex_distance * (q + r / 2.0)
	var z = hex_distance * (sqrt(3.0) / 2.0) * r
	
	var new_pillar = pillar_scene.instantiate()
	add_child(new_pillar)
	new_pillar.global_position = Vector3(x, 0, z)
	new_pillar.rotation_degrees.y = randf_range(0, 360)
