---
layout: post
title: "Why I Use #9: X_eTaL, for Machine Learning, Graphics, Games and Hardware"
categories: [languages, array-languages]
tags: [why-i-use, xetal, array-languages, apl, machine-learning, deep-learning, graphics, games, fpga, gpu, rust, coding-agents]
keywords: "why I use X_eTaL, array language for machine learning, APL for deep learning, typed array language, array programming graphics, array language games, array language FPGA, array language GPU, X_eTaL WebAssembly, building a programming language with coding agents"
abstract: "Ninth in the series on the tools I reach for: X_eTaL, the array language I started building in Rust in September 2026, and why it is now what I use for machine learning, deep learning papers, graphics, games and hardware. A model written in it is the program you can read: a dense layer is an inner product and an addition, and every intermediate array can be shown. One program runs at the command line, in the browser, on a GPU or as an FPGA circuit. It grows from what my projects need, and its types turn many mistakes into errors before anything runs. What it costs, too: it is young, few people know it, and it is not the fastest way to train a model."
series: "Why I Use"
series_part: 9
date: 2026-12-04 00:15:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-ML"
    title: "X_eTaL-ML"
  - url: "https://github.com/softwarewrighter/X_eTaL-fine-tuning"
    title: "X_eTaL-fine-tuning"
  - url: "https://github.com/softwarewrighter/X_eTaL-games"
    title: "X_eTaL-games"
  - url: "https://github.com/softwarewrighter/X_eTaL-gpu"
    title: "X_eTaL-gpu"
  - url: "https://github.com/hardwarewrighter/X_eTaL-fpga"
    title: "X_eTaL-fpga"
---

<!-- DRAFT (2026-12-02), Mike asked: "in the Why I Use series, do I ever explain why I use X_eTaL itself (like for all the
     machine learning, deep learning, graphics, games, etc.)?" Answer: no (#1 to #8 mention it only in passing; the language's
     own "why" is in Array Languages #1, #5, #16, #17, #21). Then: "yes, draft Why I Use #9: X_eTaL".
     Sources: Mike's own published words only for his reasons (APL on a 2741, thinking in arrays: AL #21; "when I want to demo
     a concept ... one of my array languages": Why I Use #1/#2; the README's question: AL #1; page faults: AL #16; audiences incl.
     AI coding agents: AL #1); repo facts from the published posts linked in each section. X_eTaL's first commit 2026-09-27
     (git log); 1298 commits on 2026-12-02. Softmax snippet run with X_eTaL target/release/xetal (2026-11-29 build): both lines
     0.0900 0.2447 0.6652; rendered by xetal render. No speed figures beyond what published posts say.
     MIKE TODO: the bracketed [Mike: ...] paragraphs need your own reasons (why you started it in September; the closing).
     Date: 2026-12-04 (a Friday; no series owns Fridays) is a placeholder, not planned with you. Lead image: placeholder. -->

<img src="{{ '/assets/images/posts/placeholder-why-i-use-xetal.webp' | relative_url }}" class="post-marker no-invert" alt="" style="width: 205px;">

