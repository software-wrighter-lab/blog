---
layout: post
title: "Array Languages #34: Why X_eTaL, to Study Machine Learning"
categories: [programming-languages, array-languages, video]
tags: [array-languages, xetal, x-etal, machine-learning, neural-networks, attention, mixture-of-experts, fine-tuning, lora, manifolds, interpretability, circuits, self-improvement, gpu, fpga, video, teaching]
keywords: "X_eTaL machine learning, X_eTaL-ML, cnn-digits, micro-gpt, train-live, moe-router, mixture of experts, X_eTaL-fine-tuning, lora-lab, X_eTaL-manifolds, manifold-tour, X_eTaL-circuits, GPT-2 Small, induction heads, X_eTaL-RSI, tool synthesis, X_eTaL-RET, Representational Effective Theory, X_eTaL-WSP, weight-space programming, muon-vs-adamw, platos-key, X_eTaL-gpu, X_eTaL-fpga, array languages video series"
abstract: "Thirty-fourth in the Array Languages series: the episode of the video series that says why X_eTaL was made, to study and visualize machine learning, and shows the research done with it, each with a live page: networks that read a digit and train in front of you, a mixture of experts, fine-tuning, manifolds, circuits in GPT-2 Small, self-improvement, a few numbers that describe a whole model, weight-space programming as a plan, and the same programs on a GPU and as a circuit."
series: "Array Languages"
series_part: 34
date: 2026-12-13 00:15:00 -0800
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

<!-- DRAFT (2026-12-11), Mike: "start a new draft for another video, see -video repo for new outline". From X_eTaL-video
     d54b81e and b59aa91 (2026-12-11): docs/array-languages-video-series-plan.md, the machine learning episode's outline (13 scenes,
     about 14 min), "for the author's review"; step al-14a-script in progress, no script or recording yet. Every live page
     linked was taken from its repo's README (2026-12-11); the demo names were checked there. RET: the README says the
     explorer is live, as the outline now does. Paper authors not named (arXiv link only). No episode numbers in prose.
     Before publishing: the video's id, verbatim title and date (video_url, video_title, the resource box, the opening's
     date, this post's date; 12/13 is a placeholder); the scene 3 code from the episode's script, rendered with bin/xetal
     and run; re-read the script and update every scene to what the video says; Lead image: Mike's block-machine-learning.jpg (Dropbox, 2026-12-11). -->

<img src="{{ '/assets/images/posts/block-machine-learning.webp' | relative_url }}" class="post-marker no-invert" alt="An art deco poster: a tower of circuit boards and gears rises to a calm metal face, whose open head holds a smaller face, and another above it, under rays of light; small figures and cars at its foot" style="width: 205px;">

