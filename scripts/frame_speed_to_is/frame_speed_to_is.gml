// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function frame_speed_to_is(frame){
	var fd = 1 / (3 * (frame_speed[frame] + image_spd) / 500)
	return fd
}