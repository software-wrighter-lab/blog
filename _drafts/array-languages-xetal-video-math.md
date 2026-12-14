---
layout: post
title: "Array Languages #36: Math in X_eTaL, from Polynomials to the Linear Algebra Underneath"
categories: [programming-languages, array-languages, video]
tags: [array-languages, xetal, x-etal, math, linear-algebra, polynomials, equations, matrices, geometry, graphs, tensors, machine-learning, video, teaching]
keywords: "X_eTaL math, X_eTaL-libraries, Matrix library, Polynomials macro, Equations macro, typeset math, Geometry, Trig, Graphs, linear algebra for machine learning, dot product, matrix multiplication, transpose, X_eTaL-tensors, einsum, strides, X_eTaL-manifolds, sphere-hello, Eigencube, array languages video series"
abstract: "Thirty-sixth in the Array Languages series: the December 13th episode of the video series that teaches array programming with X_eTaL covers math. First the math libraries (a polynomial written the way you write it in math, an equation written as a paper prints it, matrices, geometry, trigonometry and graphs), then the linear algebra underneath them: the dot product, unit vectors, a shape moved by a matrix, a Rubik's cube as rotation matrices, and the transpose, each on a page that runs in the browser."
series: "Array Languages"
series_part: 36
date: 2026-12-13 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=8QTpAPzRZxw"
video_title: "Math in X_eTaL: Array Languages #16"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
  - url: "https://github.com/softwarewrighter/X_eTaL-libraries"
    title: "X_eTaL-libraries"
  - url: "https://github.com/softwarewrighter/X_eTaL-ML"
    title: "X_eTaL-ML"
  - url: "https://github.com/softwarewrighter/X_eTaL-tensors"
    title: "X_eTaL-tensors"
  - url: "https://github.com/softwarewrighter/X_eTaL-manifolds"
    title: "X_eTaL-manifolds"
  - url: "https://github.com/softwarewrighter/X_eTaL-demos"
    title: "X_eTaL-demos"
---

