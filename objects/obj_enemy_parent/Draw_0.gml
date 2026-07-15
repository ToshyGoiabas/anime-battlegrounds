//Fazendo efeito de feedback ao dano
if(flash) gpu_set_fog(true,c_white,1,1)
draw_self()
gpu_set_fog(false,c_white,1,1)


//draw_hitbox(x,y,hx1,hy1,hx2,hy2,c_red)