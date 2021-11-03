// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function position_predicting(goal, start_x, spd){
	var space = (start_x - goal) / spd
	obs_psl(start_x - space)
}