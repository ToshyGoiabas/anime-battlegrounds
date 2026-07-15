//Trocando a seed do jogo
randomise()

//FPS e tempo
#macro frames 60

//Definindo o FPS
game_set_speed(frames,gamespeed_fps)

//Tempo do jogo
global.delta_time = delta_time/1000000

//Tempo global para efeitos de SLOW MOTION
global.motion = 1 //1 por padrão
global.slow_motion_seconds = 0
global.slow_motion_insta = false

///@method slow_motion(speed,seconds,instananeous)
function slow_motion(spd,sec,is_insta = false)
{
	global.motion = spd
	global.slow_motion_seconds = sec
	global.slow_motion_insta = is_insta
}

//Controle
global.gamepad = undefined

function gamepad_connect()
{
	//Procurando algum dispositivo conectado
	var _gamepad_slots = gamepad_get_device_count()
	
	for(var i = 0; i < _gamepad_slots; i++)
	{
		//Achou
		if(gamepad_is_connected(i)){global.gamepad = i; return true;}		
	}
	
	return false
}

global.gamepad_vib1 = 0
global.gamepad_vib2 = 0
global.gamepad_vib_time = 0
global.gamepad_is_vib = false

//NOTE: Colocar numero bruto no secondes
function gamepad_vibration(left_vib,right_vib,seconds)
{
	if(gamepad_connect())
	{
		//Convertendo pra escala de 1
		if(left_vib > 1) left_vib/=left_vib
	
		if(right_vib > 1) right_vib/=right_vib
	
		//Começa a vibrar
		global.gamepad_vib1 = left_vib
		global.gamepad_vib2 = right_vib
		global.gamepad_vib_time = seconds
		global.gamepad_is_vib = true
	}
}

//Funciton para vibração do gamepad
function gamepad_control_vibration()
{
	//Vibrar
	if(gamepad_connect()) gamepad_set_vibration(global.gamepad,global.gamepad_vib1,global.gamepad_vib2)
	
	if(global.gamepad_is_vib)
	{
		//Começa a perder time
		global.gamepad_vib_time-=global.delta_time
		
		show_debug_message(global.gamepad_vib_time)
		
		if(global.gamepad_vib_time<=0) global.gamepad_is_vib = false
	}
	
	else
	{
		//Reseta
		global.gamepad_vib1 = 0
		global.gamepad_vib2 = 0
	}
}

//GUI
global.gui_width = display_get_gui_width()
global.gui_height = display_get_gui_height()

//Idioma e textos
#macro ptbr 0
#macro en 1

global.language = ptbr //br por padrao     

function load_text(language)
{
	var _file_select = ""
	
	switch(global.language)
	{
		//Pegando o idioma
		case ptbr: _file_select = "dialogs_pt.json"; break;
		case en: _file_select = "dialogs_en.json"; break;
	}
	
	var _file = file_text_open_read(_file_select)
	
	var _content = ""
	
	//Pegando o conteudo
	while(true)
	{
		//Terminou de ler
		if(file_text_eof(_file)) break
		
		//Pega tudo
		else _content+=file_text_readln(_file)
	}
	
	//Fazendo struct
	_content = json_parse(_content)
	
	return _content
}

//(Depois vai ter mais estados de jogo)
#macro gameplay 1
#macro dialogue 2

global.game_state = gameplay

//Sistema de dialogo
global.cur_dialog = undefined
global.letter_alpha = 1
global.dialog_ind = 0
global.name = undefined
global.dialog_alpha = 0
global.dialog_name = undefined
global.npc_nick_alpha = 1
global.player_nick_alpha = 1
global.expression = undefined
global.sprite_npc = undefined
global.sprite_npc_defined = false

