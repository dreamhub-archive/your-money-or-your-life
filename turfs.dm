////Turfs, and decorative objs

world/turf=/turf/grass

turf
	name=""

	scrcover
		text="<font bgcolor=#000000> "
		Click()
			.=..()
			var/mob/player/P=usr
			if (!istype(P)) return
			if (P.WaitForSpacebar!=null) P.kbd("insert")

	grass
		text="<font bgcolor=#006600> "
		New()
			.=..()
			if (prob(20) && type==/turf/grass)
				text="<font bgcolor=#006600 color=#669966>."

		rails
			text="<font bgcolor=#006600 color=#663300>="
			name="railroad"
			New()
				if (x%2==y%2) text="<font bgcolor=#006600 color=#663300>|"
				.=..()

	road
		text="<font bgcolor=#333333> "

		lines
			text="<font bgcolor=#333333 color=#FFFF00>|"
			white/text="<font bgcolor=#333333 color=#FFFFFF>|"

		lines_h
			text="<font bgcolor=#333333 color=#FFFF00>_"
			New()
				if (x%2==0) text="<font bgcolor=#333333> "
				.=..()
			white/text="<font bgcolor=#333333 color=#FFFFFF>_"

		lines_h_unbroken
			text="<font bgcolor=#333333 color=#FFFF00>_"
			white/text="<font bgcolor=#333333 color=#FFFFFF>_"

		crossing
			name="zebra crossing"
			text="<font bgcolor=#333333 color=#FFFFFF>|"

		crossing_h
			name="zebra crossing"
			text="<font bgcolor=#333333 color=#FFFFFF>_"

		rails
			text="<font bgcolor=#333333 color=#663300>="
			name="railroad"
			New()
				if (x%2==y%2) text="<font bgcolor=#333333 color=#663300>|"
				.=..()
	wall
		density=1
		name="wall"
		text="<font bgcolor=#331A1A> "
		New()
			.=..()
			if (copytext(text,1,6)!="<font")
				//If there's no formatting, restore it
				text="<font bgcolor=#331A1A color=#FFFFFF>"+text

			if (copytext(text,length(text))!=" ")
				////Flickering neon sign effect
				//Temporary var, used so text string doesn't get re-sent every time we change it
				var/txt=text

				//"On" phase of neon
				for (var/X = 1 to rand(10,20))
					txt+=copytext(text,length(text))

				//"Off" phase of neon
				txt+="<font color=#999999>"+copytext(text,length(text))

				//Set text
				text=txt

		opaque
			opacity=1

	door
		name="door"
		text="<font bgcolor=#663300 color=#666600>'"
		opacity=1

		Entered(atom/movable/A)
			if (A.density)
				text="<font bgcolor=#333300> "
				opacity=0
			.=..()

		Exited(atom/movable/A)
			spawn(3) if (!length(contents))
				text=initial(text)
				opacity=1
			.=..()

	garage_door
		density=1
		opacity=1
		name="garage door"
		text="<font bgcolor=#CCCCCC color=#000000>="

	hedge
		density=1
		name="hedge"
		text="<font bgcolor=#003300 color=#002C00>#"

	fence
		density=1
		name="fence"
		text="<font bgcolor=#663300 color=#663333>X"

	floor
		concrete
			text="<font bgcolor=#666666> "

		tiled
			text="<font bgcolor=#999999 color=#FFFFFF> "
			New()
				.=..()
				if (x%2==y%2) text=dd_replacetext(text, "#999999", "#666666")

		carpet
			text="<font bgcolor=#66667F> "

			stairs
				name="stairs"
				text="<font bgcolor=#66667F color=#000000>|"

			couch
				name="couch"
				text="<font bgcolor=#336666> "

	fittings
		counter
			density=1
			name="counter"
			text="<font bgcolor=#333344> "
			brown
				text="<font bgcolor=#996600> "

		fridge
			density=1
			name="fridge"
			text="<font bgcolor=#CCCCCC color=#663300>'"

		oven
			density=1
			name="oven"
			text="<font bgcolor=#121212 color=#333333>o"

		cupboard
			density=1
			name="cupboard"
			text="<font bgcolor=#996600 color=#662200>'"

	washing_machine
		density=1
		name="washing machine"
		text="<font bgcolor=#CCCCCC color=#666666>o"

	slidingdoor
		text="<font bgcolor=#808099 color=#333333>O"
		var/closed=1
		var/slides=0
		density=0

		Enter(atom/movable/A)
			if (closed && istype(A,/mob/player)) return 0
			.=..()

		proc/MoveAdjacent()
			text="<font bgcolor=#808099 color=#333333>."
			closed=0
			slides++
			var/thisslide=slides
			spawn(20) if (slides==thisslide)
				text=initial(text)
				slides=0
				closed=1

	largewindow
		text="<font bgcolor=#808099> "
		density=1

	snow
		text="<font bgcolor=#EEEEEE> "
		var/constantupdate=0

		proc/settext()
			while(src)
				if (prob(20))
					text="<font bgcolor=#EEEEEE color=#CCCCCC>."
				else
					text="<font bgcolor=#EEEEEE> "
				if (!constantupdate) break
				sleep(constantupdate)

		New()
			.=..()
			settext()

		blizzard
			constantupdate=20
			text=" "
			Enter(atom/A)
				//Prevent NPCs from entering
				if (ismob(A) && A:client) return ..()
				else return 0
			Entered(atom/A)
				if (istype(A,/mob/player))
					var/mob/player/M=A
					M.screencover("#FFFFFF")
					M.canmove=0
					world << "Snow whirls up around you and obscures your view."
					M.FadeOut(3,102,102,102)
					M.FadeOut(3,204,204,204)
					world << "Your vision clears, and you find yourself in a different place..."
					M.text="<font color=black>@"
					M.screencover()
					M.loc=locate("blizzardmove") in block(locate(1,1,z),locate(world.maxx,world.maxy,z))
					M.canmove=1

		taunt
			Enter(atom/A)
				//Prevent NPCs from entering
				if (ismob(A) && A:client) return ..()
				else return 0
			Entered(atom/A)
				if (istype(A,/mob/player) && prob(50))
					world << "<b>Nameless Voice</b>: "+pick("You are worthless.","Leave. Now.","You are hopeless.",
						"Your cause is hopeless.","You are lost.","You have sinned.","Leave this place, evildoer.",
						"You are helpless.","You have no strength.","You are a sinner.","You are evil.",
						"You're hearing voices. You must be insane.","You are insane.")

