


event_inherited()

//Frames speed
//frame_speed[1] = .7
//frame_speed[3] = .7

//Speed
run_spd = -.6

weight = .2

push_resistance = 1000
following_dragon_hspeed = true

//Position
var spr = spr_catapult
sprite_sep(spr, true, 0, 1, 1, 0)
x = room_width + sep_right
y = global.floor_y[0] - sep_bottom

//Collision
floor_collision = true

//Image
auto_side = true
image_spd = 1.2

//Attributes
hp = 400

//State	
state = "normal"

//Obstacle type
resistance_type = "destructible"
eliminate_from_spbm = false
spbm_reduction = true

//Room

//Appear
timer_appear_max = 200
timer_appear = timer_appear_max

//Attack
timer_attack_max = 40
timer_attack = timer_attack_max

attack_times = 1