event_inherited()

//Attributes
hp = 100

//Obstacle type
resistance_type = "indestructible"

//Image
ii = 0
image_spd_mult = 0

//Brother
/*newer = false
set_pos = true
bro_separation = random_range(-18, 9)*/

var caves = ds_zone_find("Caves")
var volcano = ds_zone_find("Volcano")

//Stala type
switch(global.current_zone)
{
	case caves:
		sprite_index = spr_stala
		
		break
		
	case volcano:
		sprite_index = spr_volcano_stala
		
		break
}