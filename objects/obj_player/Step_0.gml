movement()
attack()
state_machine()
hp_control()

image_speed = 1 * global.motion	

hspd = clamp_hspd(x,y,hspd,obj_colision)
vspd = clamp_vspd(x,y,vspd,obj_colision)

x+=hspd
y+=vspd