//NPCs that Barry encounters
mob/npc
	wife
		colour="#CCCCFF"
		letter="W"
		convref=/conv/wife

		New()
			.=..()
			spawn() wander()

		proc/wander()
			while(1)
				sleep(5)
				if (prob(50))
					step_rand(src)
				else
					var/turf/fittings/oven/O=locate() in range(20,src)
					var/turf/fittings/fridge/F=locate() in range(20,src)
					if (O && prob(50)) step_to(src,O)
					else if (F) step_to(src,F)
					else step_rand(src)

		/conv/wife
			responses=list("I don't talk to the wife if I can avoid it."="quit")

	cat
		colour="#FF9900"
		letter="c"
		img="cat.cr"
		convref=/conv/cat/start

		proc/wander()
			while(1)
				sleep(3)
				if (prob(25)) dir=turn(dir,rand(-2,2)*45)
				if (!step(src,dir)) do dir=pick(NORTH,SOUTH,0)+pick(EAST,WEST,0); while (!dir)
				var/mob/npc/Edna/E=locate() in range(10,src)
				if (E && get_dist(E,src)>5) dir=get_dir(src,E)

		/conv/cat
			start
				text="Meow?"
				responses=list("Meow."=/conv/cat/cont,"Bye, pussy cat."="quit")
			cont
				repeats=1
				text="MEEEEOOOWWWW?"
				responses=list("MEOW!"=/conv/cat/start,"Bye, pussy cat."="quit")

	Edna
		colour="#FF01D8"
		letter="E"
		img="edna.cr"
		convref=/conv/edna/start

	/conv/edna
		start
			text="Barry. How... nice... to see you out and about. Any news?"
			responses=list("Er... well, the wife is... same as usual."=/conv/edna/wife,
				"What are you doing?"=/conv/edna/doing,"See ya."="quit")
		wife
			repeats=1
			text="Glad to hear it, love."
			responses=list("auto"=/conv/edna/cat)
		cat
			text="Oh, do come down pussykins!"
			responses=list("What are you doing?"=/conv/edna/doing,"See ya."="quit")
		doing
			text="I'm trying to get poor pussykins to come down from this tree."
			responses=list("Got a ladder?"=/conv/edna/ladder,"See ya."="quit")
		ladder
			text="Now there's a thought. Be a dear and fetch it from the garage, will you?"
			changestart=/conv/edna/ladderquest
			responses=list("I'll do that."="quit")
		ladderquest
			text="Do you have that ladder yet, dear?"
			responses=list("Yup, it's right here."=/conv/edna/gotladder, "No, not yet."=/conv/edna/needladder)
		gotladder
			text="Don't worry pussykins, Barry will get you down!"
			responses=list("auto"="quit")
			beforeoverride(mob/npc/NPC, mob/player/player)
				if (locate(/obj/item/ladder) in player)
					//Set conversation text to what it should be
					text=initial(text)
					fadeout=5
					//Move the ladder
					var/obj/item/ladder/L=locate() in player
					L.Move(get_step(NPC,SOUTHWEST))
					L.loc=get_step(NPC,SOUTHWEST)
					//Remove ladder's get verb
					L.verbs-=/obj/item/verb/get
					//Get the cat out of the tree and make it wander around
					var/mob/npc/cat/C=locate() in range(NPC)
					C.loc=get_step(NPC,EAST)
					spawn(20) C.wander()
					//Change next conversation datum
					changestart=/conv/edna/thanks
				else
					text="I'm afraid I don't see you carrying it, love! It's just in the garage."
					fadeout=0
		needladder
			text="Do hurry up, poor pussykins is getting quite frantic!"
			responses=list("I'm on it."="quit")
		thanks
			text="Barry! How can I ever repay you for helping pussykins out of that nasty tree?"
			responses=list("Well, I guess I could do with a job."=/conv/edna/job,
				"I'll let you know when I think of something."="quit")
		job
			changestart=/conv/edna/job2
			text="Well, I don't know if I can help, dear. What kind of job?"
			responses=list("A highly paid computer technician!"=/conv/edna/compjob,
				"The editor of BYONDscape, what else?"=/conv/edna/bscape,
				"Unskilled labour is all I'm fit for."=/conv/edna/labour,
				"What do you suggest?"=/conv/edna/jobsuggest)
		job2
			text="So what job do you really want, love?"
			responses=list("A highly paid computer technician!"=/conv/edna/compjob,
				"The editor of BYONDscape, what else?"=/conv/edna/bscape,
				"Unskilled labour is all I'm fit for."=/conv/edna/labour,
				"What do you suggest?"=/conv/edna/jobsuggest,
				"Never mind."="quit")
		compjob
			repeats=1
			text="Hmm. Have you ever used a computer before?"
			responses=list("Er... no, not as such."=/conv/edna/compjob2)
		compjob2
			text="Well then."
			responses=list("auto"=/conv/edna/job2)
		bscape
			repeats=1
			text="BYONDscape? What on earth is that?"
			responses=list("Originally an electronic publication at www.byondscape.com..."=/conv/edna/bscape2)
		bscape2
			responses=list("BYONDscape grew far and fast."=/conv/edna/bscape3)
		bscape3
			responses=list("Guy Tellefsen, its editor, bought out many rivals using..."=/conv/edna/bscape4)
		bscape4
			responses=list("the millions earnt through his lucrative subscription system."=/conv/edna/bscape5)
		bscape5
			responses=list("Today, BYONDscape has united millions in the search..."=/conv/edna/bscape6)
		bscape6
			responses=list("for beauty, truth, and comprehensive health insurance."=/conv/edna/bscape7)
		bscape7
			text="Sounds absolutely ghastly, dear."
			responses=list("It is."=/conv/edna/job2)
		labour
			repeats=1
			text="You're not going to get anywhere with that attitude, dear!"
			responses=list("auto"=/conv/edna/job2)
		jobsuggest
			CanRespond(mob/npc/NPC, mob/player/player, list/resp)
				if (length(resp)>2) return 0
				else return 1
			text=list("I'm not entirely sure myself, dear.","Perhaps you'd like to go into town...",
				"And see what jobs are available?")
			responses=list("Good idea."=/conv/nextstage)
			fadeout=15

	hairdresser
		colour="#9999FF"
		letter="H"
		img="hannah.cr"
		convref=/conv/hairdresser/start

	/conv/hairdresser
		start
			text="Welcome to The Hair Do. You look like you need a haircut!"
			responses=list("You're right. Book me in."=/conv/hairdresser/cutme,
				"Hey, babe. What's your name?"=/conv/hairdresser/name,
				"Do you have any jobs going?"=/conv/hairdresser/job,
				"Whatever. Bye."="quit")
		cutme
			text="Hair Do will do! That'll be $10, thanks."
			responses=list("Um... credit?"=/conv/hairdresser/payafter,
				"Can I pay afterwards?"=/conv/hairdresser/payafter,
				"I don't have any money."=/conv/hairdresser/nomoney)
			beforeoverride(mob/npc/NPC, mob/player/player)
				if (locate(/obj/item/cash10) in player)
					responses=list("Here ya go."=/conv/hairdresser/beenpaid)
				else
					player.setsub(3)
		name
			repeats=1
			text="My name is Hannah, and I'm way out of your league. 'Babe.'"
			responses=list("Ouch."="quit")
			afteroverride(mob/npc/NPC, mob/player/player)
				NPC.name="Hannah"
				.=..()
		job
			repeats=1
			text="A job? Here? For *you*? Tell me you're joking."
			responses=list("Um... yeah. Joking, right."="quit")
		payafter
			repeats=1
			text="You're kidding, right?"
			responses=list("You're really good at cutting remarks."=/conv/hairdresser/payafter2)
		payafter2
			text="Flattery will get you nowhere."
			responses=list("It wasn't flattery."="quit")
		nomoney
			text="Then come back when you do."
			responses=list("auto"="quit")
		beenpaid
			text="Did you *have* to pay in change?"
			responses=list("Yep."=/conv/hairdresser/beenpaid2)
			beforeoverride(mob/npc/NPC, mob/player/player)
				for (var/obj/item/cash10/O in player)
					O.Move(NPC)
					del O
					break
		beenpaid2
			text="Uh-huh. Now let's see about that hair of yours..."
			responses=list("auto"="quit")
			afteroverride(mob/npc/NPC, mob/player/player)
				player.cutscene("haircut")
				NPC.convref=/conv/hairdresser/done
		done
			text="You've had your haircut already. Bye."
			responses=list("That's friendly."="quit")
			afteroverride()
				responses=list("auto"="quit")

	worker
		colour="#FFCC00"
		letter="W"
		img="worker.cr"
		convref=/conv/worker/start

		New(turf/NewLoc)
			.=..()
			if (NewLoc && istype(NewLoc) && !NewLoc.tag) NewLoc.tag="npc\ref[src]"

	/conv/worker
		start
			text=list("What are you doing? This is, hmm, a customer-free zone.")
			responses=list("I'm, uh, a new employee."=/conv/worker/employee,
				"Workplace safety inspection."=/conv/worker/safety,
				"Is this the door for deliveries?"=/conv/worker/delivery)
		employee
			text=list("Hmm. Fine. Just don't, hmm, touch anything.","We get a lot of, hmm, tools stolen.")
			responses=list("auto"="quit")
			afteroverride(mob/npc/NPC, mob/player/player)
				.=..()
				NPC.thinksplayeris="Employee"
				NPC.convref=/conv/worker/goaway
				player.setsub(4)
		safety
			text=list("Right you are, sir. Don't, hmm, mind me.")
			responses=list("auto"="quit")
			afteroverride(mob/npc/NPC, mob/player/player)
				.=..()
				NPC.thinksplayeris="Safety inspector"
				NPC.convref=/conv/worker/goaway
				player.setsub(4)
		delivery
			text=list("Wasn't, hmm, expecting you until Tuesday.","But, hmm, nobody tells *me* anything.",
				"Go ahead and, hmm, bring it in.")
			responses=list("auto"="quit")
			afteroverride(mob/npc/NPC, mob/player/player)
				.=..()
				NPC.thinksplayeris="Delivery man"
				NPC.convref=/conv/worker/goaway
				player.setsub(4)
		goaway
			text=list("I'm busy. Ask me when I've, hmm, finished.")
			responses=list("auto"="quit")
		crowbar
			text=list("Wait a minute.","Where are you taking that, hmm, crowbar?",
				"{thinksplayeris} or not, that is, hmm, company property.",
				"I'll, hmm, return that to where it belongs.")
			responses=list("auto"="quit")
			afteroverride(mob/npc/NPC, mob/player/player)
				//Find the crowbar
				var/obj/item/crowbar/C=locate() in player
				if (!C) CRASH("Crowbar not found.")
				//Set stage
				player.setsub(5)
				//Exit dialogue
				player.screencover()
				player.canmove=1
				NPC.canmove=1
				//Move the player out of the way of the pathing
				player.loc=get_step(initial(NPC.loc),EAST)
				//Take the crowbar off them
				C.Move(NPC)
				//Detach this proc from the datum (src), in case the datum is deleted (causing the proc to end)
				src=null
				//Take the crowbar back to where it belongs
				while(get_dist(NPC,locate("barry_crowbarloc"))>1)
					step_to(NPC,locate("barry_crowbarloc"),1)
					sleep(4)
					if (!C) return
				//Deposit crowbar
				C.Move(locate("barry_crowbarloc"))
				view(NPC)+spectators << "[NPC] drops [C]"
				//Move back
				walk_to(NPC,initial(NPC.loc),0,5)
				//while(get_dist(NPC,initial(NPC.loc))>0)
				//	step_to(NPC,initial(NPC.loc),0)
				//	sleep(5)

	police_receptionist
		colour="#3333FF"
		letter="P"
		name="police receptionist"
		img="police.cr"
		convref=/conv/police/start

	/conv/police
		start
			text="May I help you?"
			responses=list("I need a job. Do you have any I could do?"=/conv/police/job,
				"Why are you wearing a police uniform?"=/conv/police/uniform,
				"Probably not."="quit")
		job
			text="Of course. The city always needs more police."
			responses=list("Great! Where do I join up?"=/conv/police/job2)
			beforeoverride(mob/npc/NPC,mob/player/player)
				if (player.substage>=8)
					text="Sure! Just step this way..."
					responses=list("auto"=/conv/nextstage)
					fadeout=10
			afteroverride(mob/npc/NPC,mob/player/player)
				player.setsub(2)
				text="Certainly, once you've had a shave and a haircut."
				responses=list("auto"="quit")
		job2
			text="You don't. Not until you're clean-shaven."
			responses=list("What do you mean?"=/conv/police/job3)
		job3
			text=list("Government policy states that all police...",
			"must be clean-shaven and have good haircuts at all times.")
			responses=list("But that's silly. Why?"=/conv/police/job4)
		job4
			text="Dunno. I guess they just like good haircuts."
			responses=list("Fine, I'll find a hairdresser."="quit")
		uniform
			repeats=1
			text="I'm a policewoman."
			responses=list("Oh... I thought you were the receptionist."=/conv/police/uniform2)
		uniform2
			text="That too. This way, I get paid for two jobs."
			responses=list("Two jobs? That is so not fair..."="quit")

	shopper
		colour="#FF0000"
		letter="S"
		name="shopper"
		var/randomcolour=1
		var/wander=1

		New()
			//Random colour
			if (randomcolour) colour=rgb(rand(255),rand(255),rand(255))
			.=..()

		proc/Wander()
			////Shoppers walk around looking at different shelves/racks
			while(src)
				//Get a random shelf/rack nearby
				var/shelves[0]
				for (var/obj/fittings/storeshelves/S in view(src)) if (!S.dontpath) shelves+=S
				for (var/obj/fittings/clothing_rack/S in view(src)) if (!S.dontpath) shelves+=S
				if (!length(shelves)) shelves+=(locate(/obj/fittings/storeshelves) in range(20,src))
				var/obj/fittings/S=pick(shelves)
				//Go there
				walk(src,0)
				walk_to(src,S,1,rand(3,5))
				//Wait a while
				sleep(rand(5,20))

		edna2
			//Edna in the city; she's put under /mob/npc/shopper so she gets their behaviour too
			colour="#FF01D8"
			letter="E"
			name="Edna"
			img="edna.cr"
			randomcolour=0
			wander=0
			convref=/conv/edna2

			New()
				.=..()
				view(src)+spectators << "<b>[name]</b>: Here we are."
				spawn(20)
					view(src)+spectators << "<b>[name]</b>: I'll just be shopping in here if you need me, love."
					sleep(10)
					//Move into the shop
					var/turf/slidingdoor/T=locate() in range(20,src)
					if (T)
						while(get_dist(src,T)>1)
							step_to(src,T,1)
							sleep(rand(3,5))
					else
						view(src)+spectators << "ERROR: [src] could not find shop entrance."
					//Wander around inside the shop
					wander=1
					spawn() Wander()

		/conv/edna2
			text="I've still got some shopping to do, dear."
			responses=list("auto"="quit")

	checkout
		colour="#1AFF1A"
		letter="C"
		name="checkout chick"
		convref=/conv/checkout

		/conv/checkout
			responses=list("Dude! Check out that checkout chick! Heh, heh."="quit")

	cafe_owner
		colour="#3333FF"
		letter="C"
		name="cafe owner"
		img="cafe.cr"
		convref=/conv/cafe/start

		/conv/cafe
			start
				text="Welcome to Cafe Hola, sir! What can I do for you?"
				responses=list("I'd like a drink."=/conv/cafe/drink, "I'd like a job."=/conv/cafe/job,
					"How's business?"=/conv/cafe/business, "Nothing really."="quit")
				afteroverride()
					text="So, what can I do for you?"
			drink
				repeats=1
				text="Certainly sir! That'll be 12 dollars."
				responses=list("Twelve dollars for a drink?! I'm not made of money!"=/conv/cafe/start)
			job
				repeats=1
				text=list("Sorry. I'm not even making enough money to pay myself.",
					"Look around you. See? No customers. I have no idea why.")
				responses=list("Tough luck."=/conv/cafe/start)
			business
				repeats=1
				text=list("Business is absolutely terrible.","Nobody's buying, I can't think why.",
					"I haven't had a single customer since three weeks ago.")
				responses=list("Why? What happened three weeks ago?"=/conv/cafe/business2)
			business2
				repeats=1
				text=list("Well, let's see... it was my birthday...",
					"Some hooligan deflated my tyres...","I split up with my former husband...",
					"I got married again...","My new husband went to jail for fraud...",
					"I got a divorce from him...","And I've forgotten something.","Oh yeah, I tripled my \
					prices.","Pretty uneventful week, really.")
				responses=list("I see..."=/conv/cafe/start)