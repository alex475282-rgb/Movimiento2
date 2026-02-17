function Salta(){
	
	var Saltas = "J"
	
	if keyboard_check_pressed(ord(Saltas)) and TocaSuelo == true and place_empty(x,y-1){
		vspeed = FuerzaSalto*-1
		TocaSuelo =false
		Saltos++
	}
	/*else if Accion="Salta"{
		vspeed=0
	}
	*/
	if !place_empty(x,y+vspeed){ // frena al chocar con techo
		vspeed=0
	}
	
	if vspeed < 0 {
		Accion = "Salta"
	}
}