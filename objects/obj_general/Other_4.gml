/// @description Insert description here
// You can write your code in this editor

switch (room)
{
	case rm_run:
		//Creating Run General
		instance_create_layer(x, y, layer, obj_run_general)
		
		//Creating Camera object
		instance_create_layer(x, y, layer, obj_camera)
		break
}