


event_inherited()
randomize()

image_spd = 0
image_index = ii

//Creating the tree
if (root = true)
{
	var height = sprite_get_height(sprite_index)
	
	root = false
	var loop_max = col_height
	for (var i = 0; i < loop_max; i ++)
	{
		var xx = x
		var yy = y - (height / 2) * i
		var col = instance_create_layer(xx, yy, layer, object_index)
		col.root = false
		
		switch(i)
		{
			case 2:
				col.ii = 2
				break
			
			case 3:
				col.ii = 3
				col.resistance_type = "indestructible"
				break
			
			default:
				col.ii = 1
				break
		}
	}
	
	
}