[The first post in this series](/2026/10/28/why-i-use-rust/) ended on a split: when I want to build something, I reach for Rust, and when I want to demo a concept, I reach for an interactive language: [APL, Lisp or Forth](/2026/10/29/why-i-use-apl-lisp-forth/), or one of my array languages. This post is about the array language, X_eTaL, which I have been building in Rust since September. It has become what I use for nearly everything I want to understand and show: machine learning, the deep learning papers I implement, graphics, games, and even hardware.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **X_eTaL** | [The language](https://github.com/softwarewrighter/X_eTaL), [try it in your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **The language, in posts** | [Array Languages #1](/2026/10/07/array-languages-xetal/), [#16, how it evolved](/2026/10/22/array-languages-xetal-language-history/) |
| **Machine learning** | [X_eTaL-ML](https://softwarewrighter.github.io/X_eTaL-ML/), [X_eTaL-fine-tuning](https://softwarewrighter.github.io/X_eTaL-fine-tuning/) |
| **Deep learning papers** | [Deep Learning: every post](/series/#deep-learning) |
| **Games** | [X_eTaL-games](https://github.com/softwarewrighter/X_eTaL-games) |
| **Hardware** | [X_eTaL-gpu](https://github.com/softwarewrighter/X_eTaL-gpu), [X_eTaL-fpga](https://github.com/hardwarewrighter/X_eTaL-fpga) |
| **The series** | [Why I Use: every post](/series/#why-i-use) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Why an array language, and why my own

I learned APL on a 2741 decades ago, and thinking in arrays has shaped how I program ever since, even in languages that don't have arrays. X_eTaL's README asks the question in one sentence: *what would APL look like if it were designed today for composition, readability, tooling, and machine learning?* It is typed in plain ASCII on an ordinary keyboard and drawn as notation, it infers static types, and it borrows on purpose from APL, BQN and J, Haskell and Rust ([Array Languages #1](/2026/10/07/array-languages-xetal/) has the details).

[Mike: why you started X_eTaL in September 2026, rather than staying with Dyalog APL, BQN or J, or with Python and NumPy for the machine learning. One or two paragraphs in your words.]

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## The model is the program

Most of what a machine-learning framework hides behind layers and modules is array algebra. A dense layer is an inner product and an addition. Softmax is an exponential, a sum and a division. Attention is two matrix products and a softmax. In X_eTaL each of those is a short expression over whole arrays, so the program is the model, and nothing sits between you and it:

```xetal
ᵘs̲oftmax ← { v →
  e ← e̲xp v − 'm̲ax r̲/ v
  e ÷ '+ r̲/ e
}
ᵘs̲oftmax 1.0 2.0 3.0           ⍝ 0.0900 0.2447 0.6652
W ← 2 3 r̲eshape 1.0 0.0 1.0 0.0 1.0 1.0
x ← 1.0 2.0
ᵘs̲oftmax x '+ '× i̲nner W       ⍝ 0.0900 0.2447 0.6652
```

That is why I use it for learning and teaching machine learning. [X_eTaL-ML](/2026/10/11/array-languages-xetal-ml/)'s demos show a model's weights and every intermediate array with its shape, in the browser. [X_eTaL-fine-tuning](https://softwarewrighter.github.io/X_eTaL-fine-tuning/)'s lessons hold to the rule that every number on a page comes from the X_eTaL program it shows. And when I implement a deep learning paper, as in [finding circuits in GPT-2 Small](/2026/11/27/deep-learning-xetal-circuits/) or the [four papers now in progress](/2026/12/02/deep-learning-papers-in-progress/), the method is written in X_eTaL first, where I can read it, before anything is made fast.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## One program, many machines

An array operation already says what can happen in parallel, so the same X_eTaL program can be run in very different ways:

- **At the command line,** by X_eTaL's own evaluator, written in Rust.
- **In the browser,** compiled to WebAssembly, which is how the live X_eTaL demos linked from this blog run, with no server.
- **On a GPU,** through [X_eTaL-gpu](/2026/10/13/array-languages-xetal-gpu/)'s OpenCL path, or [through Mojo on Metal and CUDA](/2026/10/16/array-languages-xetal-mojo-metal/). The [ray tracer](/2026/11/07/array-languages-xetal-ray-tracer/) runs the same source on the CPU and the GPU.
- **As a circuit,** in [X_eTaL-fpga](/2026/10/14/array-languages-xetal-fpga/), where `c ← a + b` on eight numbers becomes eight adders, and a 4-bit calculator machine runs on a Tang Nano board.

The point is not speed but the concept: one typed program, realized as time, as threads or as space, with the same answer.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Graphics and games are arrays too

A screen is an array of pixels, a scene is arrays of positions, sizes and colors, and many game rules are a single array operation. [X_eTaL-games](/2026/10/12/array-languages-xetal-games/) is built that way: each game illustrates an array idea and happens to be playable, from a vector moved by one expression to an entity-component system as one matrix. A [voxel world](/2026/10/09/voxels-3d-worlds-array-languages/) finds the faces worth drawing by rotating a chunk of blocks six ways and comparing. X_eTaL [drives Blender](/2026/10/15/array-languages-xetal-blender/) by working out a scene as arrays, and it draws the slides of [the video series](/2026/11/22/array-languages-xetal-video-why/) that teaches it.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## It grows from what I need

Because it is mine, X_eTaL changes when a real program needs it to, and not otherwise. [Array Languages #16](/2026/10/22/array-languages-xetal-language-history/) calls these changes page faults: a program reaches for something missing, and the fix goes into a library, a macro library or a native extension, and only rarely into the core. One example: the Sage bird, a combinator for recursion, needed lazy arguments to stop, so X_eTaL gained [laziness, only where asked for](/2026/10/22/array-languages-xetal-language-history/#laziness). The papers I implement work the same way: each one asks for functions, and those land in shared libraries that the next project can use.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Mistakes, caught early

A terse language makes it easy to write the wrong thing. X_eTaL's inferred types catch many of those before a program runs: in a model, a shape or type mistake in a layer is an error before the forward pass, not a wrong number after it. [Array Languages #14](/2026/10/20/array-languages-xetal-typing-errors/) follows the whole ladder, from the editor through macro expansion, types, lints and tests to run time.

That matters even more because X_eTaL has been built by [coding agents](/2026/11/02/why-i-use-coding-agents/) since its first week, and AI coding agents are one of the audiences its README names. Small, deterministic programs with typed interfaces and tests are work an agent can do well and I can check.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## What it costs

X_eTaL is young: its first commit was on September 27, 2026. Few people know it, so there is no Stack Overflow to search and no model that already knows it. It has no automatic differentiation, so the gradients in my experiments are written out by hand and checked against finite differences. And the evaluator is not the fastest way to train a model: when a run needs real speed, the heavy part goes to Rust or a GPU, and X_eTaL checks it and shows the result.

[Mike: whether those costs bother you, and when you still reach for Python, PyTorch or something else.]

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Closing

[Mike: a closing in your words, e.g. what using your own language daily has taught you.]