<!-- DRAFT (2026-12-13 rewrite): rewritten from the -video agent's finished lesson, lessons/al-14c-math (lesson.json, 26 scenes, 9705 frames = 5:23; uncommitted in X_eTaL-video 2026-12-13 16:00; final render in progress). The narration names Eigencube's author and GELU's authors (Hendrycks and Gimpel) and Paul Morrison (FBP, next time); the post names none of them: Mike's go needed. The video does not frame the second half as a path for machine learning (the earlier sw-ml-study plan row), so the post no longer does. Every code line was run (bin/xetal run, XETAL_PATH = X_eTaL-libraries libs/*/src, origin/main 2026-12-13) and rendered with bin/xetal render. Earlier note follows.
     DRAFT (2026-12-12), Mike: "start on the next al draft for the currently being built -video 14c"; lead image
     block-linear-algebra.jpg (Dropbox, 2026-12-12), line art, so it auto-inverts in dark mode (no no-invert).
     Mike (2026-12-12): LoRA and attention removed (the video drops them; lessons/al-14c-math has neither). Mike (2026-12-12): do not mention the sw-MLPL repos (the path's steps follow one; it is not named or linked). Written from X_eTaL-video's plan (docs/array-languages-video-series-plan.md, row 14c, uncommitted 2026-12-12; step
     024-al-14c-script in progress): no lesson.json yet, so no narration, scenes or title to check against. Rewrite from
     the preview once lessons/al-14c-* exists. Facts from X_eTaL-libraries 1f4cb9d (libs/*/docs/README.md),
     demo-linear-algebra dffb297 (catalog/lessons.tsv), X_eTaL-tensors 84ad20f, X_eTaL-manifolds b0c6343, X_eTaL-ML
     9e41b79, X_eTaL-demos e3a0fb3 (eigencube). The math block was rendered with bin/xetal render and run against
     X_eTaL-libraries (XETAL_PATH = libs/*/src): every ⍝ result checked. Eigencube upstream is a third party's Python
     solver: not named. The plan's "Eigencube and X_eTaL lines run for 2D transforms" is not found in any repo yet;
     the post says only what the eigencube page does. Which X_eTaL page pairs with which LA lesson is my guess from the plan row; check it against the preview. Date: Mike, 2026-12-12, "scheduled for tomorrow" (12/13). Before publishing:
     video_url, video_title (verbatim, from title.txt), the resource box, Mike's go. Video: Mike 2026-12-13, https://youtu.be/8QTpAPzRZxw; title from lessons/al-14c-math/title.txt. Remaining: Mike's go. -->

<img src="{{ '/assets/images/posts/block-linear-algebra.webp' | relative_url }}" class="post-marker" alt="Black line art: arrows fanning out from centers, grids bent into curves and boxes seen in perspective, like vectors and transformed planes" style="width: 205px;">

The December 13th episode of my video series on array programming is about math. First the math libraries: a polynomial written the way you write it in math, an equation written as a paper prints it, matrices, geometry, trigonometry and graphs. Then the linear algebra underneath them, from the dot product to the transpose. Every page runs in your browser.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Math in X_eTaL: Array Languages #16](https://www.youtube.com/watch?v=8QTpAPzRZxw)<br>[![Video](https://img.youtube.com/vi/8QTpAPzRZxw/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=8QTpAPzRZxw) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Try X_eTaL** | [In your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **Live pages** | [libraries](https://softwarewrighter.github.io/X_eTaL-libraries/), [the same layer, four ways](https://softwarewrighter.github.io/X_eTaL-ML/pipelines/), [tensors](https://softwarewrighter.github.io/X_eTaL-tensors/play/), [sphere-hello](https://softwarewrighter.github.io/X_eTaL-manifolds/sphere-hello/), [Eigencube](https://softwarewrighter.github.io/X_eTaL-demos/eigencube/) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video), [X_eTaL-libraries](https://github.com/softwarewrighter/X_eTaL-libraries), [X_eTaL-ML](https://github.com/softwarewrighter/X_eTaL-ML), [X_eTaL-tensors](https://github.com/softwarewrighter/X_eTaL-tensors), [X_eTaL-manifolds](https://github.com/softwarewrighter/X_eTaL-manifolds), [X_eTaL-demos](https://github.com/softwarewrighter/X_eTaL-demos) |
| **Related posts** | [What Else Can You Do with X_eTaL?](/2026/12/12/array-languages-xetal-video-demos/), [Why X_eTaL, to Study Machine Learning](/2026/12/11/array-languages-xetal-video-ml/) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## The math libraries

[X_eTaL-libraries](https://softwarewrighter.github.io/X_eTaL-libraries/) holds thirty-one libraries, each written in X_eTaL itself, typed, tested, documented and runnable in the browser. The math ones:

| Library | What it does |
|---|---|
| Numbers | gcd and lcm, primes, factors, divisors, digits, Fibonacci numbers |
| Combinatorics | factorials, binomials, combinations, permutations, subsets |
| Matrix | identity, product, determinant, inverse, solving linear systems, rank, eigenvalues, the SVD |
| Polynomials | evaluation, sums, products, derivatives, integrals, real roots, and a macro that reads `3x^2 - 2x + 1` |
| Equations | equations as papers print them: one macro call gives the array computation, its typeset math, or both |
| Geometry | points, distances, polygon area and centroid, rotation, convex hulls |
| Vector3 | batched 3D vectors: dot, cross, normalize, rigid transforms |
| Trig | the trigonometric and hyperbolic functions the base language leaves out |
| Graphs | graphs as adjacency matrices: degrees, reachability, shortest paths, components |
| Bits, Random | binary digits, popcount, Gray codes; shuffles, deals and samples |

## Math, as it is written

<figure class="zoomable" style="float: right; width: 44%; margin: 0.2em 0 0.8em 1.5em;">
<img src="{{ '/assets/images/posts/xetal-math-equations-typeset.webp' | relative_url }}" alt="The X_eTaL-libraries live demo running the program below: in the drawn program, the both macro call shows as typeset math, z sub i equals the sum over j from 0 to 2 of W sub i j times x sub j, plus b sub i; in the output, p of x equals 3x squared minus 2x plus 1, and the same equation, drawn as display math, with the results 1.0 2.0 9.0 and 16 35">
<figcaption>The live demo, running the polynomial and the equation below: the macro call is drawn as typeset math, and a line printed between <code>$$</code> is drawn as an equation.</figcaption>
</figure>

Two of the libraries are macro libraries, and they are the surprise. `p_oly<` reads a polynomial written the way you write it in math, when the program is compiled, and puts its coefficients in its place. `e_q<` reads an equation as a paper prints it, sums and subscripts and all, and turns it into the array computation; `b_oth<` also gives its LaTeX. In the live demo, the call is drawn as typeset math.

```xetal
"pl:" u̲se< "Polynomials"
"e:" u̲se< "Equations"
"mx:" u̲se< "Matrix"
p ← @ ᵖˡp̲oly< "3x^2 - 2x + 1"
p                                  ⍝ 3.0 -2.0 1.0
p ᵖˡa̲t 0 1 2                       ⍝ 1.0 2.0 9.0
ᵖˡr̲oots @ ᵖˡp̲oly< "x^2 - 5x + 6"   ⍝ 2.0 3.0
W ← 2 3 r̲eshape 1 2 3 4 5 6
x ← 1 2 3
b ← 2 3
"z[i] | 2" ᵉe̲q< "(sum j:=0..2 | W[i,j] * x[j]) + b[i]"   ⍝ 16 35
a ← 2 2 r̲eshape 2.0 1.0 1.0 1.0
ᵐˣd̲et a                            ⍝ 1.0
ᵐˣi̲nverse a                        ⍝ 1.0 -1.0 / -1.0 2.0
a ᵐˣm̲ul ᵐˣi̲nverse a                ⍝ 1.0 0.0 / 0.0 1.0
```

p(x) = 3x² − 2x + 1 gives 1, 2 and 9 at 0, 1 and 2, and the roots of x² − 5x + 6, the polynomial the video types, are 2 and 3. The equation is one dense layer, z = Wx + b, written with its sum. And the matrix a has determinant 1, so its inverse is all whole numbers, and a times its inverse is the identity (the slash separates the rows).

## What the video runs
{: .pos-right}

Each library has demonstrations you can run and edit on the [libraries page](https://softwarewrighter.github.io/X_eTaL-libraries/). The video opens these:

| Library | The demonstration |
|---|---|
| Polynomials | [a polynomial, as in math](https://softwarewrighter.github.io/X_eTaL-libraries/#Polynomials/notation): a new one typed, and its roots |
| Equations | [one layer of a convolutional network](https://softwarewrighter.github.io/X_eTaL-libraries/#Equations/cnn), as a paper prints it: the numbers and the typeset math from one macro call, checked against the library |
| Equations | [integrals](https://softwarewrighter.github.io/X_eTaL-libraries/#Equations/integrals): the GELU activation, written as an integral and worked out on 32 steps |
| X_eTaL-ML | [the same layer, four ways](https://softwarewrighter.github.io/X_eTaL-ML/pipelines/): as math, as a pipeline, as the code it became, and in plain X_eTaL, all giving the same numbers |
| Matrix | [a straight line through noisy points](https://softwarewrighter.github.io/X_eTaL-libraries/#Matrix/line-fit), by least squares: one solve gives the intercept and the slope |
| Matrix | [determinant and inverse](https://softwarewrighter.github.io/X_eTaL-libraries/#Matrix/low-rank-update), the lines above |
| Geometry | [forty trees and a fence](https://softwarewrighter.github.io/X_eTaL-libraries/#Geometry/hull): the convex hull, the shortest fence around them, its corners, its area, and the fence drawn |
| Trig | [a cable between two poles](https://softwarewrighter.github.io/X_eTaL-libraries/#Trig/catenary) a hundred meters apart: its shape found by bisection, and how far it sags |
| Graphs | [a small subway map](https://softwarewrighter.github.io/X_eTaL-libraries/#Graphs/subway) as a matrix of minutes: the shortest times from the airport, and what is cut off when one station shuts |

## The linear algebra underneath
{: .pos-center}

The second half is the linear algebra under those libraries, and under machine learning, in five steps:

| Step | What it shows | The page |
|---|---|---|
| The dot product | multiply two lists and add up; the outer product and matrix multiplication are the same idea, multiplying along matching directions and adding | [tensor contraction](https://softwarewrighter.github.io/X_eTaL-tensors/play/#demo-07-tensor-contraction) |
| Unit vectors | scale each vector to length one, and they all sit on a sphere | [sphere-hello](https://softwarewrighter.github.io/X_eTaL-manifolds/sphere-hello/) |
| A matrix moves a shape | a house, turned by a rotation and sheared by a matrix product | [Geometry](https://softwarewrighter.github.io/X_eTaL-libraries/#Geometry/hull), edited |
| Rotations, in a puzzle | a Rubik's cube as rotation matrices, each turn a matrix product | [Eigencube](https://softwarewrighter.github.io/X_eTaL-demos/eigencube/) |
| The transpose | the numbers stay where they are in memory; only the strides change | [reshape and strides](https://softwarewrighter.github.io/X_eTaL-tensors/play/#demo-03-reshape-and-strides) |

The house is five corners, a row of x values over a row of y values, so moving it is one matrix product:

```xetal
house ← 2 5 r̲eshape 0.0 2.0 2.0 1.0 0.0  0.0 0.0 2.0 3.0 2.0
(2 2 r̲eshape 1.0 0.5 0.0 1.0) ᵐˣm̲ul house   ⍝ 0.0 2.0 3.0 2.5 1.0 / 0.0 0.0 2.0 3.0 2.0
```

The shear slides each corner right by half its height: the floor stays put, and the roof leans. In the video, `ᵍᵉs̲how!`{:.language-xetal} draws each one, and `0.5 ᵍᵉr̲otate house`{:.language-xetal} turns it.

## Points on a sphere

{: .pos-left}

<figure class="zoomable outdent-right">
<img src="{{ '/assets/images/posts/xetal-math-sphere-hello.webp' | relative_url }}" alt="sphere-hello: a wireframe unit sphere with six numbered points; an orange arrow from the center to the plain mean, inside the sphere, and a blue arrow to the mean on the sphere, on its surface">
<figcaption>sphere-hello: the plain mean of six points on the sphere falls inside it (orange); the mean on the sphere is a different point (blue). Drag to turn it.</figcaption>
</figure>

[sphere-hello](https://softwarewrighter.github.io/X_eTaL-manifolds/sphere-hello/) puts six points on the unit sphere, the way a model keeps its representations as unit vectors: the direction carries the meaning, and the length carries nothing. Pick a pair, and read two distances: the straight line through the sphere, and the great circle along it. Both order every point's neighbors the same way, checked on the numbers. But the plain average of the points is inside the sphere, and the mean along it is a different point.

## A Rubik's cube, in linear algebra
{: .pos-right}

<figure class="zoomable outdent-left">
<img src="{{ '/assets/images/posts/xetal-math-eigencube.webp' | relative_url }}" alt="Eigencube: on the left, the unfolded cube after a 25-move scramble, its faces mixed colors; on the right, a 3D cube mid-turn, a layer twisted, with the turns so far and 30 of 152 solution moves made">
<figcaption>Eigencube: the cube after a scramble, unfolded (left), and the same library solving a cube in 3D, one turn at a time (right).</figcaption>
</figure>

[Eigencube](https://softwarewrighter.github.io/X_eTaL-demos/eigencube/) solves a Rubik's cube with linear algebra, ported from a small open-source Python solver. Each of the 26 cubelets is a point with coordinates of −1, 0 or 1, and carries a rotation matrix. A turn picks the cubelets on the turning side with a dot product and multiplies their matrices by one rotation. Each turn is a matrix product, and in X_eTaL a batch of cubes is one array, so a turn of every cube in a search is one step too. Scramble it, solve it, and step through the solution.

## Tensors
{: .pos-center}

<figure class="zoomable" style="float: right; width: 34%; margin: 0.2em 0 0.8em 1.5em;">
<img src="{{ '/assets/images/posts/xetal-math-forma-tensor-rank3.webp' | relative_url }}" alt="A rank-3 tensor of shape 2 3 4 as a 3D model in four views (front, right, top, isometric): two layers of 3 by 4 colored blocks, labeled shape 2 3 4, rank 3, 24 elements, strides 12 4 1, with each axis drawn as an arrow">
<figcaption>A rank-3 tensor, shape 2 3 4, strides 12 4 1, as a 3D model: X_eTaL works out the blocks, and Forma builds them. <a href="https://softwarewrighter.github.io/try-forma/xetal.html#tensor_rank3">See it live, with its program</a>.</figcaption>
</figure>

[X_eTaL-tensors](https://softwarewrighter.github.io/X_eTaL-tensors/) are tensors in the machine learning sense, with no new type. Dot, outer, matrix product, einsum and tensordot are one idea: multiply along paired axes and sum them away. A tensor is one flat row of numbers with a stride for each axis, so a transpose moves no data, only the strides; the [tensor playground](https://softwarewrighter.github.io/X_eTaL-tensors/play/#playground) shows it. And in try-forma, [tensors are built as blocks](https://softwarewrighter.github.io/try-forma/xetal.html#g-tensors), as 3D models: a rank-3 tensor, its layouts under reshape and transpose, and a matrix product.

| Repository | What it holds |
|---|---|
| [X_eTaL-libraries](https://github.com/softwarewrighter/X_eTaL-libraries) | the math libraries, and the rest |
| [X_eTaL-tensors](https://github.com/softwarewrighter/X_eTaL-tensors) | contraction, strides, layouts |
| [X_eTaL-manifolds](https://github.com/softwarewrighter/X_eTaL-manifolds) | the geometry of machine learning, from sphere-hello up |
| [X_eTaL-demos](https://github.com/softwarewrighter/X_eTaL-demos) | Eigencube, and the other demonstrations |

## In short

Math in X_eTaL looks like math: polynomials and equations as you write them, and matrices, shapes and graphs as arrays, all of it running in your browser.

Before the next episode, open the [Polynomials page](https://softwarewrighter.github.io/X_eTaL-libraries/#Polynomials/notation), type a polynomial of your own, and find its roots.

Next time: flow-based programming and microservices.
