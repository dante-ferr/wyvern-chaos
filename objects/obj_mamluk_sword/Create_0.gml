


event_inherited()

dad = noone
can_be_catched = false

//Speed
spd = 16
var yy = obj_dragon_dad.y
yy = clamp(yy, 0, y)
var dir = point_direction(x, y, obj_dragon_dad.x, yy)
hspd = lengthdir_x(spd, dir)
vspd = lengthdir_y(spd, dir)

following_dragon_hspeed = true

//Push
push_resistance = .2

//Image
auto_side = false

//Obstacle type
resistance_type = "indestructible"