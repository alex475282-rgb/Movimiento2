function Dash(){
	
	var dash = "L"
	var arriba = "W"
	
	FuersaDash=64*24
	
	var dt = delta_time / 1000000;
	
	var horizontal = 0
	
	if Direccion="Derecha"{
		horizontal = 1
	}
	else if Direccion="Izquierda"{
		horizontal = -1
	}
	
	
	if keyboard_check(ord(arriba)) and keyboard_check(ord(dash)) and Dashes<=0 and Accion!="Dash" and horizontal!=0{
		
		Accion="Dash"
		
		show_debug_message("1")
		vspeed = -20
		TocaSuelo = false
		Dashes=2

	}
	else if keyboard_check_pressed(ord(dash)) and Dashes<=0 and Accion!="Dash" and horizontal!=0{
	
		Accion="Dash"
		show_debug_message("2")
		Dashes=1
		
	}
	
	
	if Accion = "Dash" and Dashes<2{
		show_debug_message("2")
		if place_free(x+(FuersaDash*horizontal)*dt,y){
			x+=(FuersaDash*horizontal)*dt
			
		}
		else if place_free(x+horizontal,y){
			x+=horizontal
		}
		
		
		Duracion+=1*dt
		
		gravity=0
		vspeed=0
		
		if(Duracion>=0.1){
			Duracion=0
			Accion="Quieto"
		}
	}
	
}