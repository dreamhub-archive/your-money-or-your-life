mob/npc
	text=""
	var/colour="" //HTML code of their conversation colour (and map colour, if no other is given)
	var/convref   //Datum that contains starting conversation info
	var/convdata[]//List of conversation datums
	var/img=""    //Name of file that contains the portrait
	var/letter="" //They're represented by this letter on the map
	var/thinksplayeris="" //Only used if the NPC can think the player is one of several things

	New()
		.=..()
		if (!letter) letter=copytext(name,1,2)
		if (colour && !text)
			text="<font color=[colour]>[letter]"

	verb/talk()
		set src in view(2)
		if (!usr.canmove) return
		if (!convref)
			world << "[src] doesn't respond."
			return
		usr.canmove=0
		convexec(convref,src,usr)
		usr.canmove=1

conv
	var/fadeout=0    //If true, fade out after this node for this many ticks
	var/repeats=-1   //If negative, repeat infinitely. If >0, allow it again that many times. If 0, can't choose it.
	var/list/text    //Text of this datum; may be a text string, or a list for multiple responses.
	var/responses[0] //List of datum types containing possible responses
	var/changestart  //If true, set the NPC's starting datum to this
	var/format=1     //If false, don't apply formatting (quotes etc.) to the NPC in this conversation node

	proc/afteroverride(mob/npc/NPC, mob/player/player)
	proc/beforeoverride(mob/npc/NPC, mob/player/player)
	proc/CanRespond(mob/npc/NPC, mob/player/player, list/resp) return 1
		//Hooks for individual responses to override for special behaviour

	proc/execute(mob/npc/NPC, mob/player/player)
		////Carry out the conversation between NPC and player
		//Stop NPC from moving
		NPC.canmove=0
		//Allow overriding
		beforeoverride(NPC,player)
		//Get rid of invalid responses
		var/tempresponses=responses.Copy()
		for (var/X in tempresponses)
			var/conv/C=locate(tempresponses[X]) in NPC.convdata
			var/typepath=tempresponses[X]
			if (!C && typepath && ispath(typepath))
				C=new typepath
				NPC.convdata+=C
			if (C)
				if (!C.CanRespond(NPC,player,tempresponses) || C.repeats==0) tempresponses-=X
		//Set next starting datum
		if (changestart) NPC.convref=changestart
		//NPC talks
		if (text && istext(text)) text=list(text)
		var/textcount=0
		for (var/T in text)
			textcount++
			//Do any necessary text replacement
			T=dd_replacetext(T,"{thinksplayeris}",NPC.thinksplayeris)
			//Calculate delay
			var/d=0
			if (length(text)>1 && length(text)<textcount) d=30
			if (length(tempresponses)==1) d=30
			//Say it
			player.conv(NPC.img, T, delay=d, colour=NPC.colour, format=format)
		//Automatically go to next node?
		if (tempresponses["auto"] && tempresponses["auto"]!="quit")
			convexec(responses["auto"],NPC,player)
			return
		//Get response from player
		var/response=input(player,"","Talking to [NPC]") as anything in tempresponses
		//Overriding afterwards
		afteroverride(NPC,player)
		//Player talks
		if (response!="auto") player.conv(PLAYER, response)
		//Set response to blank if quitting
		if (tempresponses[response]=="quit") response=""
		//Fade out on quit
		if (fadeout && !response)
			player.FadeOut(fadeout)
		//Quit if necessary
		if (!response)
			player.screencover()
			NPC.canmove=1
			return
		//Fade out
		if (fadeout)
			player.FadeOut(fadeout)
		//Execute chosen node
		convexec(tempresponses[response],NPC,player)

	nextstage //Conversation type path used to jump to the next stage of the game

proc/convexec(typepath,mob/npc/NPC,mob/player/player)
	//Next stage node
	if (typepath==/conv/nextstage)
		player.nextstage()
		return
	//Make sure it's not a null typepath
	if (!typepath) CRASH("No typepath given to convexec()")
	//Normal node
	var/conv/C=locate(typepath) in NPC.convdata
	if (!C)
		C=new typepath
		if (!NPC.convdata) NPC.convdata=list()
		NPC.convdata+=C
	if (C.repeats>0) C.repeats--
	C.execute(NPC,player)