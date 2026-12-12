---
layout: post
title: "Array Languages #36: Math in X_eTaL, from Polynomials to a Linear Algebra Path for Machine Learning"
categories: [programming-languages, array-languages, video]
tags: [array-languages, xetal, x-etal, math, linear-algebra, polynomials, equations, matrices, geometry, graphs, tensors, lora, attention, machine-learning, video, teaching]
keywords: "X_eTaL math, X_eTaL-libraries, Matrix library, Polynomials macro, Equations macro, typeset math, Geometry, Trig, Graphs, linear algebra for machine learning, dot product, matrix multiplication, transpose, LoRA, attention, X_eTaL-tensors, einsum, strides, X_eTaL-manifolds, sphere-hello, Eigencube, attention microscope, array languages video series"
abstract: "Thirty-sixth in the Array Languages series: the December 13th episode of the video series that teaches array programming with X_eTaL covers math. First the math libraries (a polynomial written the way you write it in math, an equation written as a paper prints it, matrices, shapes and graphs), then a linear algebra path for machine learning, from the dot product to LoRA and attention, with each step's X_eTaL equivalent running in the browser."
series: "Array Languages"
series_part: 36
date: 2026-12-13 00:15:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
  - url: "https://github.com/softwarewrighter/X_eTaL-libraries"
    title: "X_eTaL-libraries"
  - url: "https://github.com/softwarewrighter/X_eTaL-tensors"
    title: "X_eTaL-tensors"
  - url: "https://github.com/softwarewrighter/X_eTaL-manifolds"
    title: "X_eTaL-manifolds"
  - url: "https://github.com/softwarewrighter/X_eTaL-demos"
    title: "X_eTaL-demos"
  - url: "https://github.com/softwarewrighter/X_eTaL-ML"
    title: "X_eTaL-ML"
---

