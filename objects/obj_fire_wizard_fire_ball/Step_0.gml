event_inherited()


if (image_index >= image_number - 1)
{
	//Image
	image_spd_mult = 0
	
	if (xscale < 1.25)
	{
		xscale += scale_add
		yscale += scale_add
	}
	
	//Speed
	if (set_spd = true)
	{
		var len = spd
		var dir = point_direction(x, y, obj_dragon_dad.x, obj_dragon_dad.y)
		hspd = lengthdir_x(len, dir)
		vspd = lengthdir_y(len, dir)
		set_spd = false
	}
	
	//Particles
	particles_spawn(obj_wyler_fire_ball_particle, irandom_range(3, 9), 35, x, y, sprite_width / 2.5)
}