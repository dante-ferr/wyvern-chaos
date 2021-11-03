


event_inherited()

hspd = 0
vspd = 0

//Creating tail
if (create_tail = true)
{
	var tail = instance_create_layer(x, y, "Instances_1", obj_scorpion_tail)
	tail.dad = self
	create_tail = false
}