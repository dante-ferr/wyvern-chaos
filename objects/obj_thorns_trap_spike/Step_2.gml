


event_inherited()

//Image
image_spd = 6.666
//if (global.general_speed_add = 0) image_blend = c_blue

//Thorns
if (timer_thorns < timer_thorns_max / 2)
{
	if (frame_check(a_start)) image_spd_mult = 0 //Thorns are deactivated
	else image_spd_mult = -1 //Thorns are being deactivated
}
else if (timer_thorns >= timer_thorns_max / 2)
{
	if (frame_check(a_end)) //Thorns are activated
	{
		image_spd_mult = 0
		if (place_meeting(x, y, obj_dragon_dad)) game_restart()
	}
	else image_spd_mult = 1 //Thorns are being activated
}

if (timer_thorns >= timer_thorns_max) timer_thorns -= timer_thorns_max
timer_thorns ++

/*
else if (timer_thorns < 180) //Deactivating thorns
{
	if (image_index > frame_add) image_spd_mult = -1
	else image_spd_mult = 0
}
else
{
	if (image_index >= 2)
	{
		image_spd_mult = 0
	}
}