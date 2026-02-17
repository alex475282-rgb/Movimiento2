function Gravedad(){
	if place_free(x,y+1){ // activa la gravedad cuanod no hay nada justo debajo
		gravity=1
		TocaSuelo=false
		
		if vspeed > 0{
			Accion="Cae"
		}
	
	}
	else{ //verifica que se este sobre un objeto
		gravity=0
		vspeed=0
		TocaSuelo=true
		Saltos=0
		Dashes=0
		if Accion="Cae"{
			Accion="Quieto"
		}
	}
	
	if !place_free(x,y+vspeed+1){ // SIN ESTO EL PERSONAJE SE UNDE Y QUEDA ATASCADO EN EL SUELO
		gravity=0
		vspeed=0
	}
	
	if vspeed > 20 {vspeed=20}// limite velocidad vertical
	
}