


event_inherited()
randomize()

//Brother
if (older = true)
{
	//Pos
	y = global.floor_y[0]
	
	if (create_brother = true)
	{
		//Creating brother
		brother = instance_create_layer(x, y - sprite_height, layer, object_index)
		brother.older = false
		brother.timer_thorns = timer_thorns + timer_thorns_max / 2
		brother.timer_thorns_max = timer_thorns_max
		
		create_brother = false
	}
}

//Sons
if (create_sons = true)
{
	var spikes_area = 120
	var spikes_number = 6
	for (var i = 0; i < spikes_number; i ++)
	{
		var yy = y - 10 - (spikes_area / spikes_number * i)
		
		var spike = instance_create_depth(x, yy, depth - 1, obj_thorns_trap_spike)
		spike.timer_thorns = timer_thorns
		spike.timer_thorns_max = timer_thorns_max
		
		if (older = true && i = 0) spike.draw_bones = true
	}
	
	create_sons = false
}