


event_inherited()

//State machine
switch(state)
{
	case "normal":
		//Speed
		hspd = constant_pos(x, const_x, .2, .075, run_spd)
		
		//Timer
		if (timer_attack > 0)
		{
			timer_attack --
		}
		
		//Attacking
		if (abs(const_x - x) < 5)
		{
			if (timer_attack <= 0)
			{
				timer_attack = timer_attack_max
				l_golem_attack_state()
			}
		}
		
		break
		
	case "attack":
		//Speed
		hspd = 0
		
		//Attack
		if (frame_check(12))
		{
			var shot = instance_create_layer(x + side * 10, y, "Instances_3", obj_lava_golem_fire_ball)
			shot.shooter = self
		}
		
		//Returning to normal state
		if (frame_check(a_end))
		{
			x += 20
			l_golem_normal_state()
			image_index = 6
		}
		break
}