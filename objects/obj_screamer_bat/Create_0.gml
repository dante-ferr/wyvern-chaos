event_inherited()

//Frames speed

//Speed
hspd = 0
vspd = 0

//Attributes
hp = 100

//State	
dragon_dist_to_attack = 150

function s_bat_normal_state() {
	state = "normal"
	
	//Speed
	weight = .075
	
	//Image
	image_spd = .8
	             
	//Image
	a_start = 0
	a_end = 6
}
s_bat_normal_state()

function s_bat_attacking_state() {
	state = "attacking"
	
	//Speed
	weight = 0
	
	//Image
	image_spd = 1.3
	
	//Image
	a_start = 6
	a_end = image_number
}

//Obstacle type
resistance_type = "ghost"

//Attack
timer_attack_max = 10
timer_attack = timer_attack_max