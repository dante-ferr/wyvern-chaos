//Image
if (image_index != -1)
{
	var fs = frame_speed[floor(image_index)]
	
	if (fs = noone) image_speed = image_spd * image_spd_mult
	else image_speed = fs * image_spd_mult
	
	if (image_speed = infinity) image_speed = 0
}
if (image_index >= a_end || image_index < a_start) image_index = a_start

if (auto_angle = true) image_angle = angle

/*
frame_speed	=	10 * image_speed
1000				60

frame_speed	=	image_speed
1000				6

frame_speed * image_speed = 6000
image_speed = 6000 / (frame_speed + image_spd)