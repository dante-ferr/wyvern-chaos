function particles_spawn(part, part_number, chance, x1, y1, area) {
	var ch = random(100)
	if (ch < chance)
	{
		var part_list = array_create(part_number, noone)
		for (var i = 0; i < part_number; i ++)
		{
			var xx = x1 + random_range(-area, area)
			var yy = y1 + random_range(-area, area)
			var particle = instance_create_layer(xx, yy, "particles", part)
			part_list[i] = particle
		}
		return part_list
	}
}