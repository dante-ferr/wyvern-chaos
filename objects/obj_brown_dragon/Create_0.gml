event_inherited()

//Frames speed
frame_speed[8] = .65

//Position
attack_x = 0

//Speed
hspd = 0
vspd = 0

fly_spd = 1.5

following_dragon_hspeed = true
push_resistance = .2

//Position
var spr = spr_brown_dragon
sprite_sep(spr, true, 1, 0, 1, 1)

x = room_width + sep_left
y = random_range(global.ceil_y + sep_top, global.floor_y[0] - sep_bottom)
const_x = room_width - 55

//Image
auto_side = false

//Attributes
hp = 525

//State	
function brown_d_flying() {
	state = "flying"
	
	//Image
	image_spd = 1
		
	a_start = 0
	a_end = 4
}
brown_d_flying()

function brown_d_attack() {
	state = "attack"
	
	//Image
	image_spd = 1.515
	
	a_start = 4
	a_end = 10
}

//Fly
fly_dir = choose(-1, 1)

//Attack
timer_attack_max = 87
timer_attack = timer_attack_max
attack_push = 7

//Obstacle type
resistance_type = "destructible"