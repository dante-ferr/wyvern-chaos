


event_inherited()

//Position
var spr = sprite_index
sprite_sep(spr, true, 1, 0, 1, 1)

x = room_width + sep_left
y = global.floor_y[0] / 2
attack_x = room_width - 55

//Speed
vspd = 0
weight = 0

following_dragon_hspeed = true

//Push
attack_push = 8
push_resistance = .2

//Image
auto_side = false

//Attributes
hp = 400

//State
function f_dragon_normal_state() {
	state = "normal"
	
	//Image
	image_spd = 1.11
		
	a_start = 0
	a_end = 5
}

f_dragon_normal_state()

function f_dragon_attack_state() {
	state = "attack"
	
	//Image
	a_start = 5
	a_end = 17
}

//Attack
timer_attack_max = 210
timer_attack = timer_attack_max

//Obstacle type
resistance_type = "destructible"

//Room