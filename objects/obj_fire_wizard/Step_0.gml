


event_inherited()

//State machine
switch(state)
{
	case "normal":
		//Speed
		hspd = run_spd
		vspd = 0
		
		//Attacking
		if (x > room_width - sprite_width * 3)  f_wizard_attack_state()
		break
		
	case "attack":
		if (y >= attack_y)
		{
			//Speed
			hspd = lerp(hspd, 0, .05)
		}
		else if (frame_check(attack_frame))
		{
			//Speed
			vspd = 0
			
			if (fire_ball = noone)
			{
				//Attacking
				fire_ball = instance_create_layer(x - 10, y, "Instances_3", obj_fire_wizard_fire_ball)
				
				//Running away
				push_obj(true, true, 10000, 9, 0)
			}
		}
		
		if (frame_check(a_end)) image_spd = 0
		break
}

//Being destroyed
if (x > room_width + sprite_width)
{
	instance_destroy()
}