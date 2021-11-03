


event_inherited()

//Position
const_y = ystart

//Bouncing
bounce = choose(-1, 1)
bounce_strength = .3

//Speed
vspd = random_range(-bounce_strength, bounce_strength)
push_resistance = .1

floor_collision = true
ceil_collision = true

//Image
image_spd = 0.555
image_index = random(a_end)

//Attributes
hp = 160

//States
state = "normal"

//Obstacle type
resistance_type = "destructible"