event_inherited()

//Frames speed

//Position
var spr = sprite_index
sprite_sep(spr, true, 0, 1, 1, 0)
x = -sep_right
y = global.floor_y[0] - sep_bottom

cx_centre = room_width / 5 * 3
cx_variation = 40
cx_dir = 1
cx_spd = 1.7
const_x = cx_centre 

//Speed
run_spd = 3
jump_spd = 10

weight = .4
following_dragon_hspeed = true

//Push

//Collision
floor_collision = true

//Image
auto_side = false
image_spd = .75

//Attributes
hp = 600

//Attack
timer_spawn_treasure_max = 25
timer_spawn_treasure = timer_spawn_treasure_max

//Obstacle type
room_disappear_pos = -sprite_height
resistance_type = "destructible"