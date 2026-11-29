# UmbrellaGame
![GitHub Repo Banner](https://ghrb.waren.build/render/banner?header=%E2%98%94+Umbrella+Game&bg=1A1A1A-1A1A1A&color=FFFFFF&headerfont=Playfair+Display&support=true&watermarkpos=bottom-right)
<!-- Created with GitHub Repo Banner by Waren Gonzaga: https://ghrb.waren.build -->
A 2D physics-based game where you play as an unbrella made in Godot.

[Video Demonstration](#video-demonstration)

[How to Play](#how-to-play)

[Overview](#overview)

[Reflections](#reflections)

[Conclusion](#conclusion)



## Video Demonstration
https://www.youtube.com/watch?v=dPlgptxU-O0

<img width="958" height="539" alt="Screenshot 2026-11-29 002926" src="https://github.com/user-attachments/assets/8a42d891-c9bf-4d8e-b7ed-7de1ec414b7b" />

<img width="958" height="539" alt="Screenshot 2026-11-29 002101" src="https://github.com/user-attachments/assets/13b7c6e0-385e-43c8-8183-96299303b716" />


## How to Play
The game can be played in your browser on itch.io here: https://jcknunu.itch.io/asdf


## Overview
My first game project made in Godot. Through this project, I got familiar with many different aspects of Godot such as:
* Globals and Global Variables
* RigidBody2Ds
* Signals
* Export variables
* Timers
* Labels

The umbrella and the piece of paper both use a circular collision mask--this makes it so that the piece of paper will almost always bounce off the umbrella in a non-straightforward way.

## Reflections
There was an initial bug where if the player simply stayed in one place, the piece of paper would never move and you would get infinite points from it.
The fix for this was to simply move the piece of paper slightly to the left, causing it to land on the umbrella at a non-perfect angle so that 
it would be launched in a different direction.


## Conclusion
I hope to learn more about Godot and its many features. I'm already developing my next "prototype" which you can see on my pinned repositories as well. Thank you for reading and playing.
