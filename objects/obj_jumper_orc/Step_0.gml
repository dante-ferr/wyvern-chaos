


event_inherited()

//Speed
hspd = 0

//Image
if (xscale < 1.25)
{
	xscale += scale_add
	yscale += scale_add
}

//Attack
if (image_index > 5)
{
	image_spd = 0.830
}
if (frame_check(5))	
{
	push_obj(true, true, 2, 4, 127)
}

//Stopping animation
if (frame_check(a_end))
{
	image_spd_mult = 0
}