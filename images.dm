////Images in text-mode! Oh, the resolution! =D

mob/player
	var/imagex=0
	var/imagey=0
	proc/DisplayImage(filename as text, prefade=0)

		//Load the data from the image file
		var/text[]=dd_file2list("img/"+filename)

		//Clear existing image
		imagex=0
		imagey=0

		//Move them to somewhere safe to display the image
		if (!prefade) screencover("#000000")

		//Get width
		var/width=text2num(text[1])

		//Get each pixel and display it
		for (var/pixel=1 to length(text))
			//Strip unwanted characters
			text[pixel]=dd_replacetext(text[pixel],ascii2text(10),"")
			text[pixel]=dd_replacetext(text[pixel],ascii2text(13),"")
			//Get amount of pixels that are this colour
			var/count=text2num(text[pixel])
			if (!count) count=0
			//Get the colour
			var/colourloc=findtext(text[pixel],"#")
			if (!colourloc)
				continue
			var/colour=copytext(text[pixel],colourloc,colourloc+7)
			//Get the text
			var/pixeltext=copytext(text[pixel],colourloc+7)
			if (prefade)
				//Set the fade colour rather than displaying the image straight away
				for (var/X=0 to count) SetPrefade(colour,width)
			else
				//Display the pixels
				for (var/X=0 to count) DisplayPixel(colour,width,pixeltext)

	proc/DisplayPixel(colour as text, width as text, txt as text)
		if (!client) return
		//Display the pixel
		if (!txt) txt=" "
		var/turf/T=locate(src.x-client.view+src.imagex, src.y+client.view-src.imagey, src.z)
		T.text="<font bgcolor=[colour]>[txt]"
		//Go to next pixel
		imagex++
		if (imagex>=width)
			imagex=0
			imagey++

	proc/SetPrefade(colour as text, width as text)
		if (!client) return
		//Set the prefade colour
		var/turf/T=locate(src.x-client.view+src.imagex, src.y+client.view-src.imagey, src.z)
		T.fadeR=hextodec(copytext(colour,2,4))
		T.fadeG=hextodec(copytext(colour,4,6))
		T.fadeB=hextodec(copytext(colour,6,8))
		//world << "[T.fadeR],[T.fadeG],[T.fadeB]" //DEBUG
		//Go to next pixel
		imagex++
		if (imagex>=width)
			imagex=0
			imagey++