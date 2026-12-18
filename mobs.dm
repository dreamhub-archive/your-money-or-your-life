mob
	var/canmove=1
	var/cantmovemsg=""
	Move()
		if (canmove) return ..()
		else
			if (cantmovemsg) world << cantmovemsg
			step(src,0)
			return 0