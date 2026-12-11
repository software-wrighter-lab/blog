---
layout: post
title: "Array Languages #34: Why X_eTaL, to Study Machine Learning"
categories: [programming-languages, array-languages, video]
tags: [array-languages, xetal, x-etal, machine-learning, neural-networks, attention, softmax, mixture-of-experts, fine-tuning, lora, manifolds, interpretability, circuits, self-improvement, gpu, fpga, video, teaching]
keywords: "X_eTaL machine learning, X_eTaL-ML, dense layer, softmax, attention, pipelines, net macro, cnn-digits, micro-gpt, muon-vs-adamw, moe-router, embedding explorer, diffusion, world model, arena, X_eTaL-fine-tuning, LoRA, lora-lab, X_eTaL-manifolds, manifold-tour, Plato's Key, X_eTaL-circuits, GPT-2 Small, induction heads, X_eTaL-RSI, tool synthesis, X_eTaL-RET, Representational Effective Theory, X_eTaL-WSP, weight-space programming, X_eTaL-gpu, X_eTaL-fpga, array languages video series"
abstract: "Thirty-fourth in the Array Languages series: the December 11th episode of the video series that teaches array programming with X_eTaL says why the language was made, to study and visualize machine learning. A layer, softmax and attention are a line each; small models run and train in your browser; and the research done with X_eTaL so far, each with a page you can open: fine-tuning, manifolds, circuits in GPT-2 Small, self-improvement, a few numbers for a whole model, and the same programs on a graphics card and in hardware."
series: "Array Languages"
series_part: 34
video_url: "https://www.youtube.com/watch?v=eS9DqAVtQYE"
video_title: "Why X_eTaL: Machine Learning You Can Watch: Array Languages #14"
date: 2026-12-11 00:15:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
  - url: "https://github.com/softwarewrighter/X_eTaL-ML"
    title: "X_eTaL-ML"
  - url: "https://github.com/softwarewrighter/X_eTaL-WSP"
    title: "X_eTaL-WSP"
---

<!-- DRAFT (2026-12-11), Mike: "start a new draft for another video, see -video repo for new outline"; then "this is
     actually planned for today (video and blog post)". From X_eTaL-video's preview, lessons/al-14a-ml (uncommitted,
     2026-12-11): its scenes, narration and code; the outline is in docs/array-languages-video-series-plan.md (d54b81e,
     b59aa91). The code was rendered with bin/xetal render; the layer and softmax were run (16 27; 9 24 67); attention and
     LoRA need Q, K, V, A, B and are shown, not run, as in the video. Every live page is one the video records. X_eTaL-WSP
     re-checked 2026-12-11 (4cbfeb2, step 1 scaffold uncommitted): planned, no code. Paper authors not named (arXiv links
     only); the tiny GPT's original author not named. No episode numbers in prose. Lead image: Mike's
     block-machine-learning.jpg (Dropbox, 2026-12-11), also the video's title image. Before publishing: video_url,
     video_title (verbatim, from title.txt once written) and the resource box; re-check the preview for late changes. -->

<img src="{{ '/assets/images/posts/block-machine-learning.webp' | relative_url }}" class="post-marker no-invert" alt="An art deco poster: a tower of circuit boards and gears rises to a calm metal face, whose open head holds a smaller face, and another above it, under rays of light; small figures and cars at its foot" style="width: 205px;">

