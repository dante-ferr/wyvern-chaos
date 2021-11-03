// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function sprite_sep(spr, use_mask, s_top, s_right, s_bottom, s_left){
	if (use_mask = true)
	{
		if (s_top = true) sep_top = sprite_get_yoffset(spr) - sprite_get_bbox_top(spr)
		if (s_right = true) sep_right = sprite_get_bbox_right(spr) - sprite_get_xoffset(spr)
		if (s_bottom = true) sep_bottom = sprite_get_bbox_bottom(spr) - sprite_get_yoffset(spr)
		if (s_left = true) sep_left = sprite_get_xoffset(spr) - sprite_get_bbox_left(spr)
	}
	else
	{
		if (s_top = true) sep_top = sprite_get_yoffset(spr)
		if (s_right = true) sep_right = sprite_get_width(spr) - sprite_get_xoffset(spr)
		if (s_bottom = true) sep_bottom = sprite_get_height(spr) - sprite_get_yoffset(spr)
		if (s_left = true) sep_left = sprite_get_xoffset(spr)
	}
}