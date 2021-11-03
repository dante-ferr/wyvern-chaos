


event_inherited()

set_timer_jump = false
timer_jump = 0
dragon_y = noone

frame_speed[2] = .6

//Speed
hspd = 0
vspd = 0

//Position
var spr = spr_slime
sprite_sep(spr, true, 0, 0, 1, 1)
x = room_width + sep_left
y = global.floor_y[0] - sep_bottom

//Image
a_start = 0
a_end = 5

auto_side = false
angle_spd = 0

//Jump
jump_spd = 14.5
jump_mode = "normal"

min_jump_height = 85
attack_pos = room_width / 7 * 6
attacked = false

//Attributes
hp = 175

weight = .2

//States
function slime_charging_jump_state() {
	state = "charging_jump"
	
	//Speed
	vspd = 0
	
	push_resistance = .2
			
	//Image
	a_start = 0
	a_end = 3
	image_spd = 7.75
	
	image_index = 0
	if (x > room_width - attack_pos) side = -1
	else side = 1
}
slime_charging_jump_state()

function slime_jump_state() {
	state = "jump"
	
	//Speed
	push_resistance = 1000
	
	//Image
	a_start = 3
	a_end = image_number
}


//Obstacle type
resistance_type = "destructible"

//Collision
floor_collision = true