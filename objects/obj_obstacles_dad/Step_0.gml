event_inherited()

//State machine
switch(state)
{
	case "destroyed":
		instance_destroy()
		instance_create_layer(x, y, "particles", obj_explosion)
		camera_shake(10, 1.9)
		break
}