


event_inherited()

//Speed
run_spd = 3
jump_spd = 16

following_dragon_hspeed = false

weight = .3

//Push

//Collision
floor_collision = true

//Image
auto_side = true

//Attributes
hp = 100

//Attack
attack_x = 0
min_attack_y = 0

//State	
function w_cat_normal_state() {
	state = "normal"
	
	//Image
	a_start = 0
	a_end = 6
}
w_cat_normal_state()

function w_cat_attack_state() {
	state = "attack"
	
	//Speed
	var d_ydist = y - obj_dragon_dad.y
	d_ydist = clamp(d_ydist, 30, y)
	attack_jump_start_speed_with_weight(obj_dragon_dad.const_x - x, d_ydist, "auto")
	
	//Image
	a_start = 6
	a_end = 8
	
	image_spd = 1.11
}

//Attack
attacked = false

//Obstacle type
resistance_type = "destructible"