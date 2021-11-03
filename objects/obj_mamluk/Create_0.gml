event_inherited()

//Position
var spr = sprite_index
sprite_sep(spr, true, 0, 0, 1, 1)
x = -sep_left
y = global.floor_y[0] - sep_bottom

const_x_medium = room_width / 8 * 5
const_x_sep = 70
const_x_spd = 2
const_x = const_x_medium

//Speed
run_spd = 3.25

weight = .2

//Push
push_resistance = 1000

//Collision
floor_collision = true

//Image
auto_side = false
image_spd = 0.955

//Attack
launched_sword = noone

//Attributes
hp = 800

//State
function mamluk_normal_state() {
	state = "normal"
	
	//Image
	a_start = 0
	a_end = 4
}
mamluk_normal_state()

function mamluk_attack_state() {
	state = "attack"
	
	//Image
	a_start = 4
	a_end = 12
}

//Attack
timer_attack_max = 220
timer_attack = timer_attack_max

with_sword = true

//Obstacle type
resistance_type = "destructible"