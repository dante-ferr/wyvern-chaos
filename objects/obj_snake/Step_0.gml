event_inherited()

//State Machine
switch (state)
{
	case "normal":
		//Speed
		hspd = run_spd
		
		//Attack
		var x_dist = attack_x - x
		if (x_dist > 0 && x_dist < 60)
		{
			if (attacked = false && obj_dragon_dad.y > attack_y)
			{
				snake_attacking_state()
				attacked = true
			}
		}
		break
		
	case "attacking":
		//Speed
		hspd = 0
	
		//Attacking
		if (frame_check(10))
		{
			push_obj(true, false, 1, 5, 0)
			
			var num_poi = 0	
			for (var i = 0; i < 2; i ++)
			{
				num_poi ++
				var poi = instance_create_layer(x, y, "Instances_3", obj_snake_poison)
				poi.attack_y = attack_y
				with (poi)
				{
					attack_jump_start_speed_with_weight(obj_dragon_dad.const_x - x, y - obj_dragon_dad.y - 9 * i, 10)
				}
			}
		}
		
		if (frame_check(a_end))
		{
			snake_normal_state()
		}
		break
}