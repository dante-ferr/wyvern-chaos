


event_inherited()

//Frames speed
frame_speed[image_number - 1] = .4

//Position
var spr = sprite_index
sprite_sep(spr, true, 1, 0, 1, 1)

x = room_width + sep_left
y = global.floor_y[0] - sep_bottom

attack_x = room_width - 100
const_x = room_width / 4 * 3

//Speed
run_spd = 1.5

weight = .3

push_resistance = .3

floor_collision = true

//Image
auto_side = false

//Attributes
hp = 1500

//State
function l_golem_normal_state() {
	state = "normal"
	
	//Speed
	following_dragon_hspeed = true
	
	//Image
	a_start = 0
	a_end = 8
	
	image_spd = .9
}
l_golem_normal_state()

function l_golem_attack_state() {
	state = "attack"
	
	//Speed
	following_dragon_hspeed = false
	
	//Image
	a_start = 8
	a_end = 16
	
	image_spd = 1
}

//Attack
timer_attack_max = 200
timer_attack = timer_attack_max

//Obstacle type
resistance_type = "destructible"

//Room