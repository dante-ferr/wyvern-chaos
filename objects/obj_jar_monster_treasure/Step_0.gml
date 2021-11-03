event_inherited()

//Goal position
if (abs(x - goal_x) > 4)
{
	goal_x += global.general_speed[0]
	
	var len = point_distance(x, y, goal_x, goal_y) / (80 / abs(global.general_speed[0]))
	var dir = point_direction(x, y, goal_x, goal_y)
	hspd = lengthdir_x(len, dir)
	vspd = lengthdir_y(len, dir)
}

//Image
angle += angle_spd * angle_dir