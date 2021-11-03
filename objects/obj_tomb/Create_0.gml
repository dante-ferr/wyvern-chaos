


event_inherited()

//Position
y =	global.floor_y[0] - sprite_height / 3 * 2
const_x = room_width / 4 * 3

//Position
var spr = sprite_index
sprite_sep(spr, true, 0, 0, 1, 1)
x = room_width + sep_left
y = global.floor_y[0] - sep_bottom

//Speed
push_resistance = 1000

//Image
auto_side = false

//Attributes
hp = 875

//State
function tomb_sleeping_state() {
	state = "sleeping"
	
	//Image
	a_start = 0
	a_end = 1
}
tomb_sleeping_state()

function tomb_appearing_state() {
	state = "appearing"
	
	//Speed
	following_dragon_hspeed = true
	
	//Image
	a_start = 1
	a_end = 7
	
	image_spd = 1.11
}

function tomb_normal_state() {
	state = "normal"
	
	//Image
	a_start = 7
	a_end = 11
	
	image_spd = 0.830
}

function tomb_attack_state() {
	state = "attack"
	
	//Image
	a_start = 11
	a_end = 18
	
	image_spd = 1.1
}

//Attack
timer_attack_start_max = 250
timer_attack_start = timer_attack_start_max

timer_attack_max = 150
timer_attack = timer_attack_max

//Obstacle type
resistance_type = "destructible"

//Room