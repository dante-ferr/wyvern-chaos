


event_inherited()

//Push
if (push_timer > 0)
{
	push_timer --
	var lenx = lengthdir_x(push_strength, push_dir)
	var leny = lengthdir_y(push_strength, push_dir)
	if (lenx != 0 && push_hspd_affect = true) hspd = lenx
	if (leny != 0 && push_vspd_affect = true) vspd = leny
}
else
{
	push_hspd_affect = false
	push_vspd_affect = false
}

//Speed
x += hspd

if (im_dragon = true) image_angle = 0

if (floor_collision || ceil_collision)
{
	repeat(abs(vspd))
	{
		var cond =	[bbox_bottom + sign(vspd) < global.floor_y[plane],
			bbox_top + sign(vspd) > global.ceil_y]
		var y_spd_cond
		if (floor_collision = true) y_spd_cond = cond[0]
		else if (ceil_collision = true) y_spd_cond = cond[1]
		if (ceil_collision && floor_collision) y_spd_cond = cond[0] && cond[1]

		if (y_spd_cond = true)
		{
			y += sign(vspd)
			wall_col = false
		}
		else
		{
			vspd = 0
			wall_col = true
		}
	}
}
else
{
	y += vspd
}

if (weight > 0)
{
	vspd += weight
}

if (im_dragon = true) image_angle = angle