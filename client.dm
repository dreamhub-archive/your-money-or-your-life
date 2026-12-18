
client
	//Macro mode on
	command_text=".alt "

	//Hide all verbs
	show_verb_panel=0

	//Have the map turned off to start with
	show_map=0

	//Large view size
	view=10
	lazy_eye=0

	//Set the styles and macros. Note that links and system messages are displayed in a dark colour,
	//so that they fade into the background and don't intrude much on the game.
	script={"
<style>
body { background: black; color: #CCCCCC }
a { color: #666666 }
b { color:white }
.faded { color: #666666 }
.system { color: #666666 }
</style>

macro
	num1
		set name="1"
		return "key1"
	num2
		set name="2"
		return "key2"
	num3
		set name="3"
		return "key3"
	num4
		set name="4"
		return "key4"
	num5
		set name="5"
		return "key5"
	num6
		set name="6"
		return "key6"
	num7
		set name="7"
		return "key7"
	num8
		set name="8"
		return "key8"
	num9
		set name="9"
		return "key9"
	num0
		set name="0"
		return "key0"
	Insert return "ins"
	Multiply return "toggle-verb-panel"
	Subtract return "inventory"
	Add return "gettalk"
	F1 return "help"
"}

	verb/key1(){set hidden=1;mob.kbd("1")}
	verb/key2(){set hidden=1;mob.kbd("2")}
	verb/key3(){set hidden=1;mob.kbd("3")}
	verb/key4(){set hidden=1;mob.kbd("4")}
	verb/key5(){set hidden=1;mob.kbd("5")}
	verb/key6(){set hidden=1;mob.kbd("6")}
	verb/key7(){set hidden=1;mob.kbd("7")}
	verb/key8(){set hidden=1;mob.kbd("8")}
	verb/key9(){set hidden=1;mob.kbd("9")}
	verb/key0(){set hidden=1;mob.kbd("0")}
	verb/ins(){set hidden=1;mob.kbd("insert")}

	verb/gettalk()
		set hidden=1
		//Get any nearby items; if successful, don't do anything else
		for (var/obj/item/I in oview(1,mob))
			if (!I.canget) continue
			if (!I.get()) continue
			return
		//Talk to nearby NPCs
		for (var/mob/npc/NPC in oview(2,mob))
			NPC.talk()
			return

	verb/toggle_verb_panel()
		show_verb_panel=!show_verb_panel

	Center()
		.=..()

		//Work as alternate skip key
		var/mob/player/P=mob
		if (istype(P) && P.WaitForSpacebar!=null)
			P.kbd("insert")
			return

		//Get possible targets
		var/validtargets[0]
		for (var/obj/world/W in view(1,mob)) validtargets+=W
		for (var/obj/item/I in mob) validtargets+=I

		//Ask which item to use
		var/obj/O=input("Select an item to use.","Use item") as null|anything in validtargets
		if (!O) return //Pressed cancel

		//It's a normal item
		validtargets-=O //Can't use it with itself

		//Ask which one to use on
		var/obj/UseWith="Nothing"
		if (length(validtargets)) UseWith=input("Select an item to use with [O] (or Nothing to use it by itself).",
			"Use item") as null|anything in list("Nothing")+validtargets
		if (!UseWith) return //Pressed cancel

		//Perform use action
		if (UseWith=="Nothing")
			//Selected "Nothing"
			usr=mob //Make sure usr is valid (it should be in this proc, but better safe than sorry)
			if (istype(O,/obj/item) || istype(O,/obj/world)) O:use() //Use it by itself
		else
			//Selected another item
			usr=mob //Make sure usr is valid
			if (istype(O,/obj/item) || istype(O,/obj/world)) O:use_with(UseWith) //Use it with something else

	Del()
		if (mob && istype(mob,/mob/player)) mob:save()
		.=..()

	Move()
		if (istype(mob, /mob/player))
			//Typecast the mob to /mob/player
			var/mob/player/P=mob
			//Can only move if we're in the game
			if (P.gamestate!=3) return 0

		//Move as usual
		.=..()