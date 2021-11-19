


event_inherited()

//Frames speed

//Speed
run_spd = 2
weight = .2

floor_collision = true

//Position
var spr = spr_archer
sprite_sep(spr, true, 0, 1, 1, 0)
x = room_width + sep_right
y = global.floor_y[1] - sep_bottom

//Image
side = -1

//Attributes

//State
function archer_run_state() {
	state = "run"
	
	//Speed
	//following_dragon_hspeed = true
	
	//Image
	a_start = 0
	a_end = 8
	image_spd = 1.1
}
archer_run_state()

function archer_aiming_state() {
	state = "aiming"
	
	//Speed
	//following_dragon_hspeed = false
	
	//Image
	a_start = 8
	a_end = 14
	image_spd = 1.2
}

function archer_attack_state() {
	state = "attack"
	
	//Speed
	//following_dragon_hspeed = false
	
	//Target
	target_pos = false
	target_scale = 1.8
				
	//Creating arrow
	var arrow = instance_create_layer(x, y, "Instances_2", obj_arrow)
	arrow.target_y = target_y
	
	//Image
	a_start = 14
	a_end = 19
	image_spd = 1.2
}

//Damage maker

//Obstacle type
resistance_type = "ghost"

//Room
plane = 1

//Attack
attacked = false
attack_x = room_width / 8 * 7 + instance_number(object_index) * 30

//Target
target_y = global.floor_y[0]

target_alpha = 0
target_rot = 0
target_scale = 1

target_pos = false