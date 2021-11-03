


event_inherited()

//Image
angle -= 15

//Speed
if (instance_exists(dad))
{
	var len = spd
	var dir = point_direction(x, y, dad.x, dad.y)
	var amount
	amount = .012
	if (distance_to_object(dad) < 60 && can_be_catched = true) amount = .9

	hspd = lerp(hspd, lengthdir_x(len, dir), amount)
	vspd = lerp(vspd, lengthdir_y(len, dir), amount)

	//Be catched
	if (x < 150 || damage_maker != noone)
	{
		can_be_catched = true
	}
}
else
{
	state = "destroyed"
}