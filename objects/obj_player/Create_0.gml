//Me adicionando na lista de hitboxes
ds_list_add(global.mobs,id)

#region Variáveis
	
	//Profundidade
	depth = 0
	
	//Virando alvo da camera
	global.camera_target = id
	
	//Hitbox
	hx1 = -(sprite_width/2) + 8
	hy1 = -(sprite_height / 2) + 3
	hx2 = (sprite_width / 2) - 8
	hy2 = (sprite_height / 2)
		
	//Movimento
	hspd = 0
	vspd = 0
	spd_min = 2
	spd = spd_min
	spd_max = 3.2
	running = false
	can_run = true
	can_move = true
	can_run_input = true
	
	_direction = direction_list.down
	
	//Ataque
	attack_input = false //variavel para input buffer
	attacking = false
	can_attack = true
	attack_inst = undefined
	
	//Status
	stamina_max = 100
	stamina = stamina_max
	stamina_boost = stamina_max / 4
	stamina_down = 70
	stamina_feedback = false
	hp_max = 1000
	hp = hp_max
	hp_boost = random_range(48,53.1)
	
	//Timers
	timer_stamina_max = 0.5
	timer_stamina = timer_stamina_max
	timer_hp_max = 4 //tres segundos e meio
	timer_hp = timer_hp_max
	
	//State machine
	enum states
	{
		idle = 0,
		move = 1,
		atk = 2
	}
	
	state = states.idle
	
#endregion

#region Métodos
//Movimentação

///@method movement
movement = function()
{
	//Pegando controle
	var _gp = gamepad_connect()
	
	var _axis_acc = 0.50
	
	//Andar
	if(_gp)
	{
		var _right_input = max(keyboard_check(vk_right),keyboard_check(ord("D")),keyboard_check(vk_numpad6),gamepad_axis_value(global.gamepad,gp_axislh) > _axis_acc,gamepad_button_check(global.gamepad,gp_padr))
		var _left_input = max(keyboard_check(vk_left),keyboard_check(ord("A")),keyboard_check(vk_numpad4),gamepad_axis_value(global.gamepad,gp_axislh) < -_axis_acc,gamepad_button_check(global.gamepad,gp_padl))
		var _up_input = max(keyboard_check(vk_up),keyboard_check(ord("W")),keyboard_check(vk_numpad8),gamepad_axis_value(global.gamepad,gp_axislv) < -_axis_acc,gamepad_button_check(global.gamepad,gp_padu))
		var _down_input = max(keyboard_check(vk_down),keyboard_check(ord("S")),keyboard_check(vk_numpad2),gamepad_axis_value(global.gamepad,gp_axislv) > _axis_acc,gamepad_button_check(global.gamepad,gp_padd))	
	}
	
	else
	{
		var _right_input = max(keyboard_check(vk_right),keyboard_check(ord("D")),keyboard_check(vk_numpad6))
		var _left_input = max(keyboard_check(vk_left),keyboard_check(ord("A")),keyboard_check(vk_numpad4))
		var _up_input = max(keyboard_check(vk_up),keyboard_check(ord("W")),keyboard_check(vk_numpad8))
		var _down_input = max(keyboard_check(vk_down),keyboard_check(ord("S")),keyboard_check(vk_numpad2))
	}
		
	//Definindo direção
	if(state != states.atk && !attacking && global.game_state != dialogue)
	{
		if(_right_input)
		{
			_direction = direction_list.right	
		}
	
		else if(_left_input)
		{
			_direction = direction_list.left	
		}
	
		else if(_up_input)
		{
			_direction = direction_list.up
		}
	
		else if(_down_input)
		{
			_direction = direction_list.down	
		}
	}
	
	//Cria um eixo pros inputs
	var _h = (_right_input - _left_input)
	var _v = (_down_input - _up_input)
	
	//Pega a diferença entre os eixos
	var _len = point_distance(0,0,_h,_v)
	
	//Se houve diferença, divide os eixos ¯\_(ツ)_/¯
	if(_len > 0)
	{
		_h /= _len
		_v /= _len
	}
	
	//Correr (input)	
	if(gamepad_connect()) var _run = max(keyboard_check(ord("Z")),keyboard_check(vk_shift),keyboard_check(vk_space),gamepad_button_check(global.gamepad,gp_shoulderlb))
	
	else var _run = max(keyboard_check(ord("Z")),keyboard_check(vk_shift),keyboard_check(vk_space))
	
	if((_run == true && hspd != 0 || _run == true && vspd != 0) && can_run_input)
	{
		running = true
	}
	
	else
	{
		running = false
	} 
	
	can_run = stamina > 0 ? true : false
	
	//Correndo com stamina
	if(running)
	{
		if(can_run)
		{
			spd = spd_max
			stamina-=(stamina_down*global.delta_time)*global.motion
		}
		
		else
		{
			spd = spd_min	
		}
	}
	
	else
	{
		spd = spd_min	
	}
	
	if(stamina < stamina_max)
	{
		if(running == false)
		{
			timer_stamina-=global.delta_time * global.motion
			
			if(timer_stamina <= 0)
			{		
				stamina+=(stamina_boost*global.delta_time) * global.motion
				timer_stamina = 0
			}
		}
		
		else
		{
			timer_stamina = timer_stamina_max
		}
	}
		
	else
	{
		timer_stamina = timer_stamina_max
	}
	
	if(stamina <= 0)
	{
		if(_run)
		can_run_input = false
		
		if(!stamina_feedback){gamepad_vibration(0.7,0.7,0.3);stamina_feedback=true}
	}
	
	else
	{
		stamina_feedback = false
		if(!_run) can_run_input	= true
	}
	
	stamina = clamp(stamina,0,stamina_max)
	
	//Aplica na movimentação
	if(can_move && global.game_state != dialogue)
	{
		hspd = (_h * spd) * global.motion
		vspd = (_v * spd) * global.motion
	}
	
	else
	{
		if(attacking || global.game_state == dialogue)
		{
			//Para de mover se ja tiver movendo
			hspd = 0
			vspd = 0
		}
	}
}

