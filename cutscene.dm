////Various cutscenes (in text-mode! Don't ya just love it?)

////If true, waiting for spacebar.
//If "stage", go to next stage when spacebar is pressed
//If "canskip", set to "skip" when spacebar is pressed
//Otherwise, is cutscene name to go to when spacebar is pressed
mob/player/var/WaitForSpacebar

//Cutscene
mob/player/proc/cutscene(cutscene as text)
	gamestate=S_CUTSCENE
	WaitForSpacebar=null
	switch(cutscene)
		if ("intro")
			world << "<p><p><p><p><p>My name is [name]... and boy, do I have a story to tell you. \
			<p>See, I used to be a petty thief. Burglary, pickpocketing - whatever it took to keep me fed \
			in the seamy underworld. But then the cops started moving in. Some of my contacts just... disappeared. \
			Run into hiding like rats into their holes. Everyone could tell the cops meant business. \
			Time to lay low for a while; at least until the next election. \
			<p>Trouble was, I was broke; dead broke. Guy like me can't get an honest job; the cops know me. So \
			I had to do a dishonest job. Something that would get me real money, real fast. So what did I do? \
			<p>That's right. I robbed a freakin' bank. I swear I'd been watching too much Hollywood. \
			<p>So anyway, I was sitting in this stuffy car, peering through dirty windows at  \
			the Illuminati Bank. Being the getaway driver is safer than doing the actual holdup; or so I figured. \
			<p>My partner, Joe, had been in there too long. The plan was nice and simple: take the BYONDscape share \
			credits and run. I don't know what the hell he thought he was doing, but whatever it was he took too \
			long about it; 'cause right about then, I heard a siren in the distance. The cops! We were busted. \
			<p>At that moment, I forgot about buying a retirement home; if I hadn't got moving, I would've been \
			given one for free, courtesy of the local high-security prison."
			pressakey("intro2")

		if ("intro2")
			for (var/client/C) C.show_map=1
			//Get cars
			var/mob/car/police/policecar=locate("intropolice")
			var/mob/car/car=locate("introcar")
			//Attach player to car
			car.parts+=src
			//Start both cars
			walk(policecar,NORTH,2)
			walk(car,NORTH,2)
			//Bring up police car
			sleep(20)
			walk(policecar,NORTH,1)
			//Speed up player's car
			sleep(5)
			walk(car,NORTH,1)
			//Move police car to the side
			sleep(5)
			walk(policecar,0)
			step(policecar,NORTHEAST)
			sleep(1)
			step(policecar,NORTHEAST)
			sleep(1)
			step(policecar,NORTHEAST)
			sleep(1)
			walk(policecar,0)
			//Speed police up
			for (var/X = 1 to 6)
				sleep(1)
				if (!policecar.canmove) break
				step(policecar,NORTH)
				step(policecar,NORTH)
			walk(policecar,NORTH,1)
			//Artificially speed both cars up
			spawn() while(car)
				if (!step(car,NORTH)) break
				if (!step(car,NORTH)) break
				if (!car.canmove) break
				sleep(1)
			spawn() while(policecar)
				if (!step(policecar,NORTH)) break
				if (!step(policecar,NORTH)) break
				if (prob(5)) if (!step(policecar,NORTH)) break
				if (!policecar.canmove) break
				sleep(1)
			//Output messages
			world << "<b>[name]:</b> Faster, you stupid hunk of junk! FASTER!"
			sleep(35)
			world << "<b>Police:</b> THIS IS THE POLICE! IN THE NAME OF THE LAW, PULL OVER!"
			sleep(20)
			world << "<b>[name]:</b> You gotta be kidding me."

			//No need to do anything more here; the parked car's Bump() will trigger the car crash

		if("introcrash")
			//"Kill" player and move them out of the car
			text="<font color=#FF0000>@"
			loc=locate(x+1,y+3,z)
			//Cover screen with red
			screencover("red")
			//Stop cars
			for (var/mob/car/thecar)
				if (thecar.z==z)
					walk(thecar,0)
					thecar.canmove=0
			//Display message
			world << "<center><b><i><font size=+=4>CRUNCH.</font></i></b>\n"
			sleep(5)
			//Make it all go grey
			spawn() for (var/atom/A in orange(20,saveloc))
				A.SetGreyscale()
			//Remove red
			sleep(2)
			screencover()
			//Set darkness
			var/area/Area=dd_area()
			if (Area) Area.luminosity=0
			//Fade
			FadeOut(30)
			sleep(5)
			//Remove darkness
			Area.luminosity=1
			//Reset player's colour
			text="<font color=black>@"
			//Delete cars used in this cutscene
			for (var/mob/car/thecar)
				if (thecar.z==z)
					del thecar
			//Next cutscene
			cutscene("introdeath")

		if ("introdeath")
			screencover("#000000")
			FadeOut(2,0,0,128)
			FadeOut(1)
			conv(PLAYER,"What... what happened?")
			conv(DEATH, "You're early, [name].")
			conv(PLAYER,"Early?")
			conv(DEATH, "But also, in a way, late. Ho, ho.")
			conv(PLAYER,"Who the hell are you?")
			conv(DEATH, "You don't recognise me?")
			conv(DEATH, "The scythe? The skull? The voice?")
			conv(PLAYER,"...is this April Fools?")
			conv(DEATH, "Are you stupid?")
			conv(DEATH, "Or did the crash just scramble your brains?")
			conv(PLAYER,"Crash... I remember! The police...")
			conv(PLAYER,"I can't believe I survived that!")
			conv(DEATH, "I was right, you *are* stupid.")
			conv(PLAYER,"You mean... you mean I'm dead?")
			conv(DEATH, "Bingo.")
			conv(DEATH, "Go straight to the afterlife, do not pass Go, do not collect $200.")
			conv(PLAYER,"Will you stop making those lame jokes?")
			conv(DEATH, "Just trying to lighten the mood.")
			conv(PLAYER,"Well, don't.")
			conv(DEATH, "Enough. I have work to do. What is your religion?")
			conv(PLAYER,"Religion? Hah!")
			conv(DEATH, "But surely you must believe in something.")
			conv(PLAYER,"I believe in getting money. Does that count?")
			conv(DEATH, "Stupid *and* money-grubbing. Typical.")
			conv(PLAYER,"Hey! I resent that.")
			conv(DEATH, "We will see what may be done. Prepare yourself.")
			conv(PLAYER,"Is this the bit where my life flashes before my eyes?")
			conv(DEATH, "No. That was the bit that just happened.")
			conv(DEATH, "This time, it won't be *your* life.")
			conv(DEATH, "*click*", 0, "yellow", 0)
			//Fade
			FadeOut(10)
			sleep(5)
			//Onwards!
			nextstage()

		if ("barryintro")
			world << "<p><p><p>My name is Barry. I have a wife. No kids. No job. Why bother working when the \
			idiots at the government give you easy money? So I watch the sport and drink beer all day. Hey, \
			why not? Not as if I have anything else to do. <p>The wife's always on at me about it, but what does \
			she know? She always nags me about being a burden on society. But if society wanted me to get a job, \
			it'd stop giving me money. <p>I guess it'd be good to have more money. But it's not like I'm qualified \
			for anything, so why not just watch TV?<p>"

		if ("haircut")
			conv(PLAYER, "I'm all yours, babe.")
			conv("hannah.cr","Shut up and sit down.")
			//Fade
			FadeOut(5)
			//Later...
			screencover("#000000")
			displaytext(" TEN MINUTES LATER...",1,10,colour="#FFFFFF")
			sleep(20)
			//Set stage
			setsub(8)
			//Change image
			img="barry_shaven.cr"
			//Ending dialogue
			conv("hannah.cr","That should do it.")
			conv(PLAYER,"Hey, I like it! Nice job, babe.")
			conv("hannah.cr","Will you quit calling me that?")
			conv(PLAYER,"Okay, okay, I get the hint.")
			conv("hannah.cr","Took you long enough.")
			//Clean up
			screencover()
			canmove=1
			gamestate=S_GAME

		if ("afterbarry")
			FadeOut(5)
			screencover("#000000")
			FadeOut(10,0,0,128)
			FadeOut(3)
			conv(DEATH, "He died, of course, in the end. Stabbed.")
			conv(PLAYER,"Why are you showing me this? Why should I care?")
			conv(DEATH, "Some lives are better than others.")
			conv(PLAYER,"What are you babbling about?")
			conv(DEATH, "That man wasted most of his life, yet redeemed himself in the end.")
			conv(DEATH, "Compare that to what *you* have done.")
			conv(DEATH, "You not only wasted your life, you spent it profiting from the labour of others.")
			conv(DEATH, "What do you have to say for yourself?")
			conv(PLAYER,"But I had no choice! I -")
			conv(DEATH, "No choice? NO *CHOICE*?! You had plenty of choice, [name]. More than most.")
			conv(PLAYER,"Bullshit.")
			conv(DEATH, "You accuse me of lying, foolish mortal? You dare to oppose me?")
			conv(PLAYER,"Yeah. Yeah, I do.")
			conv(DEATH, "Then I sentence you to eternal damnation.")
			conv(PLAYER,"But... hey! You can't do that just because I disagreed with you!")
			conv(DEATH, "Watch me.")
			conv(DEATH, "*click*", 0, "yellow", 0)
			//Fade
			FadeOut(10)
			sleep(5)
			//Next stage
			nextstage()

		if ("ending")
			conv(DEATH, "Very well. I will indulge you this once.")
			conv(DEATH, "But I will deal.")
			conv(PLAYER,"How can I trust you?")
			conv(DEATH, "You can't. Nevertheless, I will deal.")
			FadeOut(5)
			sleep(10)
			conv(PLAYER,"Four Kings.")
			conv(DEATH, "Four Aces. You lose. Prepare to--")
			conv(PLAYER,"You're wrong. I won.")
			conv(DEATH, "Nonsense. Aces are higher than Kings, fool.")
			conv(PLAYER,"An ace is a one. Kings are higher than ones. You lose.")
			conv(DEATH, "Don't be ridiculous. Begone!")
			FadeOut(2)
			FadeOut(5,255,153,153)
			FadeOut(5)
			conv(ULTIMATE,"You must admit, that was rather good.")
			conv(DEATH, "Oh-- Sire!")
			conv(DEATH,"I was just playing a game with this worthless soul, aha.")
			conv(DEATH, "No need to, uh, take note of anything he says, sire!")
			conv(ULTIMATE,"On the contrary. He issued a formal challenge, and you lost.")
			conv(DEATH, "But sire, I won! Do not listen to this mortal!")
			conv(PLAYER,"Admit it, you lost.")
			conv(DEATH, "Shut up.")
			conv(PLAYER,"What's this? Scared?")
			conv(DEATH, "I said SHUT UP!")
			conv(ULTIMATE,"You have lost, Death. Admit your defeat and depart gracefully.")
			conv(DEATH, "Never!")
			conv(ULTIMATE,"Then my hand is forced.")
			conv(DEATH, "No... NO! You can't do this to me!")
			conv(ULTIMATE,"Watch me.")
			conv(ULTIMATE,"*click*",format=0,colour="yellow",delay=0)
			FadeOut(5)
			conv(DEATH,"NOOOOOOOO!",delay=0)
			FadeOut(8,255,153,153)
			FadeOut(3,255,255,255)
			FadeOut(5)
			//DisplayImage("ryanpwr0.cr",prefade=1)
			//FadeOut(2,fadeto=1)
			conv("ryanpwr0.cr","Aaaaahhhh...",delay=0)
			DisplayImage("ryanpwr1.cr",prefade=1);FadeOut(40,fadeto=1)
			sleep(10)
			conv(null,"I feel... power...")
			conv(ULTIMATE,"Interesting. The power is... gathering.")
			conv("ryanpwr0.cr","Power... surging...",delay=0)
			DisplayImage("ryanpwr2.cr",prefade=1);FadeOut(40,fadeto=1)
			sleep(10)
			conv(ULTIMATE,"I have not observed this phenomenon before.")
			conv("ryanpwr2.cr","What... what's happening to me?")
			conv(ULTIMATE,"The power of Death is seeking an outlet.")
			conv(ULTIMATE,"Do not overly concern yourself.")
			conv("ryanpwr3.cr","I can see... I...")
			conv(ULTIMATE,"What do you see?")
			conv("ryanpwr3.cr","I see everything!")
			conv(ULTIMATE,"Omniscience is a curse. Do not speak of it.")
			conv("ryanpwr3.cr","But the heavens, the hells... I control them all!")
			conv(ULTIMATE,"May your judgement be better than your predecessor's.")
			conv(ULTIMATE,"The crimes of the past must not be repeated.")
			conv(ULTIMATE,"You now wield enormous power, do you understand?")
			conv("ryanpwr3.cr","Yes. Yes. I see, now, what he meant... foolish...")
			conv(ULTIMATE,"Use it wisely. Do no harm.")
			conv(ULTIMATE,"Do not repeat your predecessor's mistakes.")
			conv("ryanpwr3.cr","No. I won't.")
			conv(ULTIMATE,"Be careful that you don't, little Death. Be careful.")
			FadeOut(10,255,255,255)
			FadeOut(3,0,0,153)
			nextstage()

		else
			CRASH("Unrecognised cutscene '[cutscene]'")

