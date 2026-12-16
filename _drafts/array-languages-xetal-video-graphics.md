---
layout: post
title: "Array Languages #38: Graphics in X_eTaL, on the GPU, Ray Traced, and Built as 3D Models"
categories: [programming-languages, array-languages, video]
tags: [array-languages, x-etal, xetal, graphics, gpu, voxels, rubiks-cube, wgpu, webgpu, metal, vulkan, ray-tracing, 3d-models, sculta, blender, retro-computing, video, teaching]
keywords: "X_eTaL graphics, X_eTaL-graphics, wgpu, WGSL, WebGPU, Metal, Vulkan, Direct3D 12, instancing, shadows, bloom, RayTrace library, Glass library, X_eTaL-gpu, ray tracing on the GPU, X_eTaL-shaders, shaders in X_eTaL, try-sculta, Sculta, Forma, Sculta-Pipe, 3D models from arrays, animation, console-3D, Blender extension, X_eTaL-extensions, IBM 2741, IBM 1053, IBM 029, s1130-3D, lucy-3D, array languages video series"
abstract: "Thirty-eighth in the Array Languages series: the episode of the video series that teaches array programming with X_eTaL on graphics. A small Rust renderer draws an X_eTaL scene on Metal, Vulkan, Direct3D 12 or WebGPU, up to a hundred thousand cubes and rooms of moving lights and shadows; ray tracing with the RayTrace and Glass libraries, and on graphics cards with X_eTaL-gpu; 3D models computed as arrays for Sculta, down to a goblin that follows your pointer; old machines rebuilt in Blender; and a world of voxels, with a Rubik's cube made of them, scrambled and solved."
series: "Array Languages"
series_part: 38
date: 2026-12-15 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=7Btm-ihegBo"
video_title: "Graphics in X_eTaL: Array Languages #18"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
  - url: "https://github.com/softwarewrighter/X_eTaL-graphics"
    title: "X_eTaL-graphics"
  - url: "https://github.com/softwarewrighter/X_eTaL-gpu"
    title: "X_eTaL-gpu"
  - url: "https://github.com/softwarewrighter/X_eTaL-shaders"
    title: "X_eTaL-shaders"
  - url: "https://github.com/softwarewrighter/try-sculta"
    title: "try-sculta"
  - url: "https://github.com/softwarewrighter/console-3D"
    title: "console-3D"
  - url: "https://github.com/softwarewrighter/X_eTaL-extensions"
    title: "X_eTaL-extensions"
---

<!-- DRAFT (2026-12-14), Mike: "start a draft for the next video on X_eTaL-graphics, and try-sculta, console-3D,
     X_eTaL-extensions". Written from the -video agent's lesson, lessons/al-14e-graphics (lesson.json 2026-12-14 20:38,
     uncommitted; step 026-al-14e-script in progress; YouTube "episode 18", plan row 14e): its scenes, narration and pages.
     No title.txt yet: the post title is a working title; video_title must be the uploaded one, verbatim.
     Lead image: Mike, 2026-12-14: "use ~/Downloads/rt.jpg for the 1st para image" (the same file as the video's title card,
     work/al-14e-graphics/title-rt.jpg), as xetal-graphics-rt.webp; a render, so no-invert. Final outline re-read 2026-12-14 21:45:
     voxels, the endless world, the Rubik cube of voxels and its solve added; the next-time scenes preview the dice program.
     github.com/wrong-nebula/forma was renamed wrong-nebula/sculta, and try-forma try-sculta (2026-12-15, try-sculta fd9efc5): Sculta throughout, with one "originally named Forma" aside. Date 12/15 is a guess: date it by the upload.
     Facts from the READMEs at X_eTaL-graphics e6f6702, try-sculta 3d0c8b7, console-3D 3911d0f, X_eTaL-extensions 873deda.
     Body images are those repositories' own README screenshots (X_eTaL-graphics images/live-demo.png, try-sculta
     docs/images/live-anim.png, console-3D images/live-2741-shading.jpg), resized; swap for video frames if Mike prefers.
     Sculta is a third party's (github.com/wrong-nebula/sculta): linked, its author not named.
     Check every section against the final lesson and render; the "models" scene shows s1130-3D and lucy-3D pictures.
     2026-12-15: video 7Btm-ihegBo ("Graphics in X_eTaL: Array Languages #18", = title.txt); final lesson 18:45 re-read: its shaders scenes match the X_eTaL-shaders paragraph.
     Before publishing: Mike's go. -->

<img src="{{ '/assets/images/posts/xetal-graphics-rt.webp' | relative_url }}" class="post-marker no-invert" alt="A ray-traced scene: an orange cube and a blue octahedron on a gray floor that reflects them, casting hard shadows, under a dark blue sky" style="width: 205px;">

