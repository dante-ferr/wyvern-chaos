


event_inherited()

//Growing
xscale += size_addition
yscale += size_addition

//Rotationing
angle += angle_addition

//Uping
y -= up_addition

//Disappearing
if (y < global.floor_y[0] / 2)
{
	image_alpha -= alpha_reduction
}

//Being destroyed
if (image_alpha <= 0 || y < -sprite_height / 2)
{
	instance_destroy()
}

//Checking if my dad isn't alive
if (!instance_exists(dad))
{
	alpha_reduction = start_alpha_reduction * 6.75
}