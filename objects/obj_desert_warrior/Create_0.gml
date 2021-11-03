


event_inherited()

//Frames speed

//Position
var spr = sprite_index
sprite_sep(spr, true, 0, 0, 1, 1)
x = -sep_left
y = global.floor_y[0] - sep_bottom

attack_x = 130
attack_x_jump = 0
attack_push = true

//Speed
run_spd = 3
hspd = 0
vspd = 0

weight = .35

floor_collision = true

//Image

//Pos
const_x = 160

//Attributes
hp = 500

//Obstacle type
resistance_type = "destructible"

//////////State
state = "normal"

//Jump
jump_spd = 10

jump_timer_max = 70
jump_timer = jump_timer_max

jump_times_max = 4
jump_times = 0

//Attack
attack_times_max = 3
attack_times = 0

ground_attack = false
ground_attack_jump_spd = 2.5

//States values
function d_warrior_normal_state() {
	state = "normal"
	
	//Speed
	vspd = 0
	push_resistance = .2
	following_dragon_hspeed = true
	attack_push = true
	
	//Image
	a_start = 0
	a_end = 8
	image_spd = 1.15
}
d_warrior_normal_state()

function d_warrior_jump_state() {
	state = "jump"
	
	//Speed
	hspd = 0
	vspd = 0
	
	push_resistance = 1000
	following_dragon_hspeed = true
	
	//Image
	a_start = 8
	a_end = 14
	image_spd = 1.2
}

function d_warrior_attack_state() {
	state = "attack"
	
	//Speed
	push_resistance = 1000
	following_dragon_hspeed = true
	
	//Image
	a_start = 14
	a_end = 25
	image_spd = 1.1
}