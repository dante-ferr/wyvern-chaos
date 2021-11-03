


event_inherited()
randomize()

if (older = true)
{	
	//Pos
	y = global.ceil_y
	
	if (brother = noone)
	{
		//Thorns
		timer_smash = irandom(timer_smash_max)
		
		//Creating brother
		for (var i = 1; i < 4; i ++)
		{
			brother = instance_create_layer(x, y + sprite_height * i, layer, object_index)
			brother.older = false
			brother.timer_smash_max = timer_smash_max
			brother.timer_smash = timer_smash + (timer_smash_max / 4) * i
		}
	}
}

//Thorns
if (timer_smash >= timer_smash_max) timer_smash -= timer_smash_max
if (timer_smash < 0) timer_smash += timer_smash_max
timer_smash ++

if (timer_smash < timer_smash_max / 4) //Being activated
{
	if (frame_check(a_end))
	{
		resistance_type = "indestructible"
		image_spd_mult = 0
	}
	else image_spd_mult = 1
}
else //Being deactivated
{
	resistance_type = "ghost"
	if (image_index > frame_add) image_spd_mult = -1
	else image_spd_mult = 0
}

push_resistance = 1000