


event_inherited()

//Frames speed
//frame_speed[18] = .5

//Speed
run_spd = 0

weight = .35

floor_collision = true

//Attack
attack_is = 0
jump_x = 0//obj_dragon_dad.const_x - 9 + 51 * (abs(global.general_speed[0]) + (run_spd / 2))
jump_height = 0

attack_push = true

last_frame_sm = -1
frame_sm = 0

//Image
sprite_sep(sprite_index, false, 0, 0, 1, 0)

//Attributes
hp = 175

//////////State	
//Attack
attacked = false

function w_orc_normal_state() {
	state = "normal"
	
	//Speed
	vspd = 0
	
	push_resistance = .2
	following_dragon_hspeed = false
	
	//Image
	a_start = 0
	a_end = 8
	image_index = a_start
	
	image_spd = 1.1
	image_spd_mult = 1
	
	auto_side = true
	
	//Attack
	attack_push = true
}
w_orc_normal_state()

function w_orc_attack_state() {
	state = "attack"
	
	//Speed
	push_resistance = 1000
	following_dragon_hspeed = false
	
	//Image
	a_start = 8
	a_end = image_number - 1
	image_spd = attack_is
	
	side = -1
	auto_side = false
}