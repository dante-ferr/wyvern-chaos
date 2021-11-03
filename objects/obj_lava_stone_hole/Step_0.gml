


event_inherited()

if (x <= lava_stone_x_spawn)
{
	//Image
	if (image_index < a_end - frame_add) image_spd_mult = 1
	else image_spd_mult = 0

	//Creating lava stone
	if (create_lava_stone = true)
	{
		create_lava_stone = false
		
		instance_create_layer(x, y, "Instances_2", obj_lava_stone)
		
		//Shake
		camera_shake(10, 4)
	}
	
}
else
{
	image_spd_mult = 0
	
	//Start shake
	var ss_x = room_width / 8 * 7
	if (x < ss_x)
	{
		start_shake_power = lerp(0, .6, .1)
		camera_shake(1000, start_shake_power)
	}
}