<!-- DRAFT (2026-12-12), Mike: "start on the next al draft for the currently being built -video 14c"; lead image
     block-linear-algebra.jpg (Dropbox, 2026-12-12), line art, so it auto-inverts in dark mode (no no-invert).
     Mike (2026-12-12): do not mention the sw-MLPL repos (the path's steps follow one; it is not named or linked). Written from X_eTaL-video's plan (docs/array-languages-video-series-plan.md, row 14c, uncommitted 2026-12-12; step
     024-al-14c-script in progress): no lesson.json yet, so no narration, scenes or title to check against. Rewrite from
     the preview once lessons/al-14c-* exists. Facts from X_eTaL-libraries 1f4cb9d (libs/*/docs/README.md),
     demo-linear-algebra dffb297 (catalog/lessons.tsv), X_eTaL-tensors 84ad20f, X_eTaL-manifolds b0c6343, X_eTaL-ML
     9e41b79, X_eTaL-demos e3a0fb3 (eigencube). The math block was rendered with bin/xetal render and run against
     X_eTaL-libraries (XETAL_PATH = libs/*/src): every ⍝ result checked. Eigencube upstream is a third party's Python
     solver: not named. The plan's "Eigencube and X_eTaL lines run for 2D transforms" is not found in any repo yet;
     the post says only what the eigencube page does. Which X_eTaL page pairs with which LA lesson is my guess from the plan row; check it against the preview. Date: Mike, 2026-12-12, "scheduled for tomorrow" (12/13). Before publishing:
     video_url, video_title (verbatim, from title.txt), the resource box, Mike's go. -->

<img src="{{ '/assets/images/posts/block-linear-algebra.webp' | relative_url }}" class="post-marker" alt="Black line art: arrows fanning out from centers, grids bent into curves and boxes seen in perspective, like vectors and transformed planes" style="width: 205px;">

The December 13th episode of my video series on array programming is about math. First the math libraries: a polynomial written the way you write it in math, an equation written as a paper prints it, matrices, shapes and graphs. Then a linear algebra path for machine learning, from the dot product to LoRA and attention <mark>TODO (remove? also in the abstract)</mark>, each step with an X_eTaL page you can run.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | TODO: the video's title and link |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Try X_eTaL** | [In your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **Live pages** | [libraries](https://softwarewrighter.github.io/X_eTaL-libraries/), [tensors](https://softwarewrighter.github.io/X_eTaL-tensors/play/), [sphere-hello](https://softwarewrighter.github.io/X_eTaL-manifolds/sphere-hello/), [Eigencube](https://softwarewrighter.github.io/X_eTaL-demos/eigencube/), [attention](https://softwarewrighter.github.io/X_eTaL-ML/attention/) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video), [X_eTaL-libraries](https://github.com/softwarewrighter/X_eTaL-libraries), [X_eTaL-tensors](https://github.com/softwarewrighter/X_eTaL-tensors), [X_eTaL-manifolds](https://github.com/softwarewrighter/X_eTaL-manifolds), [X_eTaL-demos](https://github.com/softwarewrighter/X_eTaL-demos), [X_eTaL-ML](https://github.com/softwarewrighter/X_eTaL-ML) |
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
<figcaption>The live demo, running these lines: the macro call is drawn as typeset math, and a line printed between <code>$$</code> is drawn as an equation.</figcaption>
</figure>

Two of the libraries are macro libraries, and they are the surprise. `p_oly<` reads a polynomial written the way you write it in math, when the program is compiled, and puts its coefficients in its place. `e_q<` reads an equation as a paper prints it, sums and subscripts and all, and turns it into the array computation; `b_oth<` also gives its LaTeX. In the [live demo](https://softwarewrighter.github.io/X_eTaL-libraries/#Equations/cnn), the call is drawn as typeset math.

```xetal
"pl:" u̲se< "Polynomials"
"e:" u̲se< "Equations"
"ge:" u̲se< "Geometry"
"g:" u̲se< "Graphs"
p ← @ ᵖˡp̲oly< "3x^2 - 2x + 1"
p                                        ⍝ 3.0 -2.0 1.0
p ᵖˡa̲t 0 1 2                             ⍝ 1.0 2.0 9.0
ᵖˡr̲oots 1 -6 11 -6                       ⍝ 1.0 2.0 3.0
W ← 2 3 r̲eshape 1 2 3 4 5 6
x ← 1 2 3
b ← 2 3
"z[i] | 2" ᵉe̲q< "(sum j:=0..2 | W[i,j] * x[j]) + b[i]"   ⍝ 16 35
tri ← 2 3 r̲eshape 0 4 0  0 0 3
ᵍᵉa̲rea tri                               ⍝ 6.0
m ← 5 ᵍa̲djacency 2 4 r̲eshape 1 2 3 3 2 3 1 4
ᵍc̲omponents m                            ⍝ 1 1 1 1 2
```

p(x) = 3x² − 2x + 1 gives 1, 2 and 9 at 0, 1 and 2. The roots of x³ − 6x² + 11x − 6 are 1, 2 and 3. The equation is one dense layer, z = Wx + b, written with its sum. The triangle with corners (0,0), (4,0) and (0,3) has area 6. And in the five-node graph, nodes 1 to 4 are connected and node 5 stands alone.

## A linear algebra path for machine learning
{: .pos-center}

The second half follows a path through linear algebra toward machine learning. Each step has an X_eTaL page you can run:

| Step | What it teaches | In X_eTaL |
|---|---|---|
| The dot product | multiply matching parts and add: the sign tells aligned, right-angle and opposed vectors apart (logits, embedding scores) | [sphere-hello](https://softwarewrighter.github.io/X_eTaL-manifolds/sphere-hello/) |
| Length and distance | the norm is the square root of a vector's dot with itself; normalizing divides by it | sphere-hello |
| Matrices are transformations | column j is where basis vector j lands; a matrix turns the whole space | [Eigencube](https://softwarewrighter.github.io/X_eTaL-demos/eigencube/) |
| Matrix multiplication | each output cell is one row-column dot product (a dense layer) | [X_eTaL-tensors](https://softwarewrighter.github.io/X_eTaL-tensors/play/) |
| Composition and transpose | A(Bx) = (AB)x, order matters, and transpose reverses a product's order | X_eTaL-tensors |
| LoRA <mark>TODO (remove?)</mark> | a frozen matrix plus a low-rank product: few numbers to train | X_eTaL-tensors |
| Attention <mark>TODO (remove?)</mark> | score queries against keys, softmax each row, mix the values | [the attention microscope](https://softwarewrighter.github.io/X_eTaL-ML/attention/) |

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

[Eigencube](https://softwarewrighter.github.io/X_eTaL-demos/eigencube/) solves a Rubik's cube with linear algebra, ported from a small open-source Python solver. Each of the 26 cubelets is a point with coordinates of −1, 0 or 1, and carries a rotation matrix. A turn picks the cubelets on the turning side with a dot product and multiplies their matrices by one rotation. In X_eTaL a batch of cubes is one array, so every turn of every cube in a search is two matrix products. Turn the faces, scramble, solve, and step through the solution.

## Tensors
{: .pos-center}

<figure class="zoomable" style="float: right; width: 34%; margin: 0.2em 0 0.8em 1.5em;">
<img src="{{ '/assets/images/posts/xetal-math-forma-tensor-rank3.webp' | relative_url }}" alt="A rank-3 tensor of shape 2 3 4 as a 3D model in four views (front, right, top, isometric): two layers of 3 by 4 colored blocks, labeled shape 2 3 4, rank 3, 24 elements, strides 12 4 1, with each axis drawn as an arrow">
<figcaption>A rank-3 tensor, shape 2 3 4, strides 12 4 1, as a 3D model: X_eTaL works out the blocks, and Forma builds them. <a href="https://softwarewrighter.github.io/try-forma/xetal.html#tensor_rank3">See it live, with its program</a>.</figcaption>
</figure>

[X_eTaL-tensors](https://softwarewrighter.github.io/X_eTaL-tensors/) are tensors in the machine learning sense, with no new type. Dot, outer, matrix product, einsum and tensordot are one idea: multiply along paired axes and sum them away. A tensor is one flat row of numbers with a stride for each axis, so a transpose moves no data, only the strides; the [tensor playground](https://softwarewrighter.github.io/X_eTaL-tensors/play/#playground) shows it. And in try-forma, [tensors are built as blocks](https://softwarewrighter.github.io/try-forma/xetal.html#g-tensors), as 3D models: a rank-3 tensor, its layouts under reshape and transpose, and a matrix product.

<mark>TODO (remove?)</mark> LoRA: a frozen 4096 × 4096 matrix has 16,777,216 numbers, and at rank 16 the update trains 131,072 of them, under 1%.

<mark>TODO (remove?)</mark> [The attention microscope](https://softwarewrighter.github.io/X_eTaL-ML/attention/): one head of attention. Every word's query meets every word's key in one matrix product, softmax turns each row into weights, and each word's output is the weighted mix. Type a sentence, turn the causal mask on and off, and click a word. The scores are one line:

```xetal
(Q '+ '× i̲nner o̲\ K) ÷ 2.0 ^ 0.5
```

| Repository | What it holds |
|---|---|
| [X_eTaL-libraries](https://github.com/softwarewrighter/X_eTaL-libraries) | the math libraries, and the rest |
| [X_eTaL-tensors](https://github.com/softwarewrighter/X_eTaL-tensors) | contraction, strides, LoRA, transformer tensors |
| [X_eTaL-manifolds](https://github.com/softwarewrighter/X_eTaL-manifolds) | the geometry of machine learning, from sphere-hello up |
| [X_eTaL-demos](https://github.com/softwarewrighter/X_eTaL-demos) | Eigencube, and the other demonstrations |
| [X_eTaL-ML](https://github.com/softwarewrighter/X_eTaL-ML) | the attention microscope, and models you can watch <mark>TODO (remove?)</mark> |

## In short

Math in X_eTaL reads the way it is written: a polynomial as you write it, an equation as a paper prints it, and the linear algebra under machine learning as a few array operations, each on a page you can run.

Next time: flow-based programming and microservices.
