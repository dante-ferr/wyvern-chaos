event_inherited()

//Frame duration

//Speed
run_spd = 2.5

push_resistance = .2
weight = .2

following_dragon_hspeed = true

//Position
attack_x = room_width / 9 * 7 + sprite_get_width(sprite_index) * instance_number(object_index)
x = -30
y = global.floor_y[0] - 64

//Image
image_xscale = 1
xscale = 1
yscale = 1

auto_side = false

//Attributes
hp = 175

//State	
function skeleton_normal_state() {
	state = "normal"
	
	//Speed
	vspd = 0
	
	//Image
	image_spd = 1.4
	a_start = 0
	a_end = 8
}

skeleton_normal_state()

function skeleton_attack_state() {
	state = "attack"
	
	//Speed
	vspd = 0
	following_dragon_hspeed = false
	
	//Image
	image_spd = 1 + abs(global.general_speed[0]) / 6
		
	a_start = 8
	a_end = image_number
}

//Obstacle type
resistance_type = "destructible"

//Attack
attacked = false

//Collision
floor_collision = true