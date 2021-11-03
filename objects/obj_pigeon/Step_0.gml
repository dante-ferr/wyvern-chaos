


event_inherited()

//Jumping
hspd = run_spd
if (frame_check(1 - frame_add))
{
	if (y >= max_fall_pos) image_spd_mult = 1
	else image_spd_mult = 0
}

if (frame_check(2))
{
	attack_jump_start_speed_with_weight(0, abs(y - ystart), 0)
}