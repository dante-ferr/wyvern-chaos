


event_inherited()

if (ground = false)
{
	//Image
	angle += angle_add * dir

	//Fire particles
	particles_spawn(obj_wyler_fire_ball_particle, irandom_range(1, 2), 10, x, y, sprite_width / 2)
}

//Lava splash
if (vspd > 0)
{
	floor_collision = true
	if (ground = true && ground_frame = true)
	{
		ground_frame = false
		
		//Shake
		camera_shake(6, 2)
	}
}