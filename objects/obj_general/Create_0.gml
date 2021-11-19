/// @description Insert description here
// You can write your code in this editor

//////////////////// ITEM STORAGE ////////////////////
global.enemy_drops = ds_grid_create(100, 3)
//ds_grid_fill(global.enemy_drops, 0, )

//////////////////// OBSTACLES ////////////////////
//Obstacles
global.obstacles = array_create(2, -1)//ds_grid_create(zones_number, 2)
global.simultaneous_pb_max = 0
global.simultaneous_pb = 0

obj_gargoyle = "abacate"