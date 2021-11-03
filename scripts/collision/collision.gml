function collision(wall){
	
	if (wall = "tiles") //If the wall is a tilemap
	{
		var r_times
		if (floor(hspd) = hspd) r_times = 10
		else r_times = 1
		repeat(abs(hspd * r_times))
		{
			if (!tile_meeting(x + sign(hspd), y, "walls"))
			{
				x += sign(hspd) / r_times
			}
			else
			{
				hspd = 0
			}
		}
		
		var r_times
		if (floor(vspd) = vspd) r_times = 10
		else r_times = 1
		repeat(abs(vspd * r_times))
		{
			if (!tile_meeting(x, y + sign(vspd), "walls"))
			{
				y += sign(vspd) / r_times
			}
			else
			{
				vspd = 0
			}
		}
	}
	else //If the wall is an object
	{
		var r_times
		if (floor(hspd) = hspd) r_times = 10
		else r_times = 1
		repeat(abs(hspd * r_times))
		{
			if (!place_meeting(x + sign(hspd), y, wall))
			{
				x += sign(hspd) / r_times
			}
			else
			{
				hspd = 0
			}
		}
		
		var r_times
		if (floor(vspd) = vspd) r_times = 10
		else r_times = 1
		repeat(abs(vspd * r_times))
		{
			if (!place_meeting(x, y + sign(vspd), wall))
			{
				y += sign(vspd) / r_times
			}
			else
			{
				vspd = 0
			}
		}
	}
}