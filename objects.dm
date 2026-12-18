obj/item
	New()
		.=..()

		if (!canuse)
			verbs-=/obj/item/verb/use
			//if (flashes==2) flashes=0

		if (!canget) verbs-=/obj/item/verb/get

		statictext=text
		//if (flashes) SetFlashingText()

	verb/get()
		set src in view(1)
		if (!Move(usr))
			world << "You can't pick up [src]."
			return 0
		else
			return 1

	verb/use()
		set src in view(1)
		CRASH("Default [type]/use() called")

	verb/use_with(obj/item/I in usr)
		set src in usr
		if (src==I)
			if (canuse) use()
			else
				world << "You can't use [src] with itself."
		if (!src.UseWith(I,usr))
			if (I.type in cannotusemsgs)
				world << "<b>[usr.name]</b>: [cannotusemsgs[I.type]]"
			else
				world << "<b>[usr.name]</b>: I don't know how to use [src] with [I]."

	proc/UseWith(obj/O, mob/player/P)
		return 0

	var/canget=0   //If true, can pick up this item
	var/cannotusemsgs[0] //Associative list of messages to display when failing to use this item with another item
	var/canuse=0   //If false, remove the use verb upon creation
	//var/flashes=0  //If true, automatically make this item flash to indicate that it can be manipulated
	var/statictext //Used to save the version of the text that doesn't flash

	/*proc/SetFlashingText()
		////Make the object flash on and off white
		//Find each color tag
		var/list/temptext=dd_text2list(text," color=")
		for (var/X=1 to length(temptext))
			//Only if there's a colour here
			if (copytext(temptext[X],1,2)!="#") continue
			//Find the next space or end-of-HTML-tag, whichever comes first
			var/replacepos=findtext(temptext[X]," ")
			if (!replacepos || findtext(temptext[X],">")<replacepos) replacepos=findtext(temptext[X],">")
			if (!replacepos) continue
			//Replace it with white
			temptext[X]="#FFFFFF"+copytext(temptext[X],replacepos)
		//Set the text
		text+=dd_list2text(temptext," color=")*/

	cash10
		name="\proper $10 in coins"
		text="<font color=#CCCC00>o"
		canget=1
		cannotusemsgs=list(/obj/item/crowbar="I don't want to damage the coins.",
			/obj/world/pay_parking_machine="I'm not just putting the money straight back in!")

	crowbar
		text="<font color=#999999>-"
		canget=1

		cannotusemsgs=list(/obj/item/cash10="I don't want to damage the coins.")

		UseWith(obj/O, mob/player/P)
			world << "You use [src] on [O]."
			.=1
			switch(O.type)
				if (/obj/world/pay_parking_machine)
					if (locate(/obj/item/cash10) in P)
						world << "<b>[P.name]</b>: There's no money left in here."
					else
						world << "*creak* ... *chink*"
						sleep(5)
						world << "<b>[P.name]</b>: Score, I got ten bucks out of this thing!"
						var/obj/item/cash10/I=new
						I.Move(P)
						P.setsub(7)
				if (/obj/world/concrete)
					if (P.substage>=3)
						world << "<b>[P.name]</b>: There's nothing else under here."
					else
						world << "<b>[P.name]</b>: I can just about manage to lever up this broken chunk of \
						concrete..."
						sleep(5)
						world << "*clunk*"
						world << "<b>[P.name]</b>: Hey, there's a pack of cards here. Slightly damp, but usable."
						var/obj/item/cards/I=new
						I.Move(P)
						P.setsub(3)
				else
					return ..()

	ladder
		text="<font color=#999999>A"
		density=1
		canget=1

	cards
		cannotusemsgs=list(/obj/world/concrete="There's no point putting them back there.",
			/obj/item/crowbar="This is the only pack of cards I'm likely to find. I'm not going to wreck them.")
		text="<font color=#993333>c"

