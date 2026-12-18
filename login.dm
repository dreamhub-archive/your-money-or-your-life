////Handling logins, and spectators

world/mob=/mob/login

var/allmobs[0]
var/mob/player/Player
var/spectators[0]

mob/verb/who()
	set category=null
	src << "<b>People currently logged in:</b>"
	if (Player) src << "[Player.key] is playing"
	if (length(spectators))
		src << "<b><font color=#CCCCCC>Spectators:</font></b>"
		for (var/mob/M in spectators) src << M.key
	src << "Total people logged in: [length(spectators)+1]\n"

mob/Login()
	allmobs+=src
	.=..()

mob/login/Login()
	if (length(allmobs))
		//Already players in here, so be a spectator (switch to a /mob/spect mob)
		var/mob/spect/S=new
		S.key=src.key
		del src
	else
		//Be the player (switch to a /mob/player mob)
		var/mob/player/P=new
		Player=P
		P.key=src.key

		//Set name to the character's name
		P.name="Ryan"

		//Welcome message and main menu
		if (client) client.command_text=".alt "
		P << "<center><b>[world.name]</b><br>by Crispy</center>"
		P << "<center>1. Start new game<br>2. Load previous game<br>3. Help<br>4. Quit</center>"
		P.gamestate=S_MENU
		del src

mob/spect
	//Spectator mob
	Login()
		.=..()
		name=key
		Player << "[src] logs in"
		spectators << "<b>[src] logs in</b>"
		spectators+=src
		src << "You are a spectator. You may watch the person who is playing the game, but you cannot communicate \
		with them. You may chat to other spectators, however.\n\nNot content with watching? Want to \
		actually play the game? \
		<a href='http://www.byond.com/hub/Crispy/YourMoneyorYourLife'>Download it for free here</a>!"
		loc=null
		client.eye=Player
		client.perspective=EYE_PERSPECTIVE
		if (Player && Player.client) client.show_map=Player.client.show_map
	Logout()
		Player << "[src] logs out"
		spectators-=src
		spectators << "<b>[src] logs out</b>"
		.=..()

	var/lastmsg=""
	var/lastrpt=0

	////------------WARNING: Swear filter below, if swear words offend you then read no further

	//This say verb has rudimentary spam protection and a filter. The filter not only censors, but does fancy
	//things like replace all occurences of "BYONDscape" or "bscape" with a link to BYONDscape. It also praises
	//Crispy whenever it gets the chance (it's intended as a joke. Really).
	verb/say(msg as text)
		//Disallow blank messages
		if (!msg) return
		//Disallow duplicate messages longer than 3 characters, or more than 5 times in a row
		if (msg==lastmsg)
			lastrpt++
			if (length(msg)>3 || lastrpt>=5) return
		lastmsg=msg
		lastrpt=0
		//De-capitalise ALL CAPS in messages longer than 3 characters
		if (msg==uppertext(msg) && length(msg)>3) msg=lowertext(msg)
		//HTML encode
		msg=html_encode(msg)
		//Censor naughty words (and do other replacements while we're at it)
		var/badwords=list("fuck","shit","fukk","fuk","bitch","  "=" ","n00b"="newbie",
			"Crispy"="The Most Noble Lord {{{me}}} the First, Beneficient and Absolute Ruler of All Lands",
			"{{{me}}}"="Crispy",
			"bscape"="BYONDscape","BYONDscape"="<a href='http://www.byondscape.com'>BYONDscape</a>")
		for (var/X in badwords)
			var/replacement=badwords[X]
			if (!replacement) replacement="@#$%"
			msg=dd_replacetext(msg,X,replacement)
		//Say the message
		spectators << "\proper <b>[src]</b> says: [msg]"