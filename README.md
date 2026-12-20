<p align="center"><a href="https://asciiverse.sh"><img src="https://asciiverse.sh/img/logo.png" alt="Asciiverse: where text comes alive" width="396"></a></p>

> Part of [Asciiverse](https://asciiverse.sh), a free collection of over 400 terminal games and programs, old and new, installed and launched by one small client, [av](https://asciiverse.sh/get-av.html). To play this one: `av install piu-piu`

# piu-piu, in the Asciiverse

**ALIEN INVASION! SHOOT THEM ALL DOWN FIRST, ASK QUESTIONS LATER.**

The sky over the village is full of flying saucers, and between them and
everyone down there is one small helicopter: yours. Its rotor chops, its
gun goes *piu-piu*, and the saucers keep coming. Grab the hearts, the ammo
and the gun upgrades they leave behind, until your helicopter fires five
streams at once. Bring down a hundred of them and the mothership itself
rolls in, spitting out more saucers and shooting back. Beat it, and the
story is only beginning: the wreck is full of Martian dust, and a starship
is waiting on the launch pad.

All of it is drawn in the terminal by a bash script: the sun, birds,
clouds, houses, trees and the grass rolling past below, and a little plane
towing a banner that reads "Die alien scum!" (on some days of the year it
says something else). Play alone, or with a friend on your network: side
by side against the invasion, or helicopter against helicopter in a duel
while the banner plane drops crates of goodies between you.

## Playing it

Install and start it with av, the Asciiverse client. It needs bash 4.2 or
newer (on macOS, Homebrew's `bash`), and netcat for network play.

- **W A S D**: fly; **P**: fire
- In the menus, **W** and **S** choose, **P** picks, **A** and **D**
  change your helicopter's colours and sign under *configure*
- **Ctrl+C**: quit

Network play: one player picks *multiplayer*, then *server*, and starts;
the other picks *client*, types the server's address and starts. Both
choose the same game first: the item above *back* switches between team
and duel. Both terminal windows must be the same size; 100x30 is a good
one.

Settings: an optional bash snippet at
`$XDG_STATE_HOME/piu-piu/piuconf` (`~/.local/state/piu-piu/piuconf`)
overrides the defaults at the top of `src/main`, for example
`tillboss=50` for an earlier mothership.

## This package

vaniacer's game, unchanged in play; `PATCHES.md` lists what this
packaging changed and how the release archives are made. The original
README follows.

---

# And here the story goes...

Alien invasion! Where are they coming from? Let's shoot them all down first then asks questions.

![boss](https://user-images.githubusercontent.com/18072680/204158330-40e0a29d-3ad2-409a-9457-eb98a91486ac.gif)

This large mother ... ship is you primary target, but first fight through 100 or more of smaller ones.

![story](https://user-images.githubusercontent.com/18072680/204155032-702de947-40d0-4831-96b1-19d4d63148db.gif)

Our engineers scanned the remains of the mothership and found some Martian dust. Now we know that they came from Mars, 
but their goals are not clear. We could squeeze some information out of the main ship's crew, but they didn't survive... 
And the small ones was just an automated strike drones. We have no other choice but to visit them on their home planet. 
Our Starship is already on the launch pad, do not waist more time, the Mars is calling!

![piu-piu_to_Mars](https://user-images.githubusercontent.com/18072680/113054416-0dffb480-91b2-11eb-904f-6e2088f180af.gif)

The game written in pure bash. It supports multiplayer modes team and duel. Netcat used for client-server exchange in multiplayer mode.
So it has to be installed in the system if you wish to play with friend. Terminals on both hosts has to be of equal dimensions
for better visual experience. <br>

On Ubuntu starting from version 18.04 you can install it with apt, but it's not the latest version(
<pre>sudo apt install -y piu-piu</pre>

---
<a href="https://t.me/sshtobash"><img src="https://telegram.org/img/website_icon.svg" width="21"></a>
[![Twitter Follow](https://img.shields.io/twitter/follow/Vaniacer?style=social)](https://twitter.com/Vaniacer)
[![paypal](https://img.shields.io/badge/Donate-PayPal-green.svg)](https://paypal.me/sshto?locale.x=en_US) <sup>Feel free to support the project!)</sup>
