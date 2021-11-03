


event_inherited()

//Speed
hspd = .2

//Clothes
var border_sep = room_width / 5
if ((x < border_sep * 4 && x > border_sep) && clothes_number < clothes_number_max)
{
	if (timer_create_cloth > 0)
	{
		timer_create_cloth --
	}
	else
	{
		timer_create_cloth = timer_create_cloth_max
		clothes_number ++
		
		var clo = instance_create_layer(x, y, "Instances_3", obj_mummy_cloth)
		clo.hspd = clo.spd
	}
}