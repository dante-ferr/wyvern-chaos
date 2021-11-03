


event_inherited()
randomize()

image_spd = 0
image_index = ii

//Creating the tree
if (root = true)
{
	root = false

	for (var i = 0; i < trunk_pieces_number; i ++)
	{
		var xx = x
		var yy = y - 16 - log_height * i
		var log = instance_create_layer(xx, yy, layer, obj_tree)
		log.ii = 1
		log.root = false
		if (i = trunk_pieces_number) log.top = true
	}
	
	var top = instance_create_layer(x, y - 16 - log_height * trunk_pieces_number, "Instances_1", obj_tree)
	top.root = false
	top.ii = 2
	top.resistance_type = "indestructible"
}