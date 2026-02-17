function Movimiento(){
	var izquierda="A"
	var derecha="D"
	var correr="K"

	var horizontal = keyboard_check(ord(derecha)) - keyboard_check(ord(izquierda))
	
	// CORRIENDO
	if (keyboard_check(ord(correr))){
		Velocidad=64*8
		if(Accion!="Salta" and Accion!="Cae" and Accion!="Dash"){
			Accion="Corre"
		}
	}
	else{
		Velocidad=64*4
		if(Accion!="Salta" and Accion!="Cae" and Accion!="Dash"){
			Accion="Camina"
		}
	}
	
	// MOVIMIENTO
	if (horizontal!=0 and Accion!="Dash"){
		
		var dt = delta_time / 1000000;
		
		if place_free(x+(Velocidad*horizontal)*dt,y){
			x+=(Velocidad*horizontal)*dt
			
		}
		else if place_free(x+horizontal,y){
			x+=horizontal
		}

		
	}
	else{ //Sin mobimiento
		if(Accion!="Salta" and Accion!="Cae" and Accion!="Dash"){
			Accion="Quieto"
		}
	}
	
	if(horizontal<0 and Accion!="Dash"){
		Direccion="Izquierda"
	}
	else if(horizontal>0 and Accion!="Dash"){
		Direccion="Derecha"
	}
	
}

