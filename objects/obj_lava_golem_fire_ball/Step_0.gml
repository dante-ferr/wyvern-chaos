event_inherited()

//Particles
particles_spawn(obj_wyler_fire_ball_particle, irandom_range(1, 3), 15, x, y, 7)

if (mom = true)
{
	//Image
	xscale = 1.2
	yscale = 1.2
	
	//Obstacle type
	resistance_type = "indestructible"
	
	//Following Dragon direction
	if (set_mom_start_speed = true)
	{
		set_mom_start_speed = false
		hspd = 10
		vspd = -2
	}
	
	if (return_to_shooter = false)
	{
		var len = 6
		var dir = point_direction(x, y, obj_dragon_dad.x, obj_dragon_dad.y)
		hspd = lerp(hspd, lengthdir_x(len, dir), .025)
		vspd = lerp(vspd, lengthdir_y(len, dir), .025)
	
		//Creating sons
		if (x <= room_width / 4 * 3 && hspd < 0)
		{
			for (var i = 0; i < 3; i ++)
			{
				var son = instance_create_layer(x, y, layer, object_index)
				son.mom = false
				son.returner = false
				
				var dir_possibilities = [-4.5, 0, 4.5]
				var len = spd
				var dir = point_direction(x, y, obj_dragon_dad.x, obj_dragon_dad.y) + dir_possibilities[i]
				son.hspd = lengthdir_x(len, dir)
				son.vspd = lengthdir_y(len, dir)
			}
			
			instance_destroy()
		}
	}
}
else
{
	//Image
	xscale = .6
	yscale = .6
	
	//Obstacle type
	resistance_type = "destructible"
}