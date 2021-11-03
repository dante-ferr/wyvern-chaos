


image_xscale -= size_reduction
image_yscale -= size_reduction

angle += angle_addition

y -= up_addition

if (image_xscale <= 0)
{
	instance_destroy()
}

x += global.general_speed[0]