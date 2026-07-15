//Dar dano
var _inst = instance_place(x,y,obj_enemy_parent)

if(_inst && _inst.attack_meeting != id)
{
	//Da dano
	_inst.hp-=damage
		
	_inst.touched_atk = true
	
	//Feedback visual
	_inst.flash = true
	slow_motion(0.4,0.1,true)
	
	//Feedback fisico
	gamepad_vibration(0.3,0.3,0.3)
}

//Se sair acabar a animação
if(image_index >= image_number - 1)
{
	//Termina animação
	end_animation = true
}