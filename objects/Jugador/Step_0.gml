Gravedad()
Movimiento()
ColloteTime()
Salta()
DobleSalto()
Dash()

var c = "P"
if keyboard_check_pressed(ord(c)){
	if cuarto=1{
		room_goto(Room2)
		cuarto=2
	}
	else if cuarto=2{
		room_goto(Room1)
		cuarto=1
	}
	
}