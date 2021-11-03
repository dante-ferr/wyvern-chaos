event_inherited()

//Frames speed

//Speed
run_spd = 3.25
hspd = 0
vspd = 0

start_weight = .45
weight = start_weight

floor_collision = true

//Position
var spr = sprite_index
sprite_sep(spr, true, 0, 0, 1, 1)
x = -sep_left
y = global.floor_y[0] - sep_bottom
const_x_start = 130
const_x = 0

//Attributes
hp = 1000

//Obstacle type
resistance_type = "destructible"

//////////State
state = "normal"

//Jump
jump_timer_max = 90
jump_timer = jump_timer_max

jump_times_max = 20
jump_times = 0

height = 0

jump_is = 1.25

//Attack
dragon_y = 0
ground_attack = false

//States values
function knight_normal_state() {
	state = "normal"
	
	//Speed
	vspd = 0
	
	push_resistance = .2
	following_dragon_hspeed = true
	
	//Image
	a_start = 0
	a_end = 8
	image_spd = 1.1
}
knight_normal_state()

function knight_jump_state() {
	state = "jump"
	
	//Speed
	hspd = 0
	vspd = 0
	
	push_resistance = 1000
	following_dragon_hspeed = true
	
	//Image
	a_start = 8
	a_end = 14
	image_spd = jump_is
	
	image_index = a_start
}

function knight_attack_state() {
	state = "attack"
	
	//Speed
	hspd = 0
	
	push_resistance = 1000
	following_dragon_hspeed = true
	
	//Image
	a_start = 14
	a_end = 26
	image_spd = 1.3
}

function knight_fall_state() {
	state = "fall"
	
	//Speed
	push_resistance = .2
	following_dragon_hspeed = false
	
	//Image
	a_start = 0
	a_end = 1
	image_spd = 1//0.830
	
	side = -1
	
	//Shake
	var s_power = height * .1 / 10
	camera_shake(10, s_power)
}

room_disappear_pos = -3000