mob/player/proc/pressakey(gotoname as text)
	////Wait for a keypress
	//gotoname can be a cutscene name, or "stage" to progress to the next stage
	src << "<center><span class=faded>Press skip (Insert, Numpad Insert, or Numpad 5) to continue</span></center>"
	WaitForSpacebar=gotoname

mob/player/var/tmp/atom/saveloc

mob/player/proc/screencover(colour as text)
	var/turf/screencover=locate("screencover")
	if (!colour)
		//Move back
		if (z==screencover.z) loc=saveloc
		invisibility=0
		layer=initial(layer)
		return
	//Set colour
	for (var/turf/T in range(20,locate("screencover")))
		T.text="<font bgcolor=[colour]> "
	//Move there
	if (z!=screencover.z) saveloc=loc
	invisibility=1
	layer=0
	loc=locate("screencover")

mob/player/proc/conv(image as text, txt as text, delay=30 as num, colour="", format=1)
	////Customise text appearance based on character
	txt=uppertext(txt)
	if (txt && format) switch(image)
		if(DEATH) txt=uppertext(txt)
		if(ULTIMATE) txt=uppertext(txt)
		else txt="\"[txt]\""

	////Player gets image set based on the current character
	if (image==PLAYER) image=src.img

	////Default colours based on character
	if (!colour) switch(image)
		if (DEATH) colour="#6666FF"
		if (ULTIMATE) colour="#FFFF00"
		else colour="white"

	////Display the image
	if (image)
		DisplayImage(image)

	if (txt)
		////////Display dialogue
		////Wrap text
		if (length(txt)>(client.view*2+1))
			//Split into words
			txt=dd_text2list(txt," ")
			//Loop through words
			for (var/X=1 to length(txt)-1)
				var/loopagain=1
				while (loopagain)
					loopagain=0
					if (length(txt)>X && txt[X+1] && txt[X] && (length(txt[X])+length(txt[X+1]))<(client.view*2+1))
						txt[X]="[txt[X]] [txt[X+1]]"
						txt[X+1]=""
						txt-=""
						loopagain=1
		else
			//Make it a list of one item
			txt=list(txt)

		////Display text
		//Get row just under image
		if (!client) return
		var/highrow=y-client.view-1
		var/RowIsBlank=0
		do
			highrow++
			RowIsBlank=1
			//Loop through columns to make sure they're all blank
			for (var/column=x-client.view to x+client.view)
				var/turf/T=locate(column,highrow,z)
				if (!T || T.text!="<font bgcolor=#000000> ")
					RowIsBlank=0
					break
		while (RowIsBlank)

		//Get row on screen to display at
		var/row=round(highrow/2+round(length(txt)/2,1))

		//Display each line, centred
		for (var/line in txt)
			line=dd_centertext(line,client.view*2+1)
			displaytext(line,1,row, colour=colour)
			row--

	////Wait
	if (delay)
		WaitForSpacebar="canskip"
		while (WaitForSpacebar!="skip")
			sleep(1)
		WaitForSpacebar=null

mob/player/proc/displaytext(txt as text, Xpos=1, Ypos=1, Zpos=src.z, colour="#FFFFFF")
	for (var/column=1 to length(txt))
		var/turf/T=locate(Xpos,Ypos,Zpos)
		if (!T) CRASH("Could not locate turf at [Xpos],[Ypos],[Zpos]")
		T.text="<font bgcolor=#000000 color=[colour]>[copytext(txt,column,column+1)]"
		Xpos++