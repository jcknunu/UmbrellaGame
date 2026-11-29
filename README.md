# UmbrellaGame
![GitHub Repo Banner](https://ghrb.waren.build/render/banner?header=%E2%98%94+Umbrella+Game&bg=1A1A1A-1A1A1A&color=FFFFFF&headerfont=Playfair+Display&support=true&watermarkpos=bottom-right)
<!-- Created with GitHub Repo Banner by Waren Gonzaga: https://ghrb.waren.build -->
A 2D physics-based game where you play as an umbrella made in Godot.

[Video Demonstration](#video-demonstration)

[How to Play](#how-to-play)

[Overview](#overview)

[Development](#development)

[Reflections](#reflections)

[Conclusion](#conclusion)


## Video Demonstration
https://www.youtube.com/watch?v=dPlgptxU-O0

<img width="958" height="539" alt="Screenshot 2026-11-29 002926" src="https://github.com/user-attachments/assets/8a42d891-c9bf-4d8e-b7ed-7de1ec414b7b" />

<img width="958" height="539" alt="Screenshot 2026-11-29 002101" src="https://github.com/user-attachments/assets/13b7c6e0-385e-43c8-8183-96299303b716" />


## How to Play
The game can be played in your browser on itch.io here: https://jcknunu.itch.io/asdf


## Overview
The two main game-objects are the umbrella and piece of paper. You control the umbrella with your mouse, and the paper bounces off the umbrella.

Get the piece of paper to bounce off the umbrella as many times as you can.


## Development
My first game project made in Godot. Through this project, I got familiar with many different aspects of Godot such as:
* Globals and Global Variables
* RigidBody2Ds
* Signals
* Export variables
* Timers
* Labels

The umbrella and the piece of paper both use a circular collision mask--this makes it so that the piece of paper will almost always bounce off the umbrella in a non-straightforward way.

<img width="662" height="387" alt="Screenshot 2026-11-29 155707" src="https://github.com/user-attachments/assets/9996358b-a1ee-4600-9c3d-77d9d245a1ad" />



## Reflections
There was an initial bug where if the player simply stayed in one place, the piece of paper would never move and you would get infinite points from it.
The fix for this was to simply move the piece of paper slightly to the left, causing it to land on the umbrella at a non-perfect angle so that 
it would be launched in a different direction.

Another issue was that the piece of paper would not bounce off the walls in any way, instead it would stop all of its velocity and fall down, making it hard to get the paper to move away from the wall.

I fixed this by making it so that the walls apply velocity to the paper's rigid body in the other direction.

(This is in the script for the paper).

```gdscript
func _on_body_entered(body: Node) -> void:
	if (body.name == "Player"):
		apply_central_force(Vector2(0, -30000))
		game_manager.add_score()
	elif (body.name == "Wall"):
		apply_central_force(Vector2(10000, 0))
	elif (body.name == "Wall2"):
		apply_central_force(Vector2(-10000, 0))
	elif (body.name == "Floor"):
		set_deferred("freeze", true)
		game_manager.display_retry()
```

Collisions with the player cause an upward force of -30,000, while collisions with the walls (the two sides of the screen) cause a horizontal force of 10,000 to be applied to the paper. This results in more dynamic movement from the physics object.


## Conclusion
I hope to learn more about Godot and its many features. I'm already developing my next "prototype" which you can see on my pinned repositories as well. Thank you for reading and playing.