obj/world
	var/canuse=0
	var/canusewith=0

	verb/use()
		set src in oview(1)
		CRASH("Default [type]/use() called")

	verb/use_with(obj/item/I in usr)
		set src in oview(1)
		if (!canusewith) CRASH("use_with called for [type]; canusewith=\"[canusewith]\"")
		if (!I.UseWith(src,usr))
			if (type in I.cannotusemsgs)
				world << "<b>[usr.name]</b>: [I.cannotusemsgs[type]]"
			else
				world << "<b>[usr.name]</b>: I don't know how to use [I] with [src]."

	New()
		.=..()
		if (!canusewith) verbs-=/obj/world/verb/use_with
		if (!canuse) verbs-=/obj/world/verb/use

	TV_remote
		canuse=1
		text="<font color=#333333>-"

		use()
			for (var/obj/world/TV/TV in view())
				TV.onoff(!TV.on)

	pay_parking_machine
		canusewith=1
		density=1
		name="pay-parking machine"
		text="<font bgcolor=#333344 color=#FF0000>:"

	trolley
		canuse=0 //Must be manually specified in the map editor that it can be used, as usage is chapter-specific
		density=1
		text="<font color=#999999>u"
		var/mob/npc/worker/Worker

		Bump(atom/A)
			.=..()
			//Player always moves out of the way of the trolley
			if (istype(A,/mob/player)) step(A,pick(WEST,EAST))
			//If we've crashed into the loading bay door, stop moving but continue to trigger the worker's AI
			if (istype(A,/turf/garage_door))
				walk(src,0)
				if (!Worker) spawn(10) if (!Worker) step(src,dir)

		Move()
			.=..()
			////Trigger the worker's attention
			if (loc!=initial(loc) && !Worker)
				Worker=locate() in view(15,src)
				if (locate(/obj/item/crowbar) in Worker)
					//Not while taking the crowbar back
					Worker=null
					return
				range(20,Worker)+spectators << "<b>[Worker]:</b> "+pick(300;"Stop that trolley!", "My trolley!",
					"Stop the trolley!", 50;"The trolley!")
				spawn()
					walk(Worker,0)
					while (get_dist(Worker,get_step(src,NORTH)))
						//Move to just north of the trolley
						step_to(Worker,get_step(src,NORTH))
						sleep(3)
					//Pull the trolley back
					viewers(Worker) << "<b>[Worker]:</b> "+pick("This trolley needs, hmm, new brakes.",
						"The brakes must have, hmm, slipped.","These brakes are slightly, hmm, dodgy.")
					walk(src,0)
					walk_to(src,Worker,1,0)
					walk_towards(Worker,initial(Worker.loc),5)
					//Stop when we've got there
					while(get_dist(Worker,initial(Worker.loc))) sleep(5)
					walk(Worker,0)
					while(get_dist(src,Worker)>1) sleep(5)
					walk(src,0)
					viewers(Worker) << "<b>[Worker]:</b> "+pick("Back to work.",
						"Nothing appears to be, hmm, broken.","This is a dangerous trolley, hmm, to be sure.",
						"The merchandise appears to be, hmm, mostly intact.")
					Worker=null

		use()
			var/mob/npc/worker/W=locate() in range(1,src)
			if (W)
				//Worker is nearby
				world << "<b>[W]:</b> Leave that, hmm, trolley alone."
			else
				//Turn off the brakes
				world << "You release [src]'s brakes."
				walk(src,SOUTH,2)

	TV
		density=1
		text="<font bgcolor=#000033>           <font bgcolor=#CCCCFF> "
		var/lazyTV=0 //If true, this is at the beginning of Barry's chapter
		var/on=1
		proc/onoff(state)
			on=state
			if (lazyTV)
				//Barry's special TV
				if (on)
					on=0
					world << "<b>[usr.name]:</b> I'm done with the TV."
					return
				else
					if (usr)
						usr.canmove=1
						usr.cantmovemsg=""

			if (on)
				text=initial(text)
				world << "You turn the TV on."
			else
				text="<font bgcolor=#000011> "
				world << "You turn the TV off."

	concrete
		text="<font bgcolor=#333333> "
		name="loose chunk of concrete"
		canuse=1
		canusewith=1

		use()
			world << "<b>[usr.name]</b>: It may be loose, but it's still concrete. \
			I can't lift it with my bare hands."