obj
	tree
		density=1
		name="tree"
		leaves
			layer=10
			text="<font color=#339933>%"
		trunk
			text="<font color=#663300>Y"

	dirty_decorations
		name=""
		dumpster
			name="dumpster"
			density=1
			text="<font color=#000066>M"
		dirtpatch
			text="<font color=#331A00>."
			New()
				.=..()
				text=copytext(text,1,length(text))+pick(".", ",", "'", "`")

	fittings
		name=""

		var/dontpath=0 //If true, shoppers never path to this obj

		storeshelves
			density=1
			opacity=1
			name="shelves"
			w
				text="<font color=#FFFFFF bgcolor=#331A1A>\["
				nopath/dontpath=1
			e
				text="<font color=#FFFFFF>\]"
				density=0
				opacity=0
				nopath/dontpath=1
			s
				text="<font color=#FFFFFF>="
				nopath/dontpath=1

		table
			density=1
			name="table"
			text="<font color=#663300>O"

		chair_w
			density=1
			name="chair"
			text="<font color=#663300>\\"

		chair_e
			density=1
			name="chair"
			text="<font color=#663300>/"

		clothing_rack
			density=1
			name="clothing rack"
			text="<font bgcolor=#999999 color=#FFFFFF>|"
			New()
				.=..()
				text="<font color=#FFFFFF bgcolor=[rgb(rand(0,200),rand(0,200),rand(0,200))]>|"

	potplant
		name="plant"
		density=1
		text="<font color=#006600>*"

	crates
		name="crates"
		density=1
		text="<font color=#996600 bgcolor=#663300>+"

	clock
		name="clock"
		var/digit=0
		New()
			.=..()
			if (digit)
				spawn() updateclock()
		proc/updateclock()
			while(1)
				var/timestr=time2text(world.realtime,"hhmmss")
				text=copytext(text,1,length(text))+copytext(timestr,digit,digit+1)
				sleep(10)

		n1
			digit=1
			text="<font color=#FF0000 bgcolor=#000000>0"
		n2
			digit=2
			text="<font color=#FF0000 bgcolor=#000000>0"
		n3
			text="<font color=#FF0000 bgcolor=#000000>:::::     "
		n4
			digit=3
			text="<font color=#FF0000 bgcolor=#000000>0"
		n5
			digit=4
			text="<font color=#FF0000 bgcolor=#000000>0"

area
	slidingdoortrigger
		Entered(atom/movable/A)
			.=..()
			if (ismob(A))
				for (var/turf/slidingdoor/T in range(2,A))
					T.MoveAdjacent()