The December 11th episode of my video series on array programming answers a question the series has put off: why make X_eTaL at all? I wanted an array language for studying and visualizing machine learning. This episode shows that machine learning is mostly array algebra, then shows small models you can watch, and the research done with X_eTaL so far, each with a page you can open in your browser.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Why X_eTaL: Machine Learning You Can Watch: Array Languages #14](https://www.youtube.com/watch?v=eS9DqAVtQYE)<br>[![Video](https://img.youtube.com/vi/eS9DqAVtQYE/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=eS9DqAVtQYE) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Try X_eTaL** | [In your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **The research** | [X_eTaL-ML](https://softwarewrighter.github.io/X_eTaL-ML/), [fine-tuning](https://softwarewrighter.github.io/X_eTaL-fine-tuning/), [manifolds](https://softwarewrighter.github.io/X_eTaL-manifolds/), [circuits](https://softwarewrighter.github.io/X_eTaL-circuits/), [RSI](https://softwarewrighter.github.io/X_eTaL-RSI/), [RET](https://softwarewrighter.github.io/X_eTaL-RET/), [WSP](https://github.com/softwarewrighter/X_eTaL-WSP) (just starting), [GPU](https://softwarewrighter.github.io/X_eTaL-gpu/), [FPGA](https://hardwarewrighter.github.io/X_eTaL-fpga/) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video), [X_eTaL-ML](https://github.com/softwarewrighter/X_eTaL-ML) |
| **Related posts** | [Read and Understand It](/2026/12/10/array-languages-xetal-video-read/), [Why I Use #9: X_eTaL](/2026/12/04/why-i-use-xetal/), [X_eTaL-ML, Where the Machine Learning Is](/2026/10/11/array-languages-xetal-ml/), [Deep Learning: every post](/series/#deep-learning) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Why X_eTaL

X_eTaL is my second attempt at an array language for machine learning. The first, [sw-MLPL](https://github.com/sw-ml-study/sw-mlpl), had its machine learning bundled in, and that does not scale. X_eTaL is inherently extensible, in three ways:

- **Libraries** add functions, such as softmax and attention; the machine learning is in libraries.
- **Macros** add notation, so a whole network can be one short line.
- **Extensions** add fast code, written in Rust.

## Machine learning is array algebra

One layer of a network is a table of weights and an input. Multiply each row by the input and add it up, then add a bias. That is a whole layer, in one line:

```xetal
W ← 2 3 r̲eshape 1 0 1 0 1 1
x ← 2 3 4
(W '+ '× i̲nner x) + 10 20      ⍝ 16 27
```

Softmax turns scores into shares: the exponential of each score, divided by the total. As percentages:

```xetal
s ← 1.0 2.0 3.0
p ← (e̲xp s) ÷ '+ r̲/ e̲xp s
f̲loor 0.5 + 100 × p            ⍝ 9 24 67
```

Attention, the heart of a language model, is two products and a softmax. Each word has a query, a key and a value. The first product scores each query against each key, softmax turns the scores into shares, and the second product mixes the values by those shares:

```xetal
scores ← Q '+ '× i̲nner o̲\ K
shares ← ᵘs̲oftmax scores
shares '+ '× i̲nner V
⍝ or, in one line:
(ᵘs̲oftmax Q '+ '× i̲nner o̲\ K) '+ '× i̲nner V
```

The [attention page](https://softwarewrighter.github.io/X_eTaL-ML/attention/) shows it working: in "The animal did not cross the street, because it was tired", what was tired? Attention points to the animal. Change the last word to *wide*, and it points to the street.

[Pipelines](https://softwarewrighter.github.io/X_eTaL-ML/pipelines/) writes attention as a paper does, in equations: each row is one equation, and its result flows into the next. Pick a row to see what it makes, as numbers and as blocks you can turn. The math you see is the program that runs.

In most frameworks all of that is hidden inside layers. Here you see each step, and every array it makes. And the [net macro](https://softwarewrighter.github.io/X_eTaL-ML/net-macro/) writes a network in one line, shows the ordinary code it turns into, and trains it on the page.

## Small models, to watch

All of these are [X_eTaL-ML](https://softwarewrighter.github.io/X_eTaL-ML/) pages, and they run in your browser:

- **[A digit reader](https://softwarewrighter.github.io/X_eTaL-ML/cnn-digits/).** Eight small filters look over a handwritten digit, each finding something different, like an edge. Pooling makes the pictures smaller; then a layer and softmax, the two lines above. The longest bar is the answer.
- **[A tiny GPT](https://softwarewrighter.github.io/X_eTaL-ML/micro-gpt/).** About four thousand weights (the big ones have billions), trained on thirty-two thousand baby names. Give it two letters and it invents ten names; below, the likeliest next letters at each step, and where each attention head looked.
- **[Training, live](https://softwarewrighter.github.io/X_eTaL-ML/muon-vs-adamw/).** A digit network trained three ways from the same start: AdamW, Muon on the hidden matrices, and Muon on everything. All three get the loss down to almost nothing. Which is best on digits it has never seen? Over several runs, none of them: the differences are too small to count, and the page says so.
- **[A mixture of experts](https://softwarewrighter.github.io/X_eTaL-ML/moe-router/).** Sixteen experts, and each word is sent to two of them: *red* to the color experts, *park* to the place experts. Type your own sentence. The earlier work on tiny mixtures of experts, [moe-microscope](https://sw-ml-study.github.io/moe-microscope/), was written in sw-MLPL ([Saw #11](/2026/09/13/saw-building-a-tiny-mixture-of-experts/)).
- **[Words as points](https://softwarewrighter.github.io/X_eTaL-ML/embedding-explorer/).** Seventy words, placed only by which words they appear near; the animals gather together, and so do the foods, the colors and the places.
- **[Pictures from noise](https://softwarewrighter.github.io/X_eTaL-ML/diffusion/).** Each row starts as random dots and becomes a shape in ten steps, much as big image makers work.
- **[A model that dreams](https://softwarewrighter.github.io/X_eTaL-ML/world-model/).** A network watched a ball bounce in a box; now it predicts the next picture from its own last guess, over and over. The real ball is in gray, the dream in orange.
- **[The arena](https://softwarewrighter.github.io/X_eTaL-ML/arena/).** Two networks, each trained the way you pick (here in the style of BERT against LLaMA), race to tell three spiral arms apart, with a scoreboard below. It is a race, not a verdict: change the rules and go again.

## Research, made visible

**Fine-tuning** changes a model that is already trained. LoRA leaves the big table of weights as it is and trains two thin tables beside it:

```xetal
W '+ '× i̲nner x                   ⍝ the layer
s × B '+ '× i̲nner A '+ '× i̲nner x  ⍝ the correction, from two thin tables
```

[lora-lab](https://softwarewrighter.github.io/X_eTaL-fine-tuning/lora-lab/) works it out one stage at a time, number by number. How thin the tables are is the rank: at rank two they hold thirty-two numbers beside the big table's sixty-four, and at rank four just as many, so on a layer this small there is nothing to save. On a large one it can be under one percent. It is one of the lessons in [X_eTaL-fine-tuning](https://softwarewrighter.github.io/X_eTaL-fine-tuning/).

**Manifolds.** To a model, a word or a picture is a point in space, and those points often lie on something curved. [manifold-tour](https://softwarewrighter.github.io/X_eTaL-manifolds/manifold-tour/) takes a sphere: between two far points, the straight line cuts through the inside, and the way along the surface is almost seventy percent longer. Which distance should a model use? In [Plato's Key](https://softwarewrighter.github.io/X_eTaL-manifolds/platos-key/?part=2), two small networks learn the same facts apart; one is damaged and forgets some; can the other lend its memory? Some facts came back, but a harder test said no: it worked only when the answers had been seen already. A negative result is kept too.

**Circuits.** [GPT-2 Small](https://softwarewrighter.github.io/X_eTaL-circuits/map.html) has twelve layers of twelve attention heads. Give it a list of words, then the same list again, and some heads look back and copy what came next last time. Heads that do one job together are a circuit; to find one, switch a head off or swap its input, and see what breaks. Attention shows where a model looks; a circuit shows what it needs. [Deep Learning #1](/2026/11/27/deep-learning-xetal-circuits/) covers [X_eTaL-circuits](https://softwarewrighter.github.io/X_eTaL-circuits/).

**Self-improvement.** In [tool synthesis](https://softwarewrighter.github.io/X_eTaL-RSI/01-tool-synthesis/), an agent sees that it keeps doing the same steps and builds itself a tool; the model inside never changes. With tools the same kind of work costs half as much, and hints in the prompt help less. Then the work changes, the old tools no longer fit, and both cost more than doing nothing. The page is a simulation, and says so. [Deep Learning #3](/2026/12/10/deep-learning-xetal-rsi/) covers [X_eTaL-RSI](https://softwarewrighter.github.io/X_eTaL-RSI/).

**A few numbers for a whole model.** A gas is billions of molecules, yet temperature and pressure describe it. Does a language model have numbers like that? Representational Effective Theory ([arXiv 2605.09294](https://arxiv.org/abs/2605.09294)) says it may. In the [RET explorer](https://softwarewrighter.github.io/X_eTaL-RET/explore/), a model reads a story of three scenes. All 768 numbers it holds for each word blur the scenes; boiled down to 128, the three scenes stand out, as the paper found. On a simulated gas, though, it did not find the temperature, and that is kept too.

**Just starting.** [X_eTaL-WSP](https://github.com/softwarewrighter/X_eTaL-WSP), weight-space programming, will repair a network by working out its new weights directly, instead of training it again, following a recent paper ([arXiv 2611.34612](https://arxiv.org/abs/2611.34612)). It is a plan, with no code yet.

## One language, three machines

X_eTaL runs on an ordinary computer. [X_eTaL-gpu](https://softwarewrighter.github.io/X_eTaL-gpu/) turns the same program into code for a graphics card: on an M1 Max, a 512 by 512 matrix product ran 31 times faster. [X_eTaL-fpga](https://hardwarewrighter.github.io/X_eTaL-fpga/) turns it into hardware, on a small programmable chip; its first machine is the HEX1000 [calculator](https://hardwarewrighter.github.io/X_eTaL-fpga/calc/). [Array Languages #7](/2026/10/13/array-languages-xetal-gpu/) and [#8](/2026/10/14/array-languages-xetal-fpga/) cover both.

| Repository | What it explores |
|---|---|
| [X_eTaL-ML](https://github.com/softwarewrighter/X_eTaL-ML) | models that run and train in your browser |
| [X_eTaL-tensors](https://github.com/softwarewrighter/X_eTaL-tensors) | tensors, the arrays of machine learning |
| [X_eTaL-fine-tuning](https://github.com/softwarewrighter/X_eTaL-fine-tuning) | changing a trained model |
| [X_eTaL-manifolds](https://github.com/softwarewrighter/X_eTaL-manifolds) | the geometry of learning |
| [X_eTaL-circuits](https://github.com/softwarewrighter/X_eTaL-circuits) | which parts of GPT-2 do what |
| [X_eTaL-RSI](https://github.com/softwarewrighter/X_eTaL-RSI) | systems that improve themselves |
| [X_eTaL-RET](https://github.com/softwarewrighter/X_eTaL-RET) | a few numbers for a whole model |
| [X_eTaL-WSP](https://github.com/softwarewrighter/X_eTaL-WSP) | new weights, worked out directly (fast on CPU, no GPU needed) |
| [X_eTaL-gpu](https://github.com/softwarewrighter/X_eTaL-gpu) | running xtl code faster on a graphics card |

## So, why X_eTaL

To study machine learning by seeing every array, and to show it in pages you can run yourself. When it needs something new, I add a library.

Next time: demonstrations, games and extensions. Future episodes cover math, flow-based programming, microservices and graphics.

Before the next episode, the exercise: open the [tiny GPT](https://softwarewrighter.github.io/X_eTaL-ML/micro-gpt/), turn the temperature up, then down, and see what happens to the names.
