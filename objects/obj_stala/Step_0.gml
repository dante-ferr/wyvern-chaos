


event_inherited()

randomize()

/*
if (set_pos = true)
{
	ii = choose(0, 1)
	
	//Position
	var y_pos =	[irandom_range(room_height, room_height + 128),
				irandom_range(sprite_height - 128, sprite_height)]

	y = y_pos[ii]

	//Brother
	var brother_chance = random(100)

	if (brother_chance < 42)
	{
		var yy =	[y - bro_separation - sprite_height,
					y + bro_separation]
		var bro = instance_create_layer(x, yy[image_index], "Instances_1", obj_stala)
		bro.ii = !ii
		bro.set_pos = false
		bro.newer = true
	}
	set_pos = false
}

//Image
image_spd = 0

image_index = ii