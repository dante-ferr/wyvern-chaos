//Position
x += global.general_speed[0]
tip_x = x
var spr_h = 1//sprite_get_height(sprite_index)
if (tip_y < sy_start / spr_h ||
tip_y > sy_end / spr_h)
{
	spd = 0
}

tip_y += spd

//Shake
/*if (shake = true)
{
	camera_shake(5, .75)
	shake = false
}*/

//Setting speed
sprite_sep(spr_crane_blocks, true, 1, 1, 1, 1)
if (x < room_width + sep_right && set_speed = true)
{
	function frames_to_contact_x(index) {
		var spr = object_get_sprite(global.current_dragon)
		var d_sep_right = sprite_get_bbox_right(spr) - sprite_get_xoffset(spr)
		var d_sep_left = sprite_get_xoffset(spr) - sprite_get_bbox_left(spr)
		
		var spr = spr_crane_blocks
		var cb_sep_right = sprite_get_bbox_right(spr) - sprite_get_xoffset(spr)
		var cb_sep_left = sprite_get_xoffset(spr) - sprite_get_bbox_left(spr)
		
		var my_contact_x = [x - cb_sep_left, x + cb_sep_right]
		var dragon_contact_x = [obj_dragon_dad.const_x + d_sep_right, obj_dragon_dad.const_x - d_sep_left]
		
		return dist_to_frames(my_contact_x[index] - dragon_contact_x[index], 0)
		//return abs((my_contact_x[index] - dragon_contact_x[index]) / global.general_speed[0])
	}
	
	max_spd *= abs(global.general_speed[0])
	var ps_number = 8
	var r_max = max_spd / 2
	var r_add = max_spd / ps_number
	
	var pos_spd = ds_list_create()
	for (var i = -r_max; i < r_max + r_add; i += r_add)
	{
		var spd_add = true
		for (var j = 0; j < 2; j ++)
		{
			future_y[j] = tip_y + (i * frames_to_contact_x(j))
			future_y[j] = clamp(future_y[j], sy_start, sy_end)
			
			if (path_meeting(x, future_y[0], sep_top, sep_bottom, sep_right, sep_left))
			{
				spd_add = false
			}
		}
		
		if (spd_add = true)
		{
			ds_list_add(pos_spd, i)
		}
	}
	
	var list_size = ds_list_size(pos_spd)
	if (list_size > 0)
	{
		spd = ds_list_find_value(pos_spd, irandom(list_size - 1))
		//show_debug_message("Rope speed: " + string(spd))
	}
	else
	{
		spd = sign((room_width / 2) - y) * (obj_run_general.path_size_average / frames_to_contact_x(0))
	}
	
	set_speed = false
}

//Block
if (instance_exists(block))
{
	block.x = x
	block.y = tip_y + block_rope_sep
}