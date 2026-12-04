---
layout: post
title: "Why I Use #9: X_eTaL, for Machine Learning, Graphics, Games and Hardware"
categories: [languages, array-languages]
tags: [why-i-use, xetal, array-languages, apl, machine-learning, deep-learning, graphics, games, fpga, gpu, rust, coding-agents]
keywords: "why I use X_eTaL, array language for machine learning, APL for deep learning, typed array language, array programming graphics, array language games, array language FPGA, array language GPU, X_eTaL WebAssembly, building a programming language with coding agents"
abstract: "Ninth in the series on the tools I reach for: X_eTaL, the array language I started building in Rust in September 2026, and why it is now what I use for machine learning, deep learning papers, graphics, games and hardware. A model written in it is the program you can read: a dense layer is an inner product and an addition, and every intermediate array can be shown. One program runs at the command line, in the browser, on a GPU or as an FPGA circuit. I use it to dogfood the language: implementing papers finds its bugs and missing features, which go into libraries, macros and extensions rather than the core when they can. Its types turn many mistakes into errors before anything runs. And the costs I might have expected have not appeared: it performs well, coding agents write it easily, and it is easy to extend."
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
  - url: "https://github.com/softwarewrighter/X_eTaL-demos"
    title: "X_eTaL-demos"
  - url: "https://github.com/softwarewrighter/X_eTaL-games"
    title: "X_eTaL-games"
  - url: "https://github.com/softwarewrighter/X_eTaL-gpu"
    title: "X_eTaL-gpu"
  - url: "https://github.com/hardwarewrighter/X_eTaL-fpga"
    title: "X_eTaL-fpga"
  - url: "https://github.com/softwarewrighter/X_eTaL-idiom-finder"
    title: "X_eTaL-idiom-finder"
---

