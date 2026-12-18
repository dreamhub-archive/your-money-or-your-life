/*           Your Money or Your Life

by Crispy, started 24 December 2003 for the BYONDscape
text mode product placement contest

You are welcome to reuse small parts of this source code
in your own projects, within reason, provided you give
credit to me (Crispy) somewhere in the documentation.
You may also make changes and improvements to it; if
you do, please send them to me rather than releasing your
own version. (See my BYOND profile for contact details.)

You may use this source code as a learning aid, but be
warned that in a lot of cases there are better ways to
implement what I've done. I don't claim to be the most
efficient programmer; quite a lot of this game could
have been done better. Plus I just got lazy sometimes.
(Important note: Never, ever, program while lazy. =) )

As always, constructive criticisms and suggestions are
welcome.

I've left the last few items on my TODO list here. You
are welcome to implement them and send the changes to me
if you have some spare time; in fact, I'd be very happy
if you did. Less work for me. ;-P

TODO:
- People in the city in Barry's chapter (barry2.dmp);
  cars zooming around (especially on the highway), pedestrians
  walking between shops, and everyone obeying road rules.
- Optimise fade-outs; the current one does thousands of
  calls to dd_text2list and dd_list2text. It's sloooow.
- Optimise the game generally; CPU usage is way too high.
  I've done some optimisation already, but there is a lot
  more to do.
*/

world/name="Your Money or Your Life"
world/hub="Crispy.YourMoneyorYourLife"
world/version=1