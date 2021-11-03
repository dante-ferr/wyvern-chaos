


event_inherited()

//Frames speed

//Image
image_spd = 1.1

//Position
var spr = sprite_index
sprite_sep(spr, true, 0, 0, 1, 1)
x = room_width + sep_left
y = global.floor_y[0] - sep_bottom

//Speed
hspd = .5
vspd = 0

weight = .2
floor_collision = true

push_resistance = .2

//Attributes
hp = 175

//Obstacle type
resistance_type = "destructible"

//Clothes
timer_create_cloth_max = 50 / (abs(global.general_speed[0]) / 1.3)
timer_create_cloth = 0

clothes_number_max = 10
clothes_number = 0