The next episode of my video series on array programming is about graphics. First, drawing on the graphics card: a small Rust renderer draws a scene that an X_eTaL program describes as arrays. Then ray tracing, pixel by pixel and on GPUs. Then 3D models built from arrays, old machines rebuilt in Blender, and a world of voxels. Most of it runs in your browser.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Graphics in X_eTaL: Array Languages #18](https://www.youtube.com/watch?v=7Btm-ihegBo)<br>[![Video](https://img.youtube.com/vi/7Btm-ihegBo/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=7Btm-ihegBo) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Live pages** | [X_eTaL-graphics](https://softwarewrighter.github.io/X_eTaL-graphics/), [RayTrace](https://softwarewrighter.github.io/X_eTaL-libraries/#RayTrace/sphere), [Glass](https://softwarewrighter.github.io/X_eTaL-libraries/#Glass/example), [X_eTaL-gpu](https://softwarewrighter.github.io/X_eTaL-gpu/), [try-sculta](https://softwarewrighter.github.io/try-sculta/xetal.html), [the goblin](https://softwarewrighter.github.io/try-sculta/anim.html), [console-3D](https://softwarewrighter.github.io/console-3D/live/) |
| **Code** | [X_eTaL-graphics](https://github.com/softwarewrighter/X_eTaL-graphics), [X_eTaL-gpu](https://github.com/softwarewrighter/X_eTaL-gpu), [X_eTaL-shaders](https://github.com/softwarewrighter/X_eTaL-shaders), [try-sculta](https://github.com/softwarewrighter/try-sculta), [console-3D](https://github.com/softwarewrighter/console-3D), [X_eTaL-extensions](https://github.com/softwarewrighter/X_eTaL-extensions), [s1130-3D](https://github.com/softwarewrighter/s1130-3D), [lucy-3D](https://github.com/softwarewrighter/lucy-3D) |
| **Related posts** | [Voxels](/2026/10/09/voxels-3d-worlds-array-languages/), [X_eTaL-extensions](/2026/10/10/array-languages-xetal-extensions/), [X_eTaL-gpu](/2026/10/13/array-languages-xetal-gpu/), [X_eTaL and Blender](/2026/10/15/array-languages-xetal-blender/), [A ray tracer in X_eTaL](/2026/11/07/array-languages-xetal-ray-tracer/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Drawing on the GPU

[X_eTaL-graphics](https://github.com/softwarewrighter/X_eTaL-graphics) is a small renderer, written in Rust on [wgpu](https://wgpu.rs) with WGSL shaders. An X_eTaL program describes a scene as arrays, and it is drawn on Metal, Vulkan, Direct3D 12 or WebGPU, without adding graphics to the language itself. On the [live page](https://softwarewrighter.github.io/X_eTaL-graphics/), it runs in your browser (current Chrome or Edge, or Safari 26 and later).

<figure class="zoomable" style="float: right; width: 48%; margin: 0.2em 0 0.8em 1.5em;">
<img src="{{ '/assets/images/posts/xetal-graphics-rooms-webgpu.webp' | relative_url }}" alt="The X_eTaL-graphics live page in Chrome, its Rooms demo drawn through WebGPU: a corridor of gray and red walls between golden pillars, lit by colored moving lights, with the frame timing below">
<figcaption>X_eTaL-graphics, live: the rooms, drawn through WebGPU in the browser.</figcaption>
</figure>

| Demo | What it shows |
|---|---|
| Triangle, Cube | the first steps: a shaded triangle, and a turning, lit cube |
| Walk, Maze | walk through a small textured level, or a maze whose walls stop you; the maze is also written in X_eTaL |
| Instancing | a field of moving cubes in one draw: a hundred, a thousand, ten thousand, a hundred thousand |
| Rooms | rooms lit by up to 1,024 moving lights; then shadows; then the finishing touches, bloom, ambient occlusion and tone mapping |

So far, those shaders are written by hand in WGSL. A new repository, [X_eTaL-shaders](https://github.com/softwarewrighter/X_eTaL-shaders), is to write them in X_eTaL instead: ordinary array functions, kept to a checked subset of the language a GPU can run, compiled to WGSL and from there to Metal, Vulkan, Direct3D and OpenGL. A shader is mostly arithmetic on short arrays (a position, a direction, a color), which is what an array language is for. The light falling on a surface of color `c`{:.language-xetal} with normal `n`{:.language-xetal}, from direction `l`{:.language-xetal}, is one line:

```xetal
c × 0.0 m̲ax '+ r̲/ n × l
```

The same function also runs in X_eTaL itself, without a GPU, so it can be tested there, and the GPU's answer must match it. X_eTaL-gpu's translator does the first half of the compiling, and X_eTaL-graphics is to load the result. It has only just begun: the plan is written, and nothing is built yet.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Ray tracing

Ray tracing in X_eTaL is an array program: a ray for every pixel, all at once. The [RayTrace library](https://softwarewrighter.github.io/X_eTaL-libraries/#RayTrace/sphere) lights a scene with a point light, with hard shadows and one mirror reflection, and its page shows the reference picture and runs a small test. [Glass](https://softwarewrighter.github.io/X_eTaL-libraries/#Glass/example) bends light as it passes through, by the laws of optics: a glass sphere under a bright panel, with soft shadows.

The same array programs run on graphics cards, old and new, with [X_eTaL-gpu](https://softwarewrighter.github.io/X_eTaL-gpu/): thousands of threads at once, every answer checked against X_eTaL itself. The video ends this part with a flythrough, ray traced on the GPU. [A ray tracer in X_eTaL](/2026/11/07/array-languages-xetal-ray-tracer/) has more.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## 3D models, built from arrays
{: .pos-right}

<figure class="zoomable outdent-left">
<img src="{{ '/assets/images/posts/try-sculta-goblin-reach.webp' | relative_url }}" style="display: block; max-height: 125px; width: auto;" alt="try-sculta's animation page: a green goblin on a castle wall walk reaching toward a clicked point, marked by a yellow dot, with the page's controls and X_eTaL running in the page as WebAssembly">
<figcaption>try-sculta's animation page: the goblin reaches where you click, each pose worked out by X_eTaL in the page.</figcaption>
</figure>

[Sculta](https://github.com/wrong-nebula/sculta) (originally named Forma) is a small 3D modeling engine, written in Rust. It reads a short pipe language, builds solid meshes in milliseconds, and renders a four-view picture and a dimensioned blueprint, with no GPU needed. In [try-sculta](https://softwarewrighter.github.io/try-sculta/xetal.html), X_eTaL programs work out the shapes as arrays and write the model for Sculta to build. Each model has its program, a picture, a blueprint, and a view you can turn, from a staircase up to two whole castles, which you can turn and zoom in 3D.

And they can move. On the [animation page](https://softwarewrighter.github.io/try-sculta/anim.html), a goblin follows your pointer and reaches where you click: X_eTaL, running in the page as WebAssembly, works out each pose.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Old machines, in Blender
{: .pos-left}

<figure class="zoomable outdent-right">
<img src="{{ '/assets/images/posts/console-3d-2741-lit-ao.webp' | relative_url }}" style="display: block; max-height: 125px; width: auto;" alt="console-3D's live page: the IBM 2741 terminal, lit, with baked ambient occlusion and a soft shadow, under the four shading buttons: flat, flat with baked AO, lit, and lit with baked AO">
<figcaption>console-3D, live: the IBM 2741, lit, with ambient occlusion baked in Blender.</figcaption>
</figure>

[console-3D](https://softwarewrighter.github.io/console-3D/live/) rebuilds old machines in 3D, written through X_eTaL's Blender extension from [X_eTaL-extensions](https://github.com/softwarewrighter/X_eTaL-extensions). Its live page has nine models: the IBM 2741 terminal, the 1053 console printer of the IBM 1130, the 5471, the 3279 graphics terminal and the 029 keypunch, an IBM PC with two green screens, the TRS-80 Model I, a COR24-TB board and a MacBook Pro. Pick one, turn it, and switch between flat and lit shading, with and without the baked ambient occlusion.

The video also shows a whole computer room, from [s1130-3D](https://github.com/softwarewrighter/s1130-3D), and a rack of servers, from [lucy-3D](https://github.com/softwarewrighter/lucy-3D). [X_eTaL and Blender](/2026/10/15/array-languages-xetal-blender/) tells how the extension works.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A world of voxels
{: .pos-right}

<figure class="zoomable outdent-left">
<img src="{{ '/assets/images/posts/xetal-graphics-voxels-island.webp' | relative_url }}" style="display: block; max-height: 155px; width: auto;" alt="A voxel island from X_eTaL-extensions: a terraced green hill with a lake on top, its water running down one face in a blue channel, blocky trees on the slope, sand along the shore and a bar of block colors below">
</figure>

X_eTaL-extensions has a world of voxels too. An island of 32 chunks: X_eTaL builds it from noise, plants the trees, and finds the faces to draw, and Rust draws them. Then an endless world, made a column at a time as you go, to walk on or fly over. [Voxels in an Array Language](/2026/10/09/voxels-3d-worlds-array-languages/) has the background.

And a Rubik's cube, made of voxels. The cube itself is arrays: its 54 stickers, and each quarter turn a permutation of them. Scramble it, and solve it: the Eigencube library holds the cube as rotation matrices and finds the turns by search, and then each turn is played on the voxel cube.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## In short
{: .pos-center}

In X_eTaL, a picture is arrays: drawn on the graphics card, ray traced pixel by pixel, or built as a solid model. And most of it runs in your browser.

Before the next episode, open the [graphics page](https://softwarewrighter.github.io/X_eTaL-graphics/), try the rooms, and press the keys 1 to 4.

Next time: your first complete X_eTaL program, built step by step, about two dice. The six faces of a die as grids of ones and zeros, and a roll drawn as frames; every sum of two dice, exact, from one outer product (seven can be made six ways, two and twelve only one); ten thousand rolls, simulated and charted against the exact counts; and last, the program checks itself.
