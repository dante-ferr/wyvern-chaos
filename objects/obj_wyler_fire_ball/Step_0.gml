


event_inherited()
randomize()

//State Machine
switch (state)
{
	case "normal":
		//Speed
		if (set_spd = true)
		{
			set_spd = false
			
			hspd = lengthdir_x(spd, dir)
			vspd = lengthdir_y(spd, dir)
		}
		vspd += grav
		
		xscale = lerp(xscale, 1, .2)
		yscale = lerp(yscale, 1, .2)
		
		if (position_meeting(x, bbox_bottom, global.floor_y[0]))
		{
			state = "destroyed"
		}

		particles_spawn(obj_wyler_fire_ball_particle, irandom_range(1, 3), 15, x, y, 7)
		break
		
	case "destroyed":
		instance_destroy()
			
		break
}