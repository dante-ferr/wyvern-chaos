event_inherited()

//Obstacle type
switch(resistance_type)
{
	case "destructible":
		if (set_default_pr = true)
		{
			if (push_resistance = 0) push_resistance = .2
			set_default_pr = false
		}
		if (auto_side = true)
		{
			side = sign(hspd + 0.0000000001)
		}
		
		break
	
	case "indestructible":
		if (set_default_pr = true)
		{
			if (push_resistance = 0) push_resistance = 1000
			set_default_pr = false
		}
		break
}

//Returner
if (returner = true)
{
	if (set_return_characteristics = true)
	{
		set_return_characteristics = false
		
		return_to_shooter = false
		return_damage = shooter.hp / 6
		immune_list = ds_list_create()
		resistance_type = "indestructible"
		target_hit = false
	}
	
	if (instance_exists(damage_maker))
	{
		var len = spd + damage_maker.spd
		if (instance_exists(shooter))
		{
			var dir = point_direction(x, y, shooter.x, shooter.y)
			hspd = lengthdir_x(len, dir)
			vspd = lengthdir_y(len, dir)
		}
		else
		{ 
			var dir = point_direction(dm_x, dm_y, x, y)
			hspd = lengthdir_x(len, dir)
			vspd = lengthdir_y(len, dir)
		}
		return_to_shooter = true
	}
}

//Push resistance