function ColloteTime(){



	if (Accion = "Cae"){
		ColloteT += delta_time / 1000000

	}
	else{
		if(!place_empty(x,y+1)){
			ColloteT = 0
			Collote_Time = true
		}
	}
	
	if(Saltos >= 1 or ColloteT >= 0.1){//si se salto se anula
		Collote_Time = false

	}

	if(Collote_Time = true){ //tiempo collote
		TocaSuelo = true

	}
	
}