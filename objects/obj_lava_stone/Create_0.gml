


event_inherited()
randomize()

sep_top = 0
sep_bottom = 0
sep_right = 0
sep_left = 0

//Position

//Speed
weight = .06
var future_y = obs_psl(x, sprite_index, global.ceil_y + sprite_height, global.floor_y[0] - sprite_height)
attack_jump_start_speed_with_weight(0, y - future_y, 0)

/*var spd_possibilities = 25
var max_spd = -4
var possible_spd = ds_list_create()
for (var i = 0; i > max_spd; i += max_spd / spd_possibilities)
{
	
}*/

//Image
angle = irandom(360)
dir = choose(-1, 1)
angle_add = random_range(2, 6)

//Attributes

//State

//Obstacle type
resistance_type = "indestructible"

//Lava splash
ground_frame = true

//Room