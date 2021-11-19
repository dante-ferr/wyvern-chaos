

//Position
x += global.general_speed[0]
tip_x = x
if (tip_y < sy_start || tip_y > sy_end) spd = 0
tip_y += spd

//Shake
/*if (shake = true)
{
	camera_shake(5, .75)
	shake = false
}*/

//Setting speed

/*if (set_speed = true)
{
	max_spd *= abs(global.general_speed[0])
	var ps_number = 20
	var r_max = max_spd / 2
	var r_add = max_spd / ps_number
	
	var pos_spd = ds_list_create()
	for (var i = -r_max; i < r_max + r_add; i += r_add)
	{
		var spd_add = true
		for (var j = 0; j < 2; j ++)
		{
			sprite_sep(spr_crane_blocks, 1, 0, 1, 0, 1)
			var my_contact_x = [x - sep_left, x + sep_right]
		
			sprite_sep(object_get_sprite(global.current_dragon), 1, 0, 1, 0, 1)
			var dragon_contact_x = [obj_dragon_dad.const_x + sep_right, obj_dragon_dad.const_x - sep_left]
		
			var frames_to_contact_x = dist_to_frames(my_contact_x[j] - dragon_contact_x[j], 0)
			
			var future_y = clamp(tip_y + (i * frames_to_contact_x), sy_start, sy_end)
			
			if (path_meeting(x, future_y, sep_top, sep_bottom, sep_right, sep_left))
			{
				spd_add = false
			}
		}
		
		if (spd_add = true) ds_list_add(pos_spd, i)
	}
	
	
	var list_size = ds_list_size(pos_spd)
	if (list_size > 0) spd = ds_list_find_value(pos_spd, irandom(list_size - 1))
	else spd = 0
	
	set_speed = false
}*/

//Block
if (instance_exists(block))
{
	block.x = x
	block.y = tip_y + block_rope_sep
}