//Ataque

///@method attack
attack = function()
{	
	//Pegando input
	if(gamepad_connect()) var _key = max(keyboard_check_pressed(ord("X")),keyboard_check_pressed(ord("J")),keyboard_check_pressed(vk_numpad5),gamepad_button_check_pressed(global.gamepad,gp_shoulderrb))
	
	else var _key = max(keyboard_check_pressed(ord("X")),keyboard_check_pressed(ord("J")),keyboard_check_pressed(vk_numpad5))
	
	if(attack_inst != undefined)
	{
		//Fazendo input buffer
		var _image_index = attack_inst.image_index; var _image_number = attack_inst.image_number - 1;
		
		if(_image_index >= _image_number - _image_number / 4 && _key) attack_input = true
	}
	
	if(_key && !attacking && global.game_state != dialogue)
	{
		//Reseta a varivel de input buffer
		attack_input = true	
	}
	
	if(attack_input) 
	{
		//Reseta o input buffer
		if(!attacking) attack_input = false
		
		//Começa a atacar
		attacking = true		
	}
		
	if(attacking)
	{
		//Parar de movimentar
		hspd = 0; vspd = 0
		
		if(can_attack)
		{
			//Atacar
			if(global.sword == swd_null)
			{
					//Ataque sem espada
					
				//Pegando a borda do negocio
				var _border_x = 0
								
				if(_direction == direction_list.right || _direction == direction_list.left) _border_x = _direction == direction_list.right ? sprite_width : sprite_width
				
				var _border_y = 0
				
				if(_direction == direction_list.down || _direction == direction_list.up) _border_y = _direction == direction_list.up ? -sprite_height : sprite_height;
				
				var _x = x+_border_x
				var _y = y+_border_y				
				var _atk = instance_create_depth(_x,_y,depth-2,obj_attack1)
				
				attack_inst = _atk.id
				
				attack_inst.image_xscale = image_xscale		
				attack_inst.image_angle = (_direction == direction_list.right || _direction == direction_list.left) ? 0 : _direction
				
				//Travando o ataque
				can_attack = false
			}
		}
		
		/*Verificando se eu criei o ataque e acabou 
		a animação*/
		if(attack_inst != undefined && attack_inst.end_animation)
		{		
			//Parar de atacar
			attacking = false
			instance_destroy(attack_inst)
			attack_inst = undefined
			can_attack = true
		}
	}
}

//Função extra para trocar pro "attack state"
verify_state_change_atk = function()
{
	if(attacking == true)
	{
		//Troca pra ataque
		state = states.atk
	}
}

//State machine

///@method state_machine
state_machine = function()
{
	//Possíveis casos para trocar de estado
	var _case1 = (hspd != 0 && vspd == 0) || (hspd == 0 && vspd != 0) || (hspd != 0 && vspd != 0)
	var _case2 = (hspd == 0 && vspd == 0) || (hspd == 0 && vspd == 0) || (hspd == 0 && vspd == 0)
	
	switch(state)
	{
		//Estado parado
		case states.idle:
			
			switch(_direction)
			{
				case direction_list.up:
					sprite_index = spr_noob_back_idle
					image_xscale = 1
				break;
				
				case direction_list.down:
					sprite_index = spr_noob_front_idle
					image_xscale = 1
				break;
				
				case direction_list.right:
					sprite_index = spr_noob_side_idle
					image_xscale = 1
				break;
				
				case direction_list.left:
					sprite_index = spr_noob_side_idle
					image_xscale = -1
				break;
			}
			
			can_move = true
			
			if(_case1)
			{
				//Troca pra move
				state = states.move
			}
			
			//Troca pra ataque
			verify_state_change_atk()
			
		break;
			
		//Estado movendo
		case states.move:
			
			switch(_direction)
			{
				case direction_list.up:
					sprite_index = spr_noob_back_moving
					image_xscale = 1
				break;
				
				case direction_list.down:
					sprite_index = spr_noob_front_moving
					image_xscale = 1
				break;
				
				case direction_list.right:
					sprite_index = spr_noob_side_moving
					image_xscale = 1
				break;
				
				case direction_list.left:
					sprite_index = spr_noob_side_moving
					image_xscale = -1
				break;
			}
			
			can_move = true
			
			if(_case2)
			{
				//troca
				state = states.idle
			}
			
			//Troca pra ataque
			verify_state_change_atk()
			
		break;
		
		//Estado atacando
		case states.atk:
					
			if(attacking == false)
			{
				//Volta pro state padrao
				state = states.idle
			}
			
		break;
	}
}

//Controlar vida

///@method hp_control
hp_control = function()
{
	//Debug
	if(keyboard_check_pressed(vk_add))
	{
		hp+=100	
	}
	
	else if(keyboard_check_pressed(vk_subtract))
	{
		hp-=100	
		
		timer_hp = timer_hp_max
	}
	
	//Recuperar vida
	if(hp < hp_max)
	{
		timer_hp-=global.delta_time
		
		if(timer_hp <= 0)
		{
			//recupera
			hp+=hp_boost * global.motion
			hp_boost = random_range(48,53.1)
			timer_hp = timer_hp_max
		}
	}
	 
	//Clamp na vida
	hp = clamp(hp,0,hp_max)
	
	//Morrendo
	if(hp <= 0)
	{
		instance_destroy()	
	}
}

#endregion