/// @description Insert description here
// You can write your code in this editor

event_inherited()
draw_self()

//Shot laser
sl_alpha = lerp(sl_alpha, shot_laser * .8, .2)

if (sl_alpha > 0)
{
	for (var i = 0; i < shot_number; i ++)
	{
		var dir = point_direction(x, y, shot_goal_x, shot_goal_y[i])
		var xx = x + lengthdir_x(shot_sep, dir)
		var yy = y + lengthdir_y(shot_sep, dir)
		
		var laser_color = make_color_rgb(255, 246, 79)
		
		draw_set_alpha(sl_alpha)
		draw_line_width_color(xx, yy, shot_goal_x, shot_goal_y[i], 2, laser_color, laser_color)
		draw_set_alpha(1)
		
		//Laser explosion
		if (timer_create_laser_explosion > 0) timer_create_laser_explosion --
		else if (image_index < attack_frame && state = "attack")
		{
			timer_create_laser_explosion = timer_create_laser_explosion_max
			
			var l_ex_scale = .5
			var l_ex = instance_create_layer(xx, yy, layer, obj_light_explosion)
			l_ex.following_dragon_hspeed = true
			
			l_ex.image_xscale = l_ex_scale
			l_ex.image_yscale = l_ex_scale
			//l_ex.image_alpha = sl_alpha
			l_ex.image_spd = 1.75
		}
	}
}