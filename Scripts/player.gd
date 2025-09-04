## Extends/Adds Scripts to the Character Node
extends CharacterBody2D

signal health_depleted

var health = 100.0

## Physics Update synched to Framerate
func _physics_process(delta):
	## Get Playerinput to move the character
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	## Move Inputdirecton add Velocity of 600
	velocity = direction * 600
	move_and_slide()

	## Get Node as a Reference by name or path
	if velocity.length() > 0.0:
		## $ = get_node() and % = for unique names (better performance but only in the same scene)
		%HappyBoo.play_walk_animation()
	else: 
		%HappyBoo.play_idle_animation()

	const DAMAGE_RATE = 50.0
	var overlapping_mobs = %HurtBox.get_overlapping_bodies()
	if overlapping_mobs.size() > 0:
		health -= DAMAGE_RATE * overlapping_mobs.size() * delta
		%ProgressBar.value = health
		if health <= 0.0:
			health_depleted.emit()
			
			
