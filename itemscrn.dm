mob/player
	var/invscroll=1
	var/viewinginventory=0

	proc/displayinventory()
		screencover("#000000")
		viewinginventory=1
		if (invscroll>length(contents)) invscroll=length(contents)
		if (invscroll<1) invscroll=1
		var/row=y+client.view-1
		for (var/X=invscroll to min(length(contents),invscroll+17))
			row--
			var/atom/movable/A=contents[X]
			//Display "picture"
			var/turf/T=locate(3,row,z)
			T.text=A.text
			//Display name
			displaytext(uppertext(A.name),7,row)
		//Display heading and instructions
		displaytext("  YOU ARE CARRYING:  ",1,client.view*2+1)
		displaytext("  INSERT KEY EXITS   ",1,2)
		displaytext("  ARROW KEYS SCROLL  ",1,1)

	verb/inventory()
		//Are we already viewing it?
		if (viewinginventory)
			//Close it
			WaitForSpacebar="skip"
			return

		//Make sure we're allowed to use it now
		if (gamestate!=S_GAME || loc==locate("screencover"))
			world << "You cannot view your inventory now."
			return

		displayinventory()

		//Exit screen when spacebar pressed
		WaitForSpacebar="canskip"
		while (WaitForSpacebar!="skip") sleep()
		screencover()
		viewinginventory=0

client
	Move(Loc,Dir)
		var/mob/player/P=mob
		if (istype(P) && P.viewinginventory)
			switch(Dir)
				if(NORTH,WEST,NORTHWEST,NORTHEAST)
					//Scroll up
					P.invscroll--
					P.displayinventory()
					return 0
				if(SOUTH,EAST,SOUTHEAST,SOUTHWEST)
					//Scroll down
					P.invscroll++
					P.displayinventory()
					return 0
		.=..()