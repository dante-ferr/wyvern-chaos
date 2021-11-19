


event_inherited()

//State machine
switch(state)
{
	case "normal":
		//Speed
		hspd = run_spd * xscale
		
		if (x >= attack_x && xscale = 1)
		{
			skeleton_attack_state()
		}
		
		break
		
	case "attack":
		//Speed
		hspd = 0
		
		//Trowing axe
		if (frame_check(15))
		{
			attacked = true
			push_obj(true, true, 2, 9, 180)
				
			var shot = instance_create_layer(x + 10 * -side, y, layer, obj_bone)
			shot.shooter = self
			shot.returner = true
			
			with (shot)
			{
				//Speed
				attack_jump_start_speed_with_weight(obj_dragon_dad.const_x - x, y - obj_dragon_dad.y, .2)
			}
		}
		
		//Ending
		if (frame_check(a_end))
		{
			following_dragon_hspeed = false
			skeleton_normal_state()
			xscale = -1
		}
		
		break
}