mob/verb/kbd(thekey as text)
	//Used for macros; has to be defined under /mob to avoid use of the evil : operator
	set hidden=1

mob/player
	name="Ryan"
	/mob/see_in_dark=7
	text="<font color=black>@"
	var/gamestate=null //See _defines.dm for values
	var/stage=0
	var/substage=0 //Used mainly for hints
	var/img="ryan.cr" //Image used during conversation

	Entered(atom/movable/A)
		world << "You get [A]."
		.=..()

	Exited(atom/movable/A)
		world << "You no longer have [A]."
		.=..()

	kbd(thekey as text)
		/*if (client && thekey==" ")
			//Reset command line when using spacebar (workaround for BYOND bug, see id:232505 on forums)
			client.command_text=""
			spawn(2) client.command_text=".alt "*/

		//Insert key does what the spacebar used to do
		//(Use of the spacebar was scrapped, because it's buggy.)
		if (thekey=="insert") thekey=" "

		switch(gamestate)
			if(S_MENU) //Main menu
				switch(thekey)
					if("1") //Start new game
						stage=0
						nextstage()
						client.command_text=""
					if ("2") //Load previous game
						load()
					if ("3") //Help
						help()
					if ("4") //Quit
						world << "<font color=black><center>See you in the next life!</center></font>"
						del world
			else
				//Spacebar can skip stuff
				if (thekey==" " && WaitForSpacebar!=null)
					if (WaitForSpacebar=="stage")
						nextstage()
					else if (WaitForSpacebar=="canskip")
						WaitForSpacebar="skip"
					else if (WaitForSpacebar!="skip")
						cutscene(WaitForSpacebar)

	proc/nextstage()
		////Go to the next stage of the game
		stage++
		var/turf/stagestart=locate("stage[stage]")
		if (stagestart)
			if (!Move(stagestart)) loc=stagestart

		////Make NPCs walk around
		for (var/mob/npc/shopper/NPC)
			if (NPC.wander && NPC.z==src.z) spawn() NPC.Wander()

		////Make player visible and able to move
		canmove=1
		invisibility=0
		gamestate=S_GAME
		layer=initial(layer)
		screencover()

		//Reset sub-stage
		substage=1

		////Cutscenes and special effects for each stage
		switch(stage)
			if (1) //Introductory cutscene
				cutscene("intro")
			if (2) //Barry, part 1
				name="Barry"
				img="barry.cr"
				cutscene("barryintro")
				gamestate=S_GAME
				canmove=0 //Can't move at the beginning of this stage
				cantmovemsg="<b>[name]:</b> Don't expect me to move while I'm watching TV. Geez."
				save()
			if (3) //Barry, part 2
				//Create Edna
				new/mob/npc/shopper/edna2(locate("stage3edna"))
				save()
			if (4) //Cutscene after Barry
				//Set back to Ryan
				name="Ryan"
				img="ryan.cr"
				cutscene("afterbarry")
			if (5) //Hell
				name="Ryan"
				img="ryan.cr"
				save()
				spawn()
					for (var/mob/npc/damned/D)
						walk_rand(D,10)
						sleep(1)
			if (6) //Ending cutscene
				cutscene("ending")
			else
				screencover("black")
				world << "<p><p><p><center><b><font size=+1>+++ The End +++</font></b></center><p><p>"
				for (var/client/C) C.show_map=0
				return

	proc/setsub(num)
		if (num>substage) substage=num