The December 13th episode of my video series on array programming answers a question the series has put off: why make X_eTaL at all? I wanted an array language for studying and visualizing machine learning. This episode says why, shows that machine learning is mostly array algebra, and then tours the research done with X_eTaL so far, each piece with a page you can open in your browser.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | TODO: the video's title and link |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Try X_eTaL** | [In your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **The research** | [X_eTaL-ML](https://softwarewrighter.github.io/X_eTaL-ML/), [fine-tuning](https://softwarewrighter.github.io/X_eTaL-fine-tuning/), [manifolds](https://softwarewrighter.github.io/X_eTaL-manifolds/), [circuits](https://softwarewrighter.github.io/X_eTaL-circuits/), [RSI](https://softwarewrighter.github.io/X_eTaL-RSI/), [RET](https://softwarewrighter.github.io/X_eTaL-RET/), [WSP](https://github.com/softwarewrighter/X_eTaL-WSP) (a plan), [GPU](https://softwarewrighter.github.io/X_eTaL-gpu/), [FPGA](https://hardwarewrighter.github.io/X_eTaL-fpga/) |
| **Code** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [X_eTaL-video](https://github.com/softwarewrighter/X_eTaL-video), [X_eTaL-ML](https://github.com/softwarewrighter/X_eTaL-ML) |
| **Related posts** | [Read and Understand It](/2026/12/10/array-languages-xetal-video-read/), [Why I Use #9: X_eTaL](/2026/12/04/why-i-use-xetal/), [X_eTaL-ML, Where the Machine Learning Is](/2026/10/11/array-languages-xetal-ml/), [Deep Learning: every post](/series/#deep-learning) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Why X_eTaL

X_eTaL is my second attempt at an array language for machine learning. The first, [sw-MLPL](https://github.com/sw-ml-study/sw-mlpl), had its machine learning built into the language: bundled, and that does not scale. X_eTaL is extensible instead. The language stays small, and the machine learning lives in libraries and extensions, so a new idea is a new library, not a new language.

## Machine learning is array algebra

A dense layer is a matrix product plus a bias. Softmax is an exponential divided by its sum. Attention is a few products and a softmax. Each fits on a line of X_eTaL, and the episode runs each one.

TODO: the episode's three lines (a dense layer, softmax, attention), from its script, rendered with `bin/xetal render` and run, each with its result.

## A network reads your digit

[cnn-digits](https://softwarewrighter.github.io/X_eTaL-ML/cnn-digits/): draw a digit, and a small convolutional network reads it in your browser, with every stage computed by X_eTaL: its filters, feature maps, pooling and probabilities. It is one of the [X_eTaL-ML](https://softwarewrighter.github.io/X_eTaL-ML/) demos, which train or run in your browser.

## A model trains in front of you

[micro-gpt](https://softwarewrighter.github.io/X_eTaL-ML/micro-gpt/) is a tiny GPT, trained on names, that invents new ones a letter at a time and shows each head's attention. [muon-vs-adamw](https://softwarewrighter.github.io/X_eTaL-ML/muon-vs-adamw/) trains one small network on digits three ways from the same weights, in your browser: with AdamW, with Muon on the hidden matrices, and with Muon on everything, and plots the loss of each against steps and time.

## A mixture of experts

[moe-router](https://softwarewrighter.github.io/X_eTaL-ML/moe-router/) sends each token to its top 2 of 16 experts; type your own sentence and see where its words go. The earlier work on tiny mixtures of experts, [moe-microscope](https://sw-ml-study.github.io/moe-microscope/), was written in sw-MLPL ([Saw #11](/2026/09/13/saw-building-a-tiny-mixture-of-experts/) covers it).

## Fine-tuning: change a few numbers

[X_eTaL-fine-tuning](https://softwarewrighter.github.io/X_eTaL-fine-tuning/) has lessons on adapting a trained model by changing only a few of its numbers. [lora-lab](https://softwarewrighter.github.io/X_eTaL-fine-tuning/lora-lab/) shows how LoRA works out its correction, number by number: one layer of 64 frozen numbers and an adapter of rank 1 to 8, every number in view.

## Manifolds: the shape of the space

[X_eTaL-manifolds](https://softwarewrighter.github.io/X_eTaL-manifolds/) looks at the shape of the space a model's numbers live in; [manifold-tour](https://softwarewrighter.github.io/X_eTaL-manifolds/manifold-tour/) draws five of them, from the circle and the sphere to the Swiss roll, each turning in your browser beside its flat view. [Plato's Key](https://softwarewrighter.github.io/X_eTaL-manifolds/platos-key/) asks whether one network's key for a fact is a turned copy of another's, so that memory can be carried between them.

## Circuits: what the model needs

[X_eTaL-circuits](https://softwarewrighter.github.io/X_eTaL-circuits/) finds which parts of GPT-2 Small a task needs, such as the induction heads that copy a pattern seen earlier, and draws the circuit on [the model map](https://softwarewrighter.github.io/X_eTaL-circuits/map.html). [Deep Learning #1](/2026/11/27/deep-learning-xetal-circuits/) covers it.

## Self-improvement: tools beat hints

[X_eTaL-RSI](https://softwarewrighter.github.io/X_eTaL-RSI/) runs experiments on systems that improve themselves. In [tool synthesis](https://softwarewrighter.github.io/X_eTaL-RSI/01-tool-synthesis/), repeated sequences of actions become tools, and tools do better than hints. The episode says so plainly: these runs are simulated. Next, the repository is working through the experiments of [Recursa](https://arxiv.org/abs/2611.04035), a system that refines what it knows. [Deep Learning #3](/2026/12/10/deep-learning-xetal-rsi/) covers the repository.

## RET: a few numbers for a whole model

[X_eTaL-RET](https://softwarewrighter.github.io/X_eTaL-RET/) follows a recent paper on Representational Effective Theory ([arXiv 2605.09294](https://arxiv.org/abs/2605.09294)): as temperature and pressure describe a gas of billions of molecules, a few dozen numbers describe what a language model is doing. Its [explorer](https://softwarewrighter.github.io/X_eTaL-RET/explore/) replays a model reading stories with scene changes, on X_eTaL's own engine in your browser, with each token colored by its phase.

## Weight-space programming, a plan

[X_eTaL-WSP](https://github.com/softwarewrighter/X_eTaL-WSP), begun this week, is a plan with no code yet: following a recent paper on forward weight-space programming ([arXiv 2611.34612](https://arxiv.org/abs/2611.34612)), it will repair or adapt a trained network by solving for its new weights in one step of linear algebra, with no backpropagation, then keep the change only if it does better on examples it has not seen.

## Faster and smaller: GPU and FPGA

The same programs run faster and smaller. [X_eTaL-gpu](https://softwarewrighter.github.io/X_eTaL-gpu/) runs X_eTaL on OpenCL and Metal: a 512 by 512 matrix product is 31 times faster on an M1 Max and 25 times faster on an RTX 5060 Ti, and X_eTaL-ML programs run on both. [X_eTaL-fpga](https://hardwarewrighter.github.io/X_eTaL-fpga/) turns X_eTaL into Verilog: the HEX1000 [calculator](https://hardwarewrighter.github.io/X_eTaL-fpga/calc/) runs on a Tang Nano 9K and in your browser, and a small mixture-of-experts vision transformer is planned. [Array Languages #7](/2026/10/13/array-languages-xetal-gpu/) and [#8](/2026/10/14/array-languages-xetal-fpga/) cover both.

## In short, and next time

TODO: closing, after the script.

Next time: what else you can do with X_eTaL: demonstrations, games and extensions.

TODO: the episode's exercise, from its script.
