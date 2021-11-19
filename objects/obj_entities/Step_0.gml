


event_inherited()

//General speed
if (following_dragon_hspeed = false)
{
	x += global.general_speed[plane]
}

//Ground
if (bbox_bottom + 1 < global.floor_y[plane])
{
	ground = false
}
else
{
	ground = true
}