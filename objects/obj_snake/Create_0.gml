


event_inherited()

//Frames speed
frame_speed[image_number - 1] = .6

//Speed
hspd = 0
vspd = 0
run_spd = 0

side = -1
auto_side = false

weight = .2
floor_collision = true

push_resistance = .2

//Attack
attacked = false

attack_x = obj_dragon_dad.const_x + 250
attack_y = global.floor_y[0] / 10 * 6

//Attributes
hp = 300

//States
function snake_normal_state () {
	state = "normal"
	
	//Image
	a_start = 0
	a_end = 7
	
	image_spd = 0.75
}
snake_normal_state()

function snake_attacking_state () {
	state = "attacking"
	
	//Image
	a_start = 7
	a_end = 12
	
	image_spd = 1
}