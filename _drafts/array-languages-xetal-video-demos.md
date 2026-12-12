---
layout: post
title: "Array Languages #35: What Else Can You Do with X_eTaL? Demos, Games and Extensions"
categories: [programming-languages, array-languages, video]
tags: [array-languages, xetal, x-etal, demos, games, extensions, graphics, three-js, blender, audio, sqlite, 3d-modeling, algorithms, data-structures, video, teaching]
keywords: "X_eTaL demos, X_eTaL-demos, mandelbrot, reaction-diffusion, Fourier epicycles, n-body, sandpile, X_eTaL-games, raycaster, asteroids, racer, X_eTaL-extensions, neon city, assembly cell, Three.js, Blender, audio, SQLite, try-forma, Forma, X_eTaL-algorithms, X_eTaL-data-structures, array languages video series"
abstract: "Thirty-fifth in the Array Languages series: the December 12th episode of the video series that teaches array programming with X_eTaL goes past machine learning, to what else the language does: demos that run in your browser, games whose rules are arrays, native extensions for graphics, sound, data and 3D, 3D models written as arrays, and the classic algorithms and data structures, written the array way."
series: "Array Languages"
series_part: 35
date: 2026-12-12 00:15:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
  - url: "https://github.com/softwarewrighter/X_eTaL-demos"
    title: "X_eTaL-demos"
  - url: "https://github.com/softwarewrighter/X_eTaL-games"
    title: "X_eTaL-games"
  - url: "https://github.com/softwarewrighter/X_eTaL-extensions"
    title: "X_eTaL-extensions"
---

<!-- DRAFT (2026-12-11), Mike: "for next video post (tomorrow) image: block-demo.jpg and see -video repo". The -video
     repo has no outline, preview or script for this episode yet (step al-14b-script begun, 4447c33): this draft follows
     the plan's list (docs/array-languages-video-series-plan.md, 14b) and the repos' READMEs (2026-12-11); every live page
     linked is from a README. Forma is a third party's 3D modeling engine (wrong-nebula/forma); described neutrally, its
     author not named. The idiom finder is left out (the plan). No episode numbers in prose. Lead image: Mike's
     block-demo.jpg (Dropbox, 2026-12-11). Before publishing: follow the episode's outline and preview once written (which
     pages it shows, its code, its closing and exercise, next time); video_url, video_title (verbatim) and the resource
     box; Mike's go. -->

<img src="{{ '/assets/images/posts/block-demo.webp' | relative_url }}" class="post-marker no-invert" alt="A workshop at night in blue and teal: a framed poster of a robot built from gauges and gears hangs over desks of monitors, tools, shelves of parts and a circuit board" style="width: 205px;">

