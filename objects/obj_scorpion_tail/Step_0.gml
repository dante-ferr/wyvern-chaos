


event_inherited()

dragon_dist = distance_to_object(obj_dragon_dad)
var dragon_dir = point_direction(x, y, obj_dragon_dad.x, obj_dragon_dad.y)

//On dad pos
x = dad.x
y = dad.y

hspd = -global.general_speed[0]

if (back_to_normal = true)
{
	//Paused if I'm on animation start
	if (frame_check(a_start))
	{
		image_spd_mult = 0
	}
	
	var amount
	if (image_index > 1) amount = .03
	else amount = .5
	if (image_index < 3)
	{
		var a_dif = angle_difference(0, angle)
		if (abs(a_dif) > 2) angle += a_dif * amount
	}
}
else
{
	//Speeding up if i'm near to the dragon
	if (animation_accelerated = false)
	{
		image_spd_mult = 0
		if (dragon_dist < abs(sprite_width) * .7 - tail_sep && (dragon_dir > 100 && dragon_dir < 260))
		{
			image_spd_mult = 1
			animation_accelerated = true
		}
	}

	if (frame_check(3))
	{
		//Dragon direction
		angle = dragon_dir + 180
	
		with(dad)
		{
			//Push
			push_obj(true, true, 3, 7, dragon_dir)
		}
	}

	//Inversing is
	if (frame_check(a_end))
	{
		back_to_normal = true
		image_spd_mult = -1
	}
}