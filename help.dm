mob/player/verb/help()
	var/topic=input(src,"Choose a topic to receive help on.","[world.name] - Help") as null|anything \
		in list("What now? (Context-sensitive hints)","Introduction","Gameplay hints","Controls","Saving/Loading")

	switch(topic)
		if ("What now? (Context-sensitive hints)")
			//Check gameplay state
			switch(gamestate)
				if (S_MENU)
					alert(src,"You're at the main menu. Press the number next to a menu item to \
					choose it; for example, pressing 1 starts the game.","Context-sensitive hints")
					return
				if (S_CUTSCENE)
					alert(src,"You're in a cutscene. Watch and wait for it to finish. Some cutscenes \
					can be skipped by pressing Insert (or 0 on the numpad).","Context-sensitive hints")
					return

			//Check location
			if (loc==locate("screencover"))
				//This is because the hints might need to check location
				alert(src,"You can't view hints while you're at this screen. Go back to the map \
				before viewing hints.","Context-sensitive hints")
				return

			//Check stage
			switch(stage)
				if (2) //Barry, part 1
					if (locate(/obj/item/ladder) in src)
						//Have the ladder
						alert(src,"You have Edna's ladder. Go and talk to her about it. (She's standing \
						outside, near a tree.)",
						"Context-sensitive hints")
					else if (!canmove && (locate(/obj/world/TV_remote) in view(1,src)))
						//Need to use the remote
						alert(src,"Barry won't do anything while the TV's on; so \
						turn it off. The TV remote is on the couch right next to you.","Context-sensitive hints")
					else
						//Talk to Edna
						alert(src,"Talk to your elderly neighbour, Edna.","Context-sensitive hints")

				if (3) //Barry, part 2
					switch(substage)
						if (1)
							alert(src,"Walk around town and look for a job. \
							SOMEONE is bound to hire you.","Context-sensitive hints")
						if (2)
							alert(src,"The police station refuses to hire you until you've \
							had a haircut and a shave. There's probably a hairdresser around \
							here somewhere.","Context-sensitive hints")
						if (3)
							alert(src,"You need money, but you can't get it yet. You need \
							something else first; it's somewhere in the mall.","Context-sensitive hints")
						if (4)
							alert(src,"You need money, but you can't get it yet. First, \
							you need the crowbar from the storeroom in the supermarket (where there's a worker \
							loading a trolley).","Context-sensitive hints")
						if (5)
							alert(src,"The worker won't let you past if you're \
							carrying the crowbar. Get him away from the trolley, and \
							then distract him.","Context-sensitive hints")
						if (6)
							if (locate(/obj/item/crowbar) in src)
								alert(src,"You have a crowbar, but you need money. Perhaps you could break into \
								a vending machine or something?",
								"Context-sensitive hints")
							else
								alert(src,"Get the crowbar from the storeroom in the supermarket. You'll need it.",
								"Context-sensitive hints")
						if (7)
							alert(src,"You now have money. The power of the mighty dollar is at your command; \
							use it!","Context-sensitive hints")
						if (8)
							alert(src,"With your new stylish haircut, nobody could possibly \
							refuse you a job. Go find one!","Context-sensitive hints")

				if (5) //Hell
					switch(substage)
						if (1,2)
							alert(src,"Wherever this place is, it's not pretty. Try and find something \
							useful; hopefully you can escape somehow.","Context-sensitive hints")
						if (3)
							alert(src,"It's doubtful how useful a pack of damp cards will be, but there's gotta \
							be something to do with them. Maybe you can play cards with someone?",
							"Context-sensitive hints")
						if (4)
							alert(src,"Challenging Death probably isn't the smartest thing to do, but what \
							else can you do? It might be worth a try.",
							"Context-sensitive hints")

				else
					alert(src,"No hints are available right now. Sorry!","Context-sensitive hints")

		if ("Introduction")
			world << "\n<b>[world.name] - Help - Introduction</b>\n\
			With only your intelligence, Ryan's immortal soul, and whatever you can find, \
			you must work your way forward. Why? Because there's no going back.\
			\nIn this help system are some useful pieces of information to guide \
			you on your path. In particular, make sure you read the Controls section. Have fun!\n"
		if ("Gameplay hints")
			world << "\n<b>[world.name] - Help - Gameplay hints</b>\n\
			This is an adventure game, in the grand tradition of LucasArts adventure games such as \
			Grim Fandango and the Monkey Island series. Explore the world around you thoroughly; even the \
			most mundane of items can be essential to your quest, especially if it can't be found anywhere \
			else. If in doubt, right-clicking on an item to bring up the menu will usually reveal if it is \
			important. Remember also that it is impossible to lose the game; it \
			will always be possible to successfully finish the game, no matter what happens (barring major bugs, \
			which shouldn't exist). If you get completely stuck, use the context-sensitive \
			hints section of this help system. Good luck!\n"
		if ("Controls")
			world << "\n<b>[world.name] - Help - Controls</b>\n\
			It is easiest to \
			play [world.name] entirely with the keyboard. Here's a list of the keyboard controls:\n\
			<b>Arrow keys</b> - Move around. You can move diagonally using the numpad.\n\
			<b>Insert, Numpad Insert, or Center (Numpad 5)</b> - Move to the next piece of dialogue \
			(and skip some cutscenes).\n\
			<b>Numpad Plus (+)</b> - Pick up items, and talk to other characters.\n\
			<b>Numpad Minus (-)</b> - Show/hide your current inventory.\n\
			<b>Numpad Multiply (*)</b> - Show/hide the verb panel.\n\
			<b>Center (Numpad 5)</b> - Use items, both in the world and in your inventory.\n\
			<b>F1</b> - Display help.\n\n\
			If, on the other hand, you prefer to use the mouse:\n\
			<b>Arrow buttons</b> - The arrow buttons to the right of the map allow you to move around. The button \
			in the center of them performs all the functions that the Center key does.\n\
			<b>Right-click</b> on objects and NPCs to interact with them. You must be close enough, and not \
			all objects can be interacted with.\n\
			<b>Left-click</b> on the map screen during conversations  to move on to the next piece of dialogue.\n\
			"
		if ("Saving/Loading")
			world << "\n<b>[world.name] - Help - Saving/Loading</b>\n\
			The game is automatically saved whenever you go to a new chapter. You cannot save manually.\n\
			If you wish to resume a previous game, simply select Load Previous \
			Game from the main menu.\n"