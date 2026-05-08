extends Node2D

var enemy_scene = preload("res://scenes/entities/enemy/enemy.tscn")

func _ready():
	print("GAME READY")

	# 🔥 ambil player dari scene
	var player = $Player
	
	print("PLAYER BEFORE:", player.global_position)

	# 🔥 paksa posisi
	player.global_position = Vector2(400, 300)

	print("PLAYER AFTER:", player.global_position)

	# spawn enemy
	var enemy = enemy_scene.instantiate()
	enemy.position = Vector2(200, 200)
	add_child(enemy)
