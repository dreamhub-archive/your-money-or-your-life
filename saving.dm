mob/player/Write(savefile/F)
	.=..()
	F["savex"] << x
	F["savey"] << y
	F["savez"] << z

mob/player/Read(savefile/F)
	.=..()
	var{sx;sy;sz}
	F["savex"] >> sx
	F["savey"] >> sy
	F["savez"] >> sz
	loc=locate(sx,sy,sz)
	//Go through inventory and delete corresponding objects from the world as necessary
	for (var/obj/Item in src)
		for (var/obj/O in world)
			if (O==Item) continue
			if (O.z!=z) continue
			if (O.type==Item.type) del O
	//Delete messages that we've seen
	for (var/obj/message/M)
		if (M.msg in seenmessages) del M

mob/player/proc/save()
	set category=null
	if (gamestate!=S_GAME || !loc || loc==locate("screencover"))
		src << "Game cannot be saved now."
		return
	var/savefile/S=new
	S << src
	if (client) client.Export(S)
	//src << "Game saved."

mob/player/proc/load()
	var/client_file=client.Import()
	if (client_file)
		//Load
		var/savefile/F=new(client_file)
		F >> src
		src << "Game loaded."
		client.show_map=1
	else
		src << "There is no game to load."