


event_inherited()

//Path
if (spd != 0)
{
	var spr = spr_saw_path
	var dist = 2

	for (var i = 0; i < 360 / dist; i ++)
	{
		path_angle = i * dist
		var len = circle_radius
		var dir = path_angle
		var xx = circle_center_x + lengthdir_x(len, dir)
		var yy = circle_center_y + lengthdir_y(len, dir)
		draw_sprite(spr, 0, xx, yy)
	}
}

draw_self()