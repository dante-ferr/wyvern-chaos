


event_inherited()

//Speed
run_spd = 2.25

push_resistance = 1000

following_dragon_hspeed = true

//Position
var spr = spr_catapult
sprite_sep(spr, true, 0, 1, 1, 0)
x = -sep_right
y = global.floor_y[0] - sep_bottom

//Image
auto_side = false

//Attributes
hp = 175

//Attack
attacked = false
fire_ball = noone

timer_attack_max = 45
timer_attack = timer_attack_max
attack_y = room_height / 5 * 2
attack_frame = 18

//State	
function f_wizard_normal_state() {
	state = "normal"
	
	//Image
	a_start = 0
	a_end = 8
	
	image_spd = 1
}

f_wizard_normal_state()

function f_wizard_attack_state() {
	state = "attack"
	
	fire_ball = noone
	
	//Image
	a_start = 8
	a_end = image_number
	
	image_spd = 1
	
	//Speed
	hspd = run_spd * 2.2
	vspd = (attack_y - y) / ((attack_frame - a_start) * 6)
}

//Obstacle type
resistance_type = "destructible"

//Room