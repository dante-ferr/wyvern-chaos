event_inherited()

//Being destroyed
if (x < room_disappear_pos || x > global.path_x ||
y < room_disappear_pos ||
y > room_height - room_disappear_pos)
{
	instance_destroy()
}

//Obstacle type
switch(resistance_type)
{
	case "destructible":
		if (hp <= 0)
		{
			state = "destroyed"
		}
		
		break
}

//Damage maker
damage_maker = noone

//Returner
/*if (returner = true && set_return_characteristics = false)
{
	if (return_to_shooter = true)
	{
		var dir = point_direction(x, y, shooter.x, shooter.y)
		hspd = lengthdir_x(spd, dir)
		vspd = lengthdir_y(spd, dir)
		
		damage_to_obstacle(return_damage)
		if (target_hit)
		{
			instance_destroy()
		}
	}
}*/

//Flash effect

//Scale
image_xscale = xscale * side
image_yscale = yscale