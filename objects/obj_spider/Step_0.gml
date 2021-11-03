


event_inherited()

var len = spd
var dir = point_direction(x, y, obj_dragon_dad.x, obj_dragon_dad.y)
var spd_to_player = lengthdir_y(len, dir)
vspd = lerp(vspd, spd_to_player, .035)

if (state != "neutral" || (state = "neutral" && frame_check(a_end)))
{
	var vspd_inertia_var = .2
	if (vspd < -vspd_inertia_var)
	{
		if (state = "falling") spider_neutral_state()
		else spider_uping_state()
	}
	else if (vspd > vspd_inertia_var)
	{
		if (state = "uping") spider_neutral_state()
		else spider_falling_state()
	}
}

switch state
{
	case "neutral":
		if (frame_check(a_end))
		{
			state = ""
		}
		break
}