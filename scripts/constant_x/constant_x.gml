// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function constant_pos(axis, goal, dist_fraction, spd_amount, max_spd){
	var spd_axis
	if (axis = x) spd_axis = hspd
	else spd_axis = vspd
	
	var spd = lerp(spd_axis, clamp((goal - axis) * dist_fraction, -max_spd, max_spd), spd_amount)
	return spd
}