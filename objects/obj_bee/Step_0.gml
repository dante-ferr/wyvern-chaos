


event_inherited()

//Speed
hspd = run_spd

//Bounce
var bounce_max = bounce_strength * bounce
var amount = .075
vspd = lerp(vspd, bounce_max, amount)

if ((vspd >= bounce_max - .05 && bounce_max > 0) ||
(vspd <= bounce_max + .05 && bounce_max < 0))
{
	bounce *= -1
}