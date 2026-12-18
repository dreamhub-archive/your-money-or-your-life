//NPCs in Hell

mob/npc
	damned
		name="Damned Soul"
		img="lostsoul.cr"
		colour="#999999"
		letter="d"
		text="<font color=#333333>d"
		convref=/conv/damned/start

	/conv/damned
		format=0
		start
			text="*moan*"
			responses=list("What are you?"=/conv/damned/what,"Where am I?"=/conv/damned/where,
				"What do I do now?"=/conv/damned/dowhat,
				"This is just depressing."="quit")
			afteroverride()
				text=pick("The figure stares into the distance.","The figure flinches slightly.")
		what
			repeats=1
			text="It doesn't appear to hear you."
			responses=list("auto"=/conv/damned/start)
		where
			repeats=1
			text="An icy wind blows. The damned soul shudders."
			responses=list("auto"=/conv/damned/start)
		dowhat
			repeats=1
			text="Pain spasms across its face."
			responses=list("I guess that's a stupid question."=/conv/damned/start)

	edna3
		name="Edna"
		img="ednadead.cr"
		letter="E"
		colour="#C040AD" //Edna's usual pink colour, but faded
		convref=/conv/edna3/start

	/conv/edna3
		start
			text="Oh, hello dear. It's nice to see a new face around."
			responses=list("Hey, I know you!"=/conv/edna3/knowyou,
				"Where the hell am I?"=/conv/edna3/where,
				"What are those... things... floating around?"=/conv/edna3/damnedsouls,
				"I'll be seeing you."=/conv/edna3/seeyou)
			afteroverride()
				text="Anything else you wanted to know?"
		knowyou
			repeats=1
			text="Really? I can't think where, dear."
			responses=list("Well, we've never met, but just after I died..."=/conv/edna3/knowyou2)
		knowyou2
			text="Oh. *He* showed you my life."
			responses=list("Well, no. Barry's life."=/conv/edna3/knowyou3)
		knowyou3
			text="Ah. Barry. I hope he made it somewhere better than here."
			responses=list("Yeah. Me too."=/conv/edna3/start)
		where
			repeats=1
			text="Hah. Very apt choice of words."
			responses=list("You mean this is... Hell?"=/conv/edna3/where2)
		where2
			text="Well dear, it's definitely not Heaven."
			responses=list("Yeah. I noticed."=/conv/edna3/start)
		damnedsouls
			repeats=1
			text="Damned souls. Like us, but they've been here longer."
			responses=list("You mean I'm going to end up like *that*?!"=/conv/edna3/damnedsouls2)
		damnedsouls2
			responses=list("That's the most depressing thing I've heard in my life. Or afterlife."=\
				/conv/edna3/start)
		seeyou
			text="I know. It's not like you have any choice."
			responses=list("auto"="quit")
			afteroverride()
				text=""

	death_hell
		name="Death"
		img="death.cr"
		letter="D"
		colour="#6666FF"
		text="<font color=#6666FF>D"
		convref=/conv/death/start

	/conv/death
		start
			text="Do not interrupt me."
			responses=list("I challenge you to a card game."=/conv/death/game,
			"I've changed my mind. I'm challenging you anyway."=/conv/death/gameanyway,
				"You have to listen to me! Where's the justice?"=/conv/death/justice)
		justice
			text="Justice has been done. That is why you are here. Now leave."
			responses=list("I don't believe this."="quit")
		game
			repeats=1
			text=list("A game? You are even more daring than I thought.","Do you know what you are proposing?",
				"If I win, you lose everything.")
			responses=list("And if you lose?"=/conv/death/game2)
			CanRespond(mob/npc/NPC, mob/player/player, list/resp)
				if (locate(/obj/item/cards) in player) return 1
				else return 0
		game2
			text=list("That is impossible.")
			responses=list("Want to test that theory?"=/conv/death/game3)
		game3
			responses=list("It's not like I have anything to lose."=/conv/death/game4)
		game4
			text=list("Nothing to lose? Is that what you think?","There are worse hells than this one.")
			responses=list("I'll risk it."=/conv/nextstage,"Point taken."="quit")
			beforeoverride(mob/npc/NPC, mob/player/player)
				player.setsub(4)
		gameanyway
			responses=list("Nothing could be worse than this desolate wasteland."=/conv/nextstage)
			CanRespond(mob/npc/NPC, mob/player/player, list/resp)
				if ((locate(/obj/item/cards) in player) && player.substage>=4) return 1
				else return 0