The December 12th episode of my video series on array programming asks what else you can do with X_eTaL, besides machine learning. Quite a lot: demos and games that run in your browser, extensions for graphics, sound and data, 3D models written as arrays, and the classic algorithms and data structures, written the array way.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | TODO: the video's title and link |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Try X_eTaL** | [In your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **Live pages** | [demos](https://softwarewrighter.github.io/X_eTaL-demos/), [games](https://softwarewrighter.github.io/X_eTaL-games/), [extensions](https://softwarewrighter.github.io/X_eTaL-extensions/), [try-forma](https://softwarewrighter.github.io/try-forma/), [algorithms](https://softwarewrighter.github.io/X_eTaL-algorithms/), [data structures](https://softwarewrighter.github.io/X_eTaL-data-structures/) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video), [X_eTaL-demos](https://github.com/softwarewrighter/X_eTaL-demos), [X_eTaL-games](https://github.com/softwarewrighter/X_eTaL-games), [X_eTaL-extensions](https://github.com/softwarewrighter/X_eTaL-extensions) |
| **Related posts** | [Why X_eTaL, to Study Machine Learning](/2026/12/11/array-languages-xetal-video-ml/), [X_eTaL-extensions, Extending the Machine](/2026/10/10/array-languages-xetal-extensions/), [X_eTaL-games, Rules That Are Arrays](/2026/10/12/array-languages-xetal-games/), [X_eTaL and Blender](/2026/10/15/array-languages-xetal-blender/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Demos

[X_eTaL-demos](https://softwarewrighter.github.io/X_eTaL-demos/) are small programs that make pictures, each running in your browser and each showing an array idea:

- [Mandelbrot](https://softwarewrighter.github.io/X_eTaL-demos/mandelbrot/): the set appearing step by step, a point's orbit, and zoom (broadcasting and masks).
- [Reaction-diffusion](https://softwarewrighter.github.io/X_eTaL-demos/reaction-diffusion/): mazes, coral and spots growing, and one cell's stencil arithmetic.
- [Fourier epicycles](https://softwarewrighter.github.io/X_eTaL-demos/fourier-epicycles/): circles on circles tracing a star, a heart or your own drawing (outer product, matrix product, scan).
- [N-body gravity](https://softwarewrighter.github.io/X_eTaL-demos/nbody/): a figure-eight three-body orbit and a collapsing cluster, from a cube of pairwise forces.
- [Abelian sandpile](https://softwarewrighter.github.io/X_eTaL-demos/sandpile/): avalanches settling into a fractal; drop grains anywhere.

## Games

In [X_eTaL-games](https://softwarewrighter.github.io/X_eTaL-games/) the rules are arrays. The [raycaster](https://softwarewrighter.github.io/X_eTaL-games/raycaster/) casts a ray for every column, all stepped through the grid together until each hits a wall. In [Asteroids](https://softwarewrighter.github.io/X_eTaL-games/asteroids/), every shot is tested against every rock at once. In the [racer](https://softwarewrighter.github.io/X_eTaL-games/racer/), every car is measured against every segment of the track, and places come from comparing every pair of cars. [Array Languages #6](/2026/10/12/array-languages-xetal-games/) covers more of them.

## Extensions

[X_eTaL-extensions](https://softwarewrighter.github.io/X_eTaL-extensions/) are native extensions written in Rust, fourteen so far. Graphics appears here first:

- [the neon city](https://softwarewrighter.github.io/X_eTaL-extensions/three/live/), a city built from a seed by X_eTaL in your browser and drawn with Three.js;
- [the assembly cell](https://softwarewrighter.github.io/X_eTaL-extensions/cell/live/), a robot arm you can step through a program, a command at a time;
- scene and canvas, for drawing, and Blender, for rendering ([X_eTaL and Blender](/2026/10/15/array-languages-xetal-blender/));
- and more than graphics: audio (a synthesizer whose every sample is computed in X_eTaL), image, SQLite and HTTP.

## 3D models, as arrays

[try-forma](https://softwarewrighter.github.io/try-forma/) tries out [Forma](https://github.com/wrong-nebula/forma), a small headless 3D modeling engine. X_eTaL programs compute a model's geometry as arrays and print Forma's pipe language, which builds solid meshes; the [X_eTaL models](https://softwarewrighter.github.io/try-forma/xetal.html) page shows each program beside its model, and in the [animation](https://softwarewrighter.github.io/try-forma/anim.html) page, X_eTaL running in the page moves a goblin to reach where you click.

## Algorithms and data structures

[X_eTaL-algorithms](https://softwarewrighter.github.io/X_eTaL-algorithms/) writes the classic algorithms three ways side by side: the textbook way, a loop; the functional way, recursion over values that never change; and the array way, the whole array at once. Each is checked against its laws and against the others, and a traced version replays every step. [X_eTaL-data-structures](https://softwarewrighter.github.io/X_eTaL-data-structures/) has stacks, queues, lists, heaps, trees, tries and graphs as libraries; since values never change, every operation returns a new structure.

## In short, and next time

TODO: closing, from the episode's script.

TODO: next time and the exercise, from the episode's script.
