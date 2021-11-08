event_inherited()

//Obstacle type
switch(resistance_type)
{
	case "destructible":
		if (set_default_pr = true)
		{
			if (push_resistance = 0) push_resistance = .2
			set_default_pr = false
		}
		if (auto_side = true)
		{
			side = sign(hspd + 0.0000000001)
		}
		
		break
	
	case "indestructible":
		if (set_default_pr = true)
		{
			if (push_resistance = 0) push_resistance = 1000
			set_default_pr = false
		}
		break
}

//Push resistance