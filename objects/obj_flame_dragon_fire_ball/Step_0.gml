


event_inherited()

//Particles
particles_spawn(obj_wyler_fire_ball_particle, irandom_range(1, 3), 15, x, y, 7)

var pivot_hspd = -spd
var amount = 1//.2

if (i_am_pivot = false)
{
	//Circle
	angle_in_pivot += angle_add
	pivot_x += pivot_hspd
	circle_radius = lerp(circle_radius, circle_radius_max, .0225)
	
	var xx = pivot_x + lengthdir_x(circle_radius, angle_in_pivot)
	var yy = ystart + lengthdir_y(circle_radius, angle_in_pivot)
	var len = distance_to_point(xx, yy)//distance_to_point(xx, yy) / 11
	var dir = point_direction(x, y, xx, yy)
	
	hspd = lerp(hspd, lengthdir_x(len, dir), amount)
	vspd = lerp(vspd, lengthdir_y(len, dir), amount)
}
else
{
	//Speed
	hspd = pivot_hspd
}