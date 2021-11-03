if (instance_exists(mom)) tip_y = mom.y
else
{
	if (image_yscale > 0)
	{
		particles_spawn(obj_wyler_fire_ball_particle, irandom_range(1, 2), 35, x, sprite_height - 4, 1)
		tip_y -= disappear_spd
	}
	else
	{
		instance_destroy()
	}
}

x += global.general_speed[0]
tip_x = x