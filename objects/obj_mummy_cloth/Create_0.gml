


event_inherited()
randomize()

weight = 0

//Speed
target_x = -40
target_y = choose(random_range(global.ceil_y, global.floor_y[0]), random_range(global.ceil_y, global.floor_y[0] / 2))

spd_amount = .0235
lenx = 0
leny = 0

spd = 8

following_dragon_hspeed = true

//Image
auto_side = false

angle = random(360)
angle_add = random_range(-3, 3)

//Hp
hp = 100

//Obstacles
resistance_type = "destructible"