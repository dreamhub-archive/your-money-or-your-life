//Messages and conversations that trigger when you step somewhere

obj/message
	text="m"
	var/playertalking=1 //If true, make it look like the player is saying the msg
	var/msg=""
	var/convnpc    //If true, start a conversation with this NPC...
	var/convref  //...using this datum (or the default datum if this is null)
	var/persistent=0 //If true, never ever delete it

	New()
		invisibility=100
		layer=0
		text=""
		mouse_opacity=0
		.=..()
		var/area/msg/M=locate()
		if (!M) M=new
		M.contents+=src.loc

	proc/trigger(atom/movable/A)
		if (istype(A,/mob/player))
			var/mob/player/P=A
			if (msg)
				if (playertalking) world << "<b>[A.name]:</b> [msg]"
				else world << msg
			if (convnpc)
				var/mob/npc/NPC=locate(convnpc)
				if (!NPC) CRASH("Could not find NPC to talk to; [convnpc], [convref]")
				P.canmove=0
				convexec(convref? convref : NPC.convref, NPC, P)
				P.canmove=1
			if (!density && !persistent)
				P.seenmessages+=msg
				del src

	block
		density=1

		Bumped(atom/movable/A)
			.=..()
			trigger(A)

	itemcheck
		var/setsub=0 //If true, set the player's substage to this number when not triggered
		var/itemtype
		//Special message obj; only triggers if the given item is in the player's inventory
		//If an NPC is specified, the NPC must be at its original position
		trigger(atom/movable/A)
			if (locate(itemtype) in A)
				var/mob/NPC
				if (convnpc) NPC=locate(convnpc)
				if (!convnpc || NPC.loc==initial(loc) || NPC.loc==locate("npc\ref[NPC]"))
					.=..() //Trigger
				else if (istype(A,/mob/player))
					var/mob/player/P=A
					if (src.setsub) P.setsub(src.setsub)

		crowbar_and_worker
			setsub=6
			itemtype=/obj/item/crowbar
			convnpc=/mob/npc/worker
			convref=/conv/worker/crowbar
			persistent=1

area/msg/Entered(atom/movable/A)
	.=..()
	if (A) for (var/obj/message/M in A.loc) M.trigger(A)

mob/player/var/seenmessages[0] //Used for deleting already-seen messages when loading