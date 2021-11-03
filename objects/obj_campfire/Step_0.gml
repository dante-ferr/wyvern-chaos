


event_inherited()

//Creating smoke
if (timer_create_smoke > 0)
{
	timer_create_smoke --
}
else if (x > - 40)
{
	var xx = random_range(x - smoke_create_sep, x + smoke_create_sep)
	var smo = instance_create_depth(xx, smoke_start_y, depth + 1, obj_campfire_smoke)
	smo.dad = self
	smo.up_addition = smo_up
	
	timer_create_smoke = random_range(timer_create_smoke_max[0], timer_create_smoke_max[1])
}