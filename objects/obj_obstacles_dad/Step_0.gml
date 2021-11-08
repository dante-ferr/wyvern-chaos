event_inherited()

//State machine
switch(state)
{
	case "destroyed":
		instance_destroy()
		instance_create_layer(x, y, "particles", obj_explosion)
		camera_shake(10, 1.9)
		break
}

//Returner
if (returner = true)
{
	if (set_return_characteristics = true)
	{
		set_return_characteristics = false
		
		return_to_shooter = false
		return_damage = shooter.hp / 5
		immune_list = ds_list_create()
		resistance_type = "indestructible"
		target_hit = false
	}
	else if (instance_exists(damage_maker))
	{
		return_to_shooter = true
		
		var len = return_spd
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
	}
	
	if (return_to_shooter = true)
	{
		damage_to_obstacle(return_damage)
		if (target_hit)
		{
			instance_destroy()
		}
	}
}