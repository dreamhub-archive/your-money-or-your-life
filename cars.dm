mob/car
	name="car"
	density=1
	text="C"
	var/bodydensity=1
	var/mob/car/boss //Boss part of this car
	var/dx //X offset from boss part of car
	var/dy //Y offset from boss part of car
	var/parts[0] //Other parts of this car
	var/sirens=0 //If true, put sirens on
	var/NoSirenFlash=0 //If true, sirens will not be active

	var/darkshade="#4C4C4C"
	var/lightshade="#DEDEDE"

	black
		darkshade="#010101"
		lightshade="#1A1A1A"
	blue
		darkshade="#0000CC"
		lightshade="#0000E6"
	red
		darkshade="#CC0000"
		lightshade="#E60000"
	green
		darkshade="#00CC00"
		lightshade="#00E600"
	yellow
		darkshade="#CCCC00"
		lightshade="#E6E600"
	cyan
		darkshade="#00CCCC"
		lightshade="#00E6E6"
	purple
		darkshade="#CC00CC"
		lightshade="#E600E6"
	orange
		darkshade="#CC6600"
		lightshade="#E67300"

	Bump(atom/movable/A)
		.=..()
		if (istype(A,/mob/car))
			//Car crash
			step(src,0)
			canmove=0
			if (boss)
				boss.canmove=0
				step(boss,0)
				for (var/mob/car/C in boss.parts)
					C.canmove=0
					step(C,0)
			for (var/mob/player/P)
				P.cutscene("introcrash")

	Move(Loc, forced=0)
		.=..()
		if (!canmove) return
		if (forced) loc=Loc
		if (. || forced) for (var/mob/M in parts)
			if (istype(M,/mob/car))
				var/mob/car/C=M
				C.Move(locate(x+C.dx,y+C.dy,z))
				C.loc=locate(x+C.dx,y+C.dy,z)
			else
				M.MoveInCar(src)

	New(NewLoc,myboss,mytext)
		.=..()
		if (mytext) text=mytext
		if (myboss)
			boss=myboss
			density=boss.bodydensity
			sirens=boss.sirens
			dx=x-boss.x
			dy=y-boss.y
		else
			////We're the boss part, so create the other parts
			//Left side of bonnet (self)
			text="<font bgcolor=[darkshade]> "
			//Right side of bonnet
			parts+=new type(locate(x+1,y,z),src,text)
			if (sirens)
				//Left siren
				parts+=new type(locate(x,y-1,z),src,"<font bgcolor=[lightshade] color=#FF0000>\
					[NoSirenFlash? "o" : "Oo  "]")
				//Right siren
				parts+=new type(locate(x+1,y-1,z),src,"<font bgcolor=[lightshade] color=#0000FF>\
					[NoSirenFlash? "o" : "  oO"]")
			else
				//Left-top roof
				parts+=new type(locate(x,y-1,z),src,"<font bgcolor=[lightshade]> ")
				//Right-top roof
				parts+=new type(locate(x+1,y-1,z),src,"<font bgcolor=[lightshade]> ")

			//Left-bottom roof
			parts+=new type(locate(x,y-2,z),src,"<font bgcolor=[lightshade]> ")
			//Right-bottom roof
			parts+=new type(locate(x+1,y-2,z),src,"<font bgcolor=[lightshade]> ")

			//Left of boot
			parts+=new type(locate(x,y-3,z),src,"<font bgcolor=[darkshade]> ")
			//Right of boot
			parts+=new type(locate(x+1,y-3,z),src,"<font bgcolor=[darkshade]> ")

	police
		name="police car"
		sirens=1
		lightshade="#DEDEDE"
		darkshade="#CCCCCC"
		parked
			NoSirenFlash=1

mob/proc/MoveInCar(var/mob/car/C)
	Move(locate(C.x+1,C.y-1,z))