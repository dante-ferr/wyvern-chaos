event_inherited()

//////Commands
if (state != "attacking")
{
	//Fire ball
	/*if (timer_attack > 0)
	{
		timer_attack --
	}
	else
	{
		var fb_command = mouse_check_button_pressed(mb_left)
		if (fb_command)
		{
			//Mx clamp
			var mx = clamp(mouse_x, x + 40, room_width)
			var my = mouse_y
		
			//Creating fire ball
			var len = 6
			var dir = point_direction(x, y, mx, my)
			var xx = x + lengthdir_x(len, dir)
			var yy = y + lengthdir_y(len, dir)
			var fb = instance_create_layer(xx, yy, "Instances_3", obj_wyler_fire_ball)
		
			//Affecting the fire ball
			fb.dir = dir
		
			//Being affected
			if (x > 20)
			{
				hspd -= lengthdir_x(8, dir)
				vspd -= lengthdir_y(5, dir)
			}
			
			state = "attacking"
			timer_attack = timer_attack_max
		}
	}*/
}

//////State Machine
switch (state)
{
	case "fly":
		
		break
	
	case "attack_0":
		//Attacking
		if (frame_check(11))
		{
			//Mx clamp
			var mx = clamp(mouse_x, x + 40, room_width)
			var my = mouse_y
		
			//Creating fire ball
			var len = 6
			var dir = point_direction(x, y, mx, my)
			var xx = x + lengthdir_x(len, dir)
			var yy = y + lengthdir_y(len, dir)
			var fb = instance_create_layer(xx, yy, "Instances_3", obj_wyler_fire_ball)
			camera_shake(2, 1.5)
		
			//Affecting the fire ball
			fb.dir = dir
		
			//Being affected
			if (x > 20)
			{
				hspd -= lengthdir_x(8, dir)
				vspd -= lengthdir_y(5, dir)
			}
		}
		
		//Ending attack
		if (frame_check(a_end)) change_dragon_state("fly")
		break
	
	case "attack_1":
		
		break
	
	case "attack_2":
		
		break
	
	case "damage":
		
		break
}