


event_inherited()

//State machine
switch(state)
{
	case "waiting":
		if (x < room_width + 48)
		{
			state = "normal"
			dir = point_direction(x, y, obj_dragon_dad.x, obj_dragon_dad.y)
		}
		break
		
	case "normal":
		len = spd
		if (x > obj_dragon_dad.const_x + 100)
		{
			dir = lerp(dir, point_direction(x, y, obj_dragon_dad.x, obj_dragon_dad.y), .06)
		}
		
		x += lengthdir_x(len, dir)
		y += lengthdir_y(len, dir)
		break
}