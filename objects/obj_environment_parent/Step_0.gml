if(instance_exists(obj_player) && point_distance(x,y,obj_player.x,obj_player.y) < 128)
	{
		//Pegando posição do jogador e do enemy
		var _y = obj_player.y
		var _sprh = obj_player.sprite_height
	
		if(_y + _sprh/2 > y)
		{
			//Passou, vai pra frente
			depth=1
		}
		
		else
		{
			//Voltou, vai pra tras
			depth=-1
		}
	}