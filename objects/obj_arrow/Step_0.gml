


event_inherited()

//Speed
if (set_target = false) image_alpha = 1
if (set_target = true)
{
	/*var len = spd
	var dir = point_direction(x, y, obj_dragon_dad.const_x, target_y)
	hspd = lengthdir_x(len, dir) - global.general_speed[0]
	vspd = lengthdir_y(len, dir)*/
	
	attack_jump_start_speed_with_weight(obj_dragon_dad.const_x - x, y - target_y - 10, .2)
	set_target = false
}

angle = point_direction(x, y, x + hspd, y + vspd)

//Image
size += .0075
xscale = size
yscale = size