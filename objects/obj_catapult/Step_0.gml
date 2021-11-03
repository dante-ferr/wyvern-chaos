


event_inherited()

//Appearing
if (timer_appear > 0)
{
	following_dragon_hspeed = true
	timer_appear --
	
	if (attack_times > 0)
	{
		if (timer_attack > 0)
		{
			timer_attack --
		}
		else
		{
			attack_times --
			var goal_y = [obj_dragon_dad.y]
			var stone = instance_create_layer(x, y, "Instances_3", obj_catapult_stone)
			stone.goal_y = goal_y[attack_times]
			
			timer_attack = timer_attack_max
		}
	}
}
else
{
	following_dragon_hspeed = false
	hspd = run_spd
	
	if (x < room_width / 3 * 2 && spbm_reduction = true)
	{
		global.simultaneous_pb --
		spbm_reduction = false
	}
}