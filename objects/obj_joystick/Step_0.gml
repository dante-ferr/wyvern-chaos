/// @description Insert description here
// You can write your code in this editor

if (position_meeting(mouse_x, mouse_y, self))
{
	//Starting to be held
	if (mouse_check_button_pressed(mb_left))
	{
		being_held = true
	}
}

if (being_held = true)
{
	//Image
	scale = default_scale - .25
	
	//Angle
	angle = point_direction(x, y, mouse_x, mouse_y)
	
	//No longer being held
	if (mouse_check_button_released(mb_left))
	{
		being_held = false
	}
}
else
{
	scale = default_scale
}

image_xscale = lerp(image_xscale, scale, .2)
image_yscale = lerp(image_yscale, scale, .2)