


event_inherited()

if (!instance_exists(root))
{
	instance_destroy()
}
else
{
	//State machine
	switch(tree_piece_type)
	{
		case "root":
			tree_size = trunk_attachment_point_sep * trunk_pieces_number
			
			//Position
			y = global.floor_y[0]
			
			//Image
			image_index = 1
		
			if (create_tree = true)
			{
				create_tree = false
				ds_list_add(tree_pieces, self)
			
				//Creating trunks
				for (var i = 0; i < trunk_pieces_number; i ++)
				{
					var yy = y - trunk_attachment_point_sep * (i + 1)
					var trunk = instance_create_layer(x, yy, layer, object_index)
					trunk.depth = depth - (i + 1)
					trunk.tree_piece_type = "trunk"
					trunk.root = self
				
					ds_list_add(tree_pieces, trunk)
				}
	
				//Creating top
				var yy = y - trunk_attachment_point_sep * (trunk_pieces_number + 1)
				var top = instance_create_layer(x, yy, "Instances_1", object_index)
				top.depth = depth - trunk_pieces_number - 1
				top.tree_piece_type = "top"
				top.root = self
	
				ds_list_add(tree_pieces, top)
			}
			
			var obj = ds_list_find_value(tree_pieces, 1)
			if (instance_exists(obj))
			{
				angle = obj.angle
			}
			
			//Room
			room_disappear_pos = -tree_size * 1.25
		
			break
		
		case "trunk":
			var my_tree_piece_index = ds_list_find_index(root.tree_pieces, id)
			var attachment_piece = ds_list_find_value(root.tree_pieces, my_tree_piece_index - 1)
			var attached_piece = ds_list_find_value(root.tree_pieces, my_tree_piece_index + 1)
			
			//Image
			image_index = 1
		
			if (instance_exists(attachment_piece) && instance_exists(attached_piece))
			{
				//Angle
				var val1 = point_direction(x, y, attachment_piece.x, attachment_piece.y)
				var val2 = point_direction(x, y, attached_piece.x, attached_piece.y)
		
				angle = lerp(val1, val2, .5) + 180
		
				//Position
				var amount = .5
				hspd = lerp(attachment_piece.hspd, attached_piece.hspd, amount)
				vspd = lerp(attachment_piece.vspd, attached_piece.vspd, amount)
			}
		
			break
		
		case "top":
			//Obstacle
			resistance_type = "indestructible"
			
			//Image
			image_index = 2
		
			//Angle
			top_angle += top_angle_dir * top_angle_add
			if (top_angle >= 360) top_angle -= 360
			if (top_angle < 0) top_angle += 360
		
			angle = point_direction(root.x, root.y, x, y) - 90
		
			var xdist_to_root = abs(root.x - x)
			xscale = 1.1 / (xdist_to_root / 370 + 1)

			//Position
			var amount = 1
		
			var lenx = root.tree_size / 1.15
			var leny = lenx / 3
			var dir = top_angle + 90
						
			hspd = (root.x + lengthdir_x(lenx, dir)) - x
			vspd = (root.y - root.tree_size + leny + lengthdir_y(leny, dir)) - y
			//var len = 3
			//hspd = lerp(hspd, lengthdir_x(len, dir), amount)
			//vspd = lerp(vspd, lengthdir_y(len, dir), amount)
		
			break
	}
}