


event_inherited()

//Angle
angle_add = lerp(angle_add, 0, .1)

angle += angle_add

//Speed
hspd = -7
vspd += weight

x += hspd
y += vspd

//Being destroyed
if (y > room_height + sprite_height)
{	
	instance_destroy()
}