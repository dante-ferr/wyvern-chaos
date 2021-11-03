


event_inherited()

//Frames speed
frame_speed[1] = .7
frame_speed[3] = .7

//Position
var spr = sprite_index
sprite_sep(spr, true, 0, 0, 1, 1)
x = room_width + sep_left
y = global.floor_y[0] - sep_bottom

//Speed
run_spd = 3

following_dragon_hspeed = true

weight = .2
floor_collision = true

push_resistance = .2

//Attributes
hp = 175

//////////States
state = "normal"

//Jump
jump_spd = 10
jump_pos = room_width / 3 * 2

jump_timer_max = 70
jump_timer = 0

jump_times_max = 4
jump_times = 0

//Attack
spikes_sep = 48
attack_times = 0

const_x = room_width / 9 * 7 + sprite_get_width(sprite_index) * instance_number(object_index)

//States values
function m_cactus_normal_state() {
	state = "normal"
	
	//Speed
	vspd = 0
	
	//Image
	a_start = 0
	a_end = 8
	
	image_spd = 1.1
}
m_cactus_normal_state()

function m_cactus_jump_charge_state() {
	state = "jump_charge"
	
	//Speed
	hspd = 0
	vspd = 0
	
	following_dragon_hspeed = true
	
	//Image
	a_start = 8
	a_end = 11
	
	image_spd = 1
}

function m_cactus_jump_state () {
	state = "jump"
	
	//Speed
	vspd = -jump_spd
	
	following_dragon_hspeed = false
	
	//Image
	a_start = 11
	a_end = 18
	
	image_spd = 1.3
}

function m_cactus_fall_state () {
	state = "fall"
	
	//Speed
	hspd = 0
	vspd = 0
	
	following_dragon_hspeed = false
	
	//Image
	a_start = 18
	a_end = 22
}

//Obstacle type
resistance_type = "destructible"

//Room