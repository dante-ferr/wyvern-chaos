


event_inherited()

//Speed
//if (x > target_x + 4)
//{
	var dir = point_direction(x, y, target_x, target_y)
	lenx = lengthdir_x(spd, dir)
	leny = lengthdir_y(spd, dir)
//}

hspd = lerp(hspd, lenx, spd_amount)
vspd = lerp(vspd, leny, spd_amount)

//Angle
angle += angle_add