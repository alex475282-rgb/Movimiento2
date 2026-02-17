
switch (Estado){
	case "Quieto":
	
	var ESI = instance_position(x, y-1, Jugador);
	var ESD = instance_position(x+sprite_width, y-1, Jugador);
	
	if (ESI != noone or ESD != noone) {
	    Estado="Inestable"
	}
	break
	
	case "Inestable":
	
	Tiempo += delta_time / 1000000
	
	if(Tiempo > 0.5){
		gravity=1
		Tiempo=0
		Estado="Caida"
	}
	break
		
	case "Caida":
	
	Tiempo += delta_time / 1000000
	
	if (Tiempo >=5){
		gravity=0
		vspeed=0
		x=x_inicial
		y=y_inicial
		Estado="Quieto"
		Tiempo=0
	}
	break
}



