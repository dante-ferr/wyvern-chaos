


event_inherited()

//Image
auto_side = false

//Wave effect
uTime = shader_get_uniform(shd_wave, "Time");
uTexel = shader_get_uniform(shd_wave, "Texel");

//Speed
following_dragon_hspeed = false

//Obstacle type
resistance_type = "ghost"

//Tree
create_tree = true

tree_pieces = ds_list_create()
tree_piece_type = "root"

root = self

trunk_attachment_point_sep = 19
trunk_pieces_number = irandom_range(6, 12)

top_angle = 0
top_angle_dir = choose(-1, 1)
top_angle_add = random_range(.6, 1.4)

//Room
room_disappear_pos = -30000