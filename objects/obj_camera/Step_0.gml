


//Camera shake
if (shake_time > 0)
{
	shake_time --
	randomize()
	shake_x = choose(-shake_power, shake_power)
	shake_y = choose(-shake_power, shake_power)
}
else
{
	shake_x = 0
	shake_y = 0
	shake_power = 0
}

//Position
x = room_width / 2 + shake_x
y = room_height / 2 + shake_y