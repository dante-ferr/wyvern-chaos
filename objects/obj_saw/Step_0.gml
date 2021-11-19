


event_inherited()

//Circle
circle_angle += spd

var xx = circle_center_x + lengthdir_x(circle_radius, circle_angle)
var yy = circle_center_y + lengthdir_y(circle_radius, circle_angle)
	
hspd = xx - x
vspd = yy - y

circle_center_x += global.general_speed[plane]

//Image
angle += angle_add

//Room
room_disappear_pos = - (circle_radius + sprite_width * 2)