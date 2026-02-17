function DobleSalto(){
	
	var Saltas = "J"
	
	if keyboard_check_pressed(ord(Saltas)) and Collote_Time=false and Saltos <=1 and place_empty(x,y-1){
		vspeed = FuerzaSalto*-1
		TocaSuelo =false
		Saltos=2
	}
	
	if !place_empty(x,y+vspeed){ // frena al chocar con techo
		vspeed=0
	}
	
	if vspeed < 0 {
		Accion = "Salta"
	}
	
	
}