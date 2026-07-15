//Variaveis
depth = -1

ds_list_add(global.mobs,id)

//Hitbox
hx1 = -(sprite_width / 2)

hy1 = -(sprite_height / 2)

hx2 = sprite_width / 2

hy2 = sprite_height / 2

hspd = 0
vspd = 0
xspd = 0
yspd = 0
xspd_max = random_range(1.5, 1.65)
yspd_max = random_range(1.5, 1.65)
reseted_spd = false
hp_max = 200
hp = hp_max
touched_atk = false
damage = 100
flash = false
flash_time = 0.2
attack_meeting = noone
attacking = false
follow_player = false

enum estates 
{
	eidle = 0,
	emove = 1,
	eatk = 2
}

state = estates.eidle

//Métodos
follow = function()
{
    if(instance_exists(obj_player))
    {   
        var _p = obj_player
        var _x = _p.x
        var _y = _p.y
        
        var _distance_sign;
        
        //Pegando a direção
        if(x != _x) _distance_sign = x > _x ? -1 : 1
            
        else if(round(x) == round(_x) or floor(x) == floor(_x) or ceil(x) == ceil(_x)) _distance_sign = 0
        
        if(_distance_sign == 0) reseted_spd = false
        
        //Seguir
        if(_distance_sign == 1 or _distance_sign == -1)
        {
            //Reseta a velocidade
            if(reseted_spd == false){xspd = 0; reseted_spd = true;}
            
            //Movimentar de acordo com a direção
            xspd+=global.delta_time*(1.8 * _distance_sign)
            
            //Consição pra limitar velocidade
            var _condition = (_distance_sign == 1 and xspd >= xspd_max) or (_distance_sign == -1 and xspd <= -xspd_max)
            
            //Limita a velocidade
            if(_condition) {xspd = xspd_max * _distance_sign}
        }
        
        //Parar de seguir
        else
        {
            xspd = 0
        }
        
        show_debug_message(_distance_sign)
    }
}

///@method state machine
state_machine = function()
{
	switch(state)
	{
		case estates.eidle:
			
			//Parado
			if(touched_atk and instance_exists(obj_player)) state = estates.emove
			
		break;
		
		case estates.emove:
			
			//Movendo
            follow_player = true
			
		break;
		
		case states.atk:
			
			if(attacking==false) state = states.move
	}
}

///@method hp_control
hp_control = function()
{
	if(flash)
	{
		flash_time-=global.delta_time
		
		if(flash_time <= 0) flash = false
	}
	
	//Limita o HP
	hp = clamp(hp,0,hp_max)
	
	//Verifica se acabou vida
	if(hp <= 0) instance_destroy() //morre
}