function draw_dialog()
{
	if(global.game_state == dialogue)
	{		
		//Define umas coisas
		var _x = global.gui_width / 2
		var _y = global.gui_height - 90
				
		var _scale = 4
		
		var _cx = global.gui_width
		var _cy = (global.gui_height-sprite_get_height(spr_text_box_placehoalder))
			
		var _alpha = global.dialog_alpha
		
		//Desenha o fundo preto
		draw_set_color(make_color_rgb(0,0,20))
		draw_set_alpha(0.3)
		draw_rectangle(0,0,global.gui_width,global.gui_height,false)
		draw_set_color(c_white)
		draw_set_alpha(1)
		
		draw_set_alpha(_alpha)
		draw_set_font(fnt_GUI_font3)
		draw_set_halign(fa_middle)
		draw_set_valign(fa_center)
		
		//Desenhar os personagens :(
		
		//Player	
		var _subimage = global.dialog_name == "player" ? 0 : 1
		
		draw_sprite_ext(spr_noob_confused,_subimage,0,_cy,4,4,0,c_white,_alpha)		
		
		switch(global.expression)
		{
			case "happy1": var _sprite_npc = spr_batai_dialogue_happy1; break;
			case "happy2": var _sprite_npc = spr_batai_dialogue_happy2; break;
			case "suspicious": var _sprite_npc = spr_batai_dialogue_neutral; break;				
		}
		
		//NPC
		if(global.name == "Batai")
		{
			var _subimage = global.dialog_name != "player" ? 0 : 1
			
			//Por padrão feliz
			if(global.sprite_npc_defined == true){global.sprite_npc = spr_batai_dialogue_happy1;global.sprite_npc_defined = true;}		
			
			if(global.dialog_name != "player")
			global.sprite_npc = _sprite_npc
			
			//Desenha o NPC
			draw_sprite_ext(global.sprite_npc,_subimage,_cx,_cy,_scale,_scale,0,c_white,_alpha)
		}
		
		//Desenhar o nick dos personagens
		
		if(global.dialog_alpha >= 1)
		{
			draw_set_alpha(1)
			draw_set_alpha(global.npc_nick_alpha)	
		}
		
		//Nome do NPC
		draw_text((_cx-(sprite_get_width(global.sprite_npc))*_scale),(_cy-sprite_get_height(global.sprite_npc)),global.name)
		
		if(global.dialog_alpha >= 1)
		{
			draw_set_alpha(1)
			draw_set_alpha(global.player_nick_alpha)	
		}
		
		//Nome do Player
		//draw_text(0+(sprite_get_width(spr_noob_confused_placehoalder)*_scale)/2,(_cy-sprite_get_height(global.sprite_npc)*_scale)-40,"Noob")
		
		//Reseta
		draw_set_font(-1)
		draw_set_halign(-1)
		draw_set_valign(-1)
		draw_set_alpha(1)
		
		//Desenhar caixa de texto
		draw_sprite(spr_text_box_placehoalder,0,global.gui_width/2,global.gui_height)
		
		//Configura		
		draw_set_halign(fa_middle)
		draw_set_valign(fa_center)
		draw_set_font(fnt_GUI_font2)
		draw_set_alpha(global.letter_alpha)
		
		var _text = global.cur_dialog
				
		//Desenhar texto
		draw_text(_x, _y,_text)

		//Reseta os trem
		draw_set_font(-1)
		draw_set_halign(-1)
		draw_set_valign(-1)
		draw_set_alpha(1)
	}
}

//Camera
global.camera_target = noone
global.camera_width = camera_get_view_width(view_camera[0])
global.camera_height = camera_get_view_height(view_camera[0])

function camera_follow_target()
{
	//Impedindo de haver um alvo inexistente
	if(!instance_exists(global.camera_target))
	{
		global.camera_target = noone	
	}
	
	//Se for um alvo existente
	if(global.camera_target != noone)
	{
		//Pegando coordenadas de seguir
		var _x = global.camera_target.x
		var _y = global.camera_target.y
		var _xborder = global.camera_width/2
		var _yborder = global.camera_height/2
		var _camx = _x-_xborder
		var _camy = _y-_yborder
		
		//Clamp
		_camx = clamp(_camx,0,room_width-global.camera_width)
		_camy = clamp(_camy,0,room_height-global.camera_height)
		
		//Seguir o alvo
		camera_set_view_pos(view_camera[0],_camx,_camy)
	}
}

//Colisão horizontal
function clamp_hspd(_x,_y,spd,obj)
{
	var _col = place_meeting(_x+spd,_y,obj)
	
	if(_col)
	{				
		var _sign = sign(spd)
		
		//Desconta os pixel errado
		while(!place_meeting(_x+_sign,_y,obj))
		{
			_x+=_sign	
		}
		
		//Para
		spd = 0
	}
	
	return spd
}

//Colisão horizontal
function clamp_vspd(_x,_y,spd,obj)
{
	var _col = place_meeting(_x,_y+spd,obj)
	
	if(_col)
	{				
		var _sign = sign(spd)
		
		//Desconta os pixel errado
		while(!place_meeting(_x,_y+_sign,obj))
		{
			_y+=_sign	
		}
		
		//Para
		spd = 0
	}
	
	return spd
}

//Método pra controlar profundidade dos mobs
function mob_control_depth()
{
	if(instance_exists(obj_player) && point_distance(x,y,obj_player.x,obj_player.y) < 32)
	{
		//Pegando posição do jogador e do enemy
		var _y = obj_player.y
		var _sprh = obj_player.sprite_height
	
		if(_y + _sprh/2 > y + sprite_height/2)
		{
			//Passou, vai pra tras
			depth=1
		}
		
		else
		{
			//Voltou, vai pra frente
			depth=-1
		}
	}
}

//Enum para controlar a direção de movimento dos mobs
enum direction_list
{
	right = 0,
	left = 180,
	down = 270,
	up = 90
}

//(Depois vai ter mais espadas)
#macro swd_null -1
#macro swd1 0
#macro swd2 1

//Player começa SEM ESPADA
global.sword = swd_null

global.status_alpha = 1

