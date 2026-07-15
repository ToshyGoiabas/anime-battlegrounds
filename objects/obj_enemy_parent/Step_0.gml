if(instance_exists(obj_attack_parent))
attack_meeting = instance_place(x,y,obj_attack_parent)

mob_control_depth()
state_machine()

image_speed = 1 * global.motion	

hp_control()

if(follow_player)
{
    follow()
    
    if(state != estates.emove) follow_player = false
}

if(attacking==true)
{
	//Parando
	hspd = 0
	vspd = 0
	
	//Dar dano	
}

else
{
    //Minha movimentação
    hspd=xspd
    vspd=yspd
}

hspd = clamp_hspd(x,y,hspd,obj_colision)
vspd = clamp_vspd(x,y,vspd,obj_colision)