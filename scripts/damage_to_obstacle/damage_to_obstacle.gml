// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function damage_to_obstacle(shot_damage) {
	var obs = instance_place(x, y, obj_obstacles_dad)
	var obs_in_list = ds_list_find_index(immune_list, obs)
	if (obs != noone && obs_in_list = -1 && target_hit = false && (obs.resistance_type != "ghost"))
	{
		target_hit = true
		ds_list_add(immune_list, obs)
	
		obs.damage_maker = self
		obs.dm_x = x
		obs.dm_y = y
	
		with (obs)
		{
			if (resistance_type = "destructible")
			{
				//Attributes
				hp -= shot_damage
		
				//Flash
				flash_alpha = 1

				//Camera
				camera_shake(8, 2.2)
				
				//Push
				if (push_resistance < 1000)
				{
					var ps = damage_maker.push_strength / (push_resistance * 5)
					var dire = point_direction(damage_maker.x, damage_maker.y, x, y)
					push_obj(true, true, 1, ps, dire)
				}
			}
			if (returner = true)
			{
				return_to_shooter = true
			}
		}
	}
	else target_hit = false
}