//Função pra mostrar status
function draw_status()
{	
	//Desenhar a stamina
	var _x1 = 20
	var _y1 = 40
	
	var _x2 = 250
	var _y2 = 60
	
	if(instance_exists(obj_player))
	{
		//Pega variaveis do player
		var _stamina_max = obj_player.stamina_max
		var _stamina = obj_player.stamina
		var _hp_max = obj_player.hp_max
		var _hp = obj_player.hp
		
		var _value1 = (_stamina / _stamina_max) * 100
		var _value2 = (_hp / _hp_max) * 100
	}
	
	else
	{
		var _value1 = 0
		var _value2 = 0
		var _stamina_max = 0
		var _stamina = 0
		var _hp_max = 0
		var _hp = 0
	}
	
	var _bcolor = c_black
	var _min_color = c_white
	var _max_color = c_white
	
	var _direction = 0
	var _show_back = true
	var _show_border = false
	
	//Colocando opacidade
	draw_set_alpha(global.status_alpha)
	
	//Desenhar stamina
	draw_healthbar(_x1, _y1, _x2, _y2, _value1, _bcolor, _min_color, _max_color, _direction, _show_back, _show_border)
	
	_y1+=30
	_y2+=30
	_max_color = make_colour_rgb(200, 50, 50)
	_min_color = make_colour_rgb(200, 50, 50)
	
	//Desenhar vida
	draw_healthbar(_x1, _y1, _x2, _y2, _value2, _bcolor, _min_color, _max_color, _direction, _show_back, _show_border)
	
	var _text = "HP: " + string(_hp) + " / " + string(_hp_max)
	var _border_y = 10
	
	//Desenhar texto da vida
	draw_set_font(fnt_GUI_font1)
	draw_text(_x1,_y2+_border_y,_text)
	draw_set_font(-1)
	draw_set_alpha(1)
}

//Função pra gamefeel
function wave(_from, _to, _duration, _offsset = 0) 
{
	// Returns a value that will wave back and forth between [from-to] over [duration] seconds
	// Examples
	//      image_angle = Wave(-45,45,1,0)  -> rock back and forth 90 degrees in a second
	//      x = Wave(-10,10,0.25,0)         -> move left and right quickly
 
	// Or here is a fun one! Make an object be all squishy!! ^u^
	//      image_xscale = Wave(0.5, 2.0, 1.0, 0.0)
	//      image_yscale = Wave(2.0, 0.5, 1.0, 0.0)
	
    
	var _value = (_to - _from) * 0.5;
	return _from + _value + sin((((obj_game_manager.time_current * 0.001) + _duration * _offsset) / _duration) * (pi*2)) * _value;
}

global.mobs = ds_list_create()

//Função pra checar colisão de hitbox
function hitbox_meeting(_x,_y,x1,y1,x2,y2,obj,my_id)
{	
	/*Criando uma lista para salvar instancias 
	semelhantes (objetamente falando)*/
	var _inst_list = []
	
	//Fazendo um loop pra pegar todas as intancias
	for(var i = 0; i < ds_list_size(global.mobs); i++)
	{
		var _index = global.mobs[|i]
		
		/* Salvando o ID na lista se não for o
		proprio objeto e se for o tipo de obejeto
		correspondente */		
		if(_index != my_id && _index.object_index == obj) array_push(_inst_list,_index)
	}
	
	//Fazendo outro loop pra pegar tudo do "_inst_list"
	for(var j = 0; j < array_length(_inst_list); j++)
	{
		var _inst = _inst_list[j]	
		
		//X e Y da instancia
		var _ix = _inst.x
		var _iy = _inst.y
		
		/* Hitboxes da instancia.
		OBS: Só se a intancia possuir essas variaveis */
		var _condition = variable_instance_exists(_inst,"hx1") && variable_instance_exists(_inst,"hx2") && variable_instance_exists(_inst,"hy1") && variable_instance_exists(_inst,"hy2")
		
		if(_condition)
		{		
			//Salva as hitboxes
			var _ix1 = _inst.hx1
			var _iy1 = _inst.hy1
			var _ix2 = _inst.hx2
			var _iy2 = _inst.hy2
			
			//Pegando os casos de colisão:
			
			//Colisão horizontal de acordo com a hitbox esquerda
			var _horizontal_col1 = (_x + x1 >= _ix + _ix1 && _x + x1 <= _ix + _ix2)
			//Colisão horizontal de acordo com a hitbox direita
			var _horizontal_col2 = (_x + x2 >= _ix + _ix1 && _x + x2 <= _ix + _ix2)
			//Colisão vertical de acordo com a hitbox de cima
			var _vertical_col1 = (_y + y1 >= _iy + _iy1 && _y + y1 <= _iy + _iy2)
			//Colisão vetical de acordo com a hitbox de baixo
			var _vertical_col2 = (_y + y2 >= _iy + _iy1 && _y + y2 <= _iy + _iy2)
			
			//Verificando se houve colisão
			if((_horizontal_col1 || _horizontal_col2) && (_vertical_col1 || _vertical_col2))
			{
				return true
			}
		}
	}
	
	//Retorna false por padrão ¯\_(ツ)_/¯
	return false
}

//Função pra desenhar as hitbox
function draw_hitbox(_x,_y,x1,y1,x2,y2,colour = c_red)
{ 
	draw_set_alpha(0.4)
	draw_set_colour(colour)
	draw_rectangle(_x + x1, _y + y1, _x + x2, _y + y2, false)
	draw_set_alpha(1)
	draw_set_colour(c_white)	
}