<!-- DRAFT (2026-12-02), Mike asked: "in the Why I Use series, do I ever explain why I use X_eTaL itself (like for all the
     machine learning, deep learning, graphics, games, etc.)?" Answer: no (#1 to #8 mention it only in passing; the language's
     own "why" is in Array Languages #1, #5, #16, #17, #21). Then: "yes, draft Why I Use #9: X_eTaL".
     Sources: Mike's own published words only for his reasons (APL on a 2741, thinking in arrays: AL #21; "when I want to demo
     a concept ... one of my array languages": Why I Use #1/#2; the README's question: AL #1; page faults: AL #16; audiences incl.
     AI coding agents: AL #1); repo facts from the published posts linked in each section. X_eTaL's first commit 2026-09-27
     (git log); 1298 commits on 2026-12-02. Softmax snippet run with X_eTaL target/release/xetal (2026-11-29 build): both lines
     0.0900 0.2447 0.6652; rendered by xetal render. No speed figures beyond what published posts say.
     Mike (2026-12-02) supplied: dogfooding (section), why he started it (sw-MLPL, Rust-like ecosystem, Haskell typing), "what costs?" (section), the closing; his words lightly edited.
     Date: 2026-12-04 (a Friday; no series owns Fridays) is a placeholder, not planned with you. Lead image: Mike's block-fly-dogfood.jpg (2026-12-02), color, no-invert. Graphics gutter: Mike's screenshot (2026-12-02 1.53.08 PM) of sw-fun/evolving-game, the castle walk, footer cropped. FPGA aside: Mike's block-wire-fpga-green-bg.jpg, green keyed out, inline-left. Debugger (X_eTaL docs/debugging.md; steps 177-182, 2026-11-15 to 11-28) and explorer (plan.md Saga 45; explore-core aa03d350, 2026-12-02; its inspiration, a third party's video, not named) sections and the AoC link (X_eTaL-demos 654b63d, command line only, after a third party's TinyAPL solutions, not named) (2026-12-03 Mike: do not name the third parties; decide tomorrow if/when to publish) at Mike's request 2026-12-02; debugger gutter: Mike's screenshot 2.16.28 PM. Explorer: all four Saga 45 steps done 2026-12-02 (tree 37f18323, web 4c4e027b, tui 4821220e); gutter: Mike's screenshot 3.31.09 PM (xetal explore). -->

<img src="{{ '/assets/images/posts/block-fly-dogfood.webp' | relative_url }}" class="post-marker no-invert" alt="A comic-book print: a dog in goggles flies a red biplane under a banner, Fly your own airline!, and below, a dog chef serves dog biscuits under a banner, Eat your own dogfood!" style="width: 205px;">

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
| **Latest demo** | [Advent of Code 2026, days 1 and 2](https://github.com/softwarewrighter/X_eTaL-demos/tree/main/demos/advent-2026) |
| **Tools** | [Debugging X_eTaL programs](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/debugging.md), [X_eTaL Idiom Finder](https://github.com/softwarewrighter/X_eTaL-idiom-finder), in development |
| **Hardware** | [X_eTaL-gpu](https://github.com/softwarewrighter/X_eTaL-gpu), [X_eTaL-fpga](https://github.com/hardwarewrighter/X_eTaL-fpga) |
| **The series** | [Why I Use: every post](/series/#why-i-use) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Why an array language, and why my own

I learned APL on a 2741 decades ago, and thinking in arrays has shaped how I program ever since, even in languages that don't have arrays. X_eTaL's README asks the question in one sentence: *what would APL look like if it were designed today for composition, readability, tooling, and machine learning?* It is typed in plain ASCII on an ordinary keyboard and drawn as notation, it infers static types, and it borrows on purpose from APL, BQN and J, Haskell and Rust ([Array Languages #1](/2026/10/07/array-languages-xetal/) has the details).

I started X_eTaL because I wanted a simpler language than my earlier attempt, [sw-MLPL](https://github.com/sw-ml-study/sw-mlpl), which has machine-learning features baked into the language ([Machine Learning #9](/2026/09/10/ml-cnn-from-equations-mlpl/) shows one). In X_eTaL they live in libraries and extensions instead. I envisioned a Rust-inspired macro facility, tooling, and library ecosystem applied to an APL-inspired language, with Haskell-inspired static typing and a functional-programming orientation that other array languages generally lack.

I already preferred [Rust](/2026/10/28/why-i-use-rust/) over Python, but Rust is a much larger language than X_eTaL. I think I have demonstrated that X_eTaL is small yet powerful.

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
{: .pos-right}

<div class="aside-box outdent-left" markdown="1">

<img src="{{ '/assets/images/posts/why-xetal-fpga-wireframe.webp' | relative_url }}" class="inline-left no-invert" alt="A Sipeed Tang FPGA board drawn as a glowing blue wireframe, its header pins along the top edge" style="width: 140px; margin-top: 0.3em;">
**What's an FPGA?** A field-programmable gate array is a chip of logic blocks, memory and wiring whose connections are set by loading a configuration file, called a bitstream, rather than fixed at the factory. Load a different bitstream and the same chip becomes a different circuit: an adder tree, a small processor, or a calculator. It sits between software, which runs one instruction after another, and a custom chip, which cannot be changed.

</div>

An array operation already says what can happen in parallel, so the same X_eTaL program can be run in very different ways:

- **At the command line,** by X_eTaL's own evaluator, written in Rust.
- **In the browser,** compiled to WebAssembly, which is how the live X_eTaL demos linked from this blog run, with no server.
- **On a GPU,** through [X_eTaL-gpu](/2026/10/13/array-languages-xetal-gpu/)'s OpenCL path, or [through Mojo on Metal and CUDA](/2026/10/16/array-languages-xetal-mojo-metal/). The [ray tracer](/2026/11/07/array-languages-xetal-ray-tracer/) runs the same source on the CPU and the GPU.
- **As a circuit,** in [X_eTaL-fpga](/2026/10/14/array-languages-xetal-fpga/), where `c ← a + b` on eight numbers becomes eight adders, and a 4-bit calculator machine runs on a Tang Nano FPGA board.

The point is not speed but the concept: one typed program, realized as time, as threads or as space, with the same answer.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Graphics and games are arrays too

<figure class="zoomable outdent-right" style="width: 330px;">
<img src="{{ '/assets/images/posts/why-xetal-evolving-game-castle.webp' | relative_url }}" class="no-invert" alt="A first-person view down a narrow street of half-timbered houses toward a castle tower, in a browser page titled Evolving Game: The castle">
<figcaption style="font-size: 0.85em;"><a href="https://sw-fun.github.io/evolving-game/">Evolving Game</a>, castle-siege games written in X_eTaL: walking the streets to the keep. Click to enlarge.</figcaption>
</figure>

A screen is an array of pixels, a scene is arrays of positions, sizes and colors, and many game rules are a single array operation. [X_eTaL-games](/2026/10/12/array-languages-xetal-games/) is built that way: each game illustrates an array idea and happens to be playable, from a vector moved by one expression to an entity-component system as one matrix. A [voxel world](/2026/10/09/voxels-3d-worlds-array-languages/) finds the faces worth drawing by rotating a chunk of blocks six ways and comparing. X_eTaL [drives Blender](/2026/10/15/array-languages-xetal-blender/) by working out a scene as arrays, and it draws the slides of [the video series](/2026/11/22/array-languages-xetal-video-why/) that teaches it.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Dogfooding

<img src="{{ '/assets/images/posts/why-xetal-dogfood-bowl.webp' | relative_url }}" class="no-invert" alt="a terrier beside a red bowl heaped with dog food" style="float: left; width: 80px; margin: 0.2em 0.9em 0.3em 0;">One reason I use X_eTaL is dogfooding. By implementing papers in it, I discover bugs and missing features, and I can analyze how best to support more use cases. One example: the Sage bird, a combinator for recursion, needed lazy arguments to stop, so X_eTaL gained [laziness, only where asked for](/2026/10/22/array-languages-xetal-language-history/#laziness). Small puzzles exercise it too: the latest demo, [Advent of Code 2026](https://github.com/softwarewrighter/X_eTaL-demos/tree/main/demos/advent-2026), solves the first two days, each part one expression over the whole input, after a set of published TinyAPL solutions.

Not every use case warrants adding a feature to the base language, like a new data type. When possible, I prefer to add to a library, a macro, or a dynamic library (usually in Rust, but not limited to that). [Array Languages #16](/2026/10/22/array-languages-xetal-language-history/) calls these changes page faults: a program reaches for something missing, and the fix usually lands outside the core. Coding agents in the various repositories that use X_eTaL often ask for new language features, so I have to push back and suggest other ways to accomplish their goal.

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

<figure class="outdent-right" style="width: 115px;">
<img src="{{ '/assets/images/posts/why-xetal-gold-coins.webp' | relative_url }}" class="no-invert" alt="a tall stack of gold coins, with three more lying beside it">
</figure>

What costs? X_eTaL seems to achieve pretty high performance. Coding agents have no problem coding in it. And it is, in my opinion, easier to extend than other languages. Few people know it so far, but more and more people are being made aware of it, through [Discord](https://discord.com/invite/Ctzk5uHggZ), meetups and Zoom calls.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## A debugger that steps back
{: .pos-right}

<figure class="zoomable outdent-left" style="width: 300px;">
<img src="{{ '/assets/images/posts/why-xetal-terminal-debugger.webp' | relative_url }}" class="no-invert" alt="The terminal debugger stopped at line 8 of a small program, with breakpoints on lines 2 and 5, and panes for the stack, the variables, the watches, the breakpoints and the program's output">
<figcaption style="font-size: 0.85em;"><code>xetal debug</code> in a terminal: stopped at line 8, with the variables, watches and breakpoints beside the source. Click to enlarge.</figcaption>
</figure>

X_eTaL now has a debugger, finished in the last few weeks. Editors that speak the Debug Adapter Protocol drive it through `xetal dap`: VS Code, Emacs and Neovim. `xetal debug FILE` is the same debugger full screen in a terminal, and the live demo's Debug button opens it in the browser, on the file being edited.

It has what you would expect: breakpoints (with a condition or a hit count), the call stack, each scope's variables and watches, and an array viewer that draws an array as a grid, as slices, or in the browser as a block of cubes. And it travels back in time: Step Back goes to the statement before, Reverse Continue to the breakpoint hit before, and stepping forward again reaches the same states, without printing the program's output twice.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## An expression explorer, in development

<figure class="zoomable outdent-right" style="width: 300px;">
<img src="{{ '/assets/images/posts/why-xetal-expression-explorer.webp' | relative_url }}" class="no-invert" alt="xetal explore in a terminal: a function typed in ASCII beside its rendered form, the subexpression 10 times b highlighted in both, a focus pane, every subexpression listed with its value, and the program's output">
<figcaption style="font-size: 0.85em;"><code>xetal explore</code> in a terminal: the cursor's subexpression marked in the typed and rendered text, and every part's value below. Click to enlarge.</figcaption>
</figure>

A debugger steps through a program statement by statement. In an array language a single line can do a great deal, so the next tool works inside one expression: the expression explorer. Its first version landed on December 2, in the live demo as an Explore mode and in the terminal as `xetal explore`, and it is still being developed.

You type in ASCII and see it rendered, and it runs again shortly after you stop typing, within a step budget, so a long loop cannot freeze it; if the new text fails, the last good result stays beside the error. Point at any part of an expression, with the mouse in the browser or the cursor in the terminal, to see its value, its type and how many times it ran; or choose a value to go to the expression that made it. A tree view, shown or hidden by a toggle, draws the expression as a tree with each node's value, and a train is drawn by its shape (a fork, an atop, a hook).

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Closing

I'm pretty happy with the progress I've made along many fronts with X_eTaL, and I continue to work on its tooling and on dogfooding. There are plenty of interesting areas to explore: typing, performance, debugging, dependency management and more. It is a fun project, and it has helped me learn more about AI tools, machine learning and deep learning. I am also working on an [X_eTaL Idiom Finder](https://github.com/softwarewrighter/X_eTaL-idiom-finder) web application. [Programming Language Tools #1](/2026/12/04/programming-language-tools-xetal/) covers X_eTaL's tools.
