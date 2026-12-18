//Various bits of trickery with colours and the text var
//These won't work with colour names (like red), only colour hex values (like #FF0000).

atom/var
	//Variables that hold the colour this atom is being faded to
	fadeR
	fadeG
	fadeB

mob/player/proc/FadeOut(delay=10, r=0 as num, g=0 as num, b=0 as num, fadeto=0)
	////Fade to the specified colour
	//If fadeto is true, don't use the colour values; use the turfs' preset colours
	var/portion=1/delay
	var/red[0][0]
	var/green[0][0]
	var/blue[0][0]
	var/oldred[0][0]
	var/oldgreen[0][0]
	var/oldblue[0][0]
	for (var/tick=1 to delay+1)
		for (var/atom/A in range(20,src))
			//Set colours to fade to
			if (!fadeto)
				A.fadeR=r
				A.fadeG=g
				A.fadeB=b
			//Separate it into parts to get each colour value
			var/textparts=dd_text2list(A.text,"color=#")

			if (!(A in red))
				red[A]=list()
				oldred[A]=list()
			if (!(A in green))
				green[A]=list()
				oldgreen[A]=list()
			if (!(A in blue))
				blue[A]=list()
				oldblue[A]=list()

			for (var/X = 2 to length(textparts))
				var/Y="[X]"
				//Get RGB values
				if (!red[A][Y]) //Red
					red[A][Y]=hextodec(copytext(textparts[X],1,3))
					oldred[A][Y]=red[A][Y]
				if (!green[A][Y]) //Green
					green[A][Y]=hextodec(copytext(textparts[X],3,5))
					oldgreen[A][Y]=green[A][Y]
				if (!blue[A][Y]) //Blue
					blue[A][Y]=hextodec(copytext(textparts[X],5,7))
					oldblue[A][Y]=blue[A][Y]
				//Fade the colours
				red[A][Y]+=round((A.fadeR-oldred[A][Y])*portion)
				green[A][Y]+=round((A.fadeG-oldgreen[A][Y])*portion)
				blue[A][Y]+=round((A.fadeB-oldblue[A][Y])*portion)
				//Get replacement hex
				var/hex=copytext(rgb(red[A][Y],green[A][Y],blue[A][Y]),2)
				//Insert replacement hex back into string
				textparts[X]=hex+copytext(textparts[X],7)
			//Stick it back together again
			A.text=dd_list2text(textparts,"color=#")
		//Pause
		sleep(1)


/*atom
	proc/FadeColours(ticks as num, r=0 as num, g=0 as num, b=0 as num)
		////Fade to the specified colour (default black) over the specified number of ticks
		var/portion=1/ticks
		var/red[0]
		var/green[0]
		var/blue[0]
		var/oldred[0]
		var/oldgreen[0]
		var/oldblue[0]
		for (var/tick=1 to ticks+1)
			//Separate it into parts to get each colour value
			var/textparts=dd_text2list(text,"color=#")

			for (var/X = 2 to length(textparts))
				var/Y="[X]"
				//Get RGB values
				if (!red[Y]) //Red
					red[Y]=hextodec(copytext(textparts[X],1,3))
					oldred[Y]=red[Y]
				if (!green[Y]) //Green
					green[Y]=hextodec(copytext(textparts[X],3,5))
					oldgreen[Y]=green[Y]
				if (!blue[Y]) //Blue
					blue[Y]=hextodec(copytext(textparts[X],5,7))
					oldblue[Y]=blue[Y]
				//Fade the colours
				red[Y]+=round((r-oldred[Y])*portion)
				green[Y]+=round((g-oldgreen[Y])*portion)
				blue[Y]+=round((b-oldblue[Y])*portion)
				//Get replacement hex
				var/hex=copytext(rgb(red[Y],green[Y],blue[Y]),2)
				//Insert replacement hex back into string
				textparts[X]=hex+copytext(textparts[X],7)
			//Stick it back together again
			text=dd_list2text(textparts,"color=#")
			//Pause
			sleep(1)*/

atom
	proc/SetGreyscale()
		////Set all the colours in our text string to grey
		//Separate it into parts to get each colour value
		var/textparts=dd_text2list(text,"color=#")
		for (var/X = 2 to length(textparts))
			//Get RGB values
			var/red=hextodec(copytext(textparts[X],1,3))
			var/green=hextodec(copytext(textparts[X],3,5))
			var/blue=hextodec(copytext(textparts[X],5,7))
			//Find the average
			var/average=round((red+green+blue)/3)
			//Get replacement hex
			var/hex=copytext(rgb(average,average,average),2)
			//Insert replacement hex back into string
			textparts[X]=hex+copytext(textparts[X],7)
		//Stick it back together again
		text=dd_list2text(textparts,"color=#")

proc/hextodec(hex as text)
	////Convert a hexadecimal number to a decimal number
	var/dec=0
	for (var/X = 1 to length(hex))
		var/hexdigit=uppertext(copytext(hex,X,X+1))
		dec*=16
		//Get value of hex digit
		var/hexval=text2num(hexdigit)
		if (!hexval)
			switch(hexdigit)
				if ("A") hexval=10
				if ("B") hexval=11
				if ("C") hexval=12
				if ("D") hexval=13
				if ("E") hexval=14
				if ("F") hexval=15
		//Add hex digit
		dec+=hexval

	//Return the decimal number
	return dec