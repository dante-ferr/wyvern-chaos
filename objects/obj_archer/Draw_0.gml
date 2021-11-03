


event_inherited()
draw_self()

//Target
if (attacked = true && target_scale < 1.1)
{
	target_alpha = lerp(target_alpha, 0, .1)
}
else if (target_pos = true)
{
	target_alpha = lerp(target_alpha, .75, .1)
}
target_scale = lerp(target_scale, 1, .1)

draw_sprite_ext(spr_target, 0, obj_dragon_dad.const_x, target_y, target_scale, target_scale, target_rot, c_white, target_alpha)