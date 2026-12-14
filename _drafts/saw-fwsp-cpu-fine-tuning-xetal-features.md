---
layout: post
title: "Saw #23: Toward Fixing an LLM Without a GPU, a Week of X_eTaL Features, and Managing It All"
categories: [tools]
tags: [sharpen-the-saw, x-etal, xetal, array-languages, fine-tuning, weight-space-programming, fwsp, forward-only, linear-algebra, cpu, fault-injection, bit-flips, pruning, composition, checked-indexing, lint, bitwise, byte-type, upstream-asks, fonts, juliamono]
keywords: "Sharpen the Saw, Forward Weight-Space Programming, FWSP, weight-space programming, fine-tuning on a CPU, repair a neural network without backpropagation, closed-form weight edits, ridge regression, fault injection, bit flips, pruning, X_eTaL-WSP, X_eTaL features, t_hen, checked indexing, idiom lints, bitwise operations, Byte type, upstream asks, reasoning-from-scratch"
abstract: "Five saws this week. X_eTaL-WSP starts on Forward Weight-Space Programming, a recent paper's way of repairing a trained network by solving for its new weights directly, from a few forward passes and some linear algebra, with no backpropagation and no language model; at small scale it runs on an ordinary CPU. So far: the paper as a specification, a small model and a library of seeded damage. Beside it, X_eTaL-WSL, just started, plans to learn from the weights of many small networks at once: aligning, merging and sharing them, CPU only. And the language took a week of features, half of them asked for by the repositories built on it; a new port of a reasoning model to X_eTaL filed asks of its own, across four repositories. And to keep track of all those asks, a new repository, X_eTaL-overview, just started. Last, a page that compares thirteen fonts on the characters X_eTaL draws: JuliaMono first."
series: "Sharpen the Saw Sundays"
series_part: 23
date: 2026-12-13 00:15:00 -0800
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL-WSP"
    title: "X_eTaL-WSP"
  - url: "https://github.com/softwarewrighter/X_eTaL-WSL"
    title: "X_eTaL-WSL"
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-ML"
    title: "X_eTaL-ML"
  - url: "https://github.com/softwarewrighter/X_eTaL-fine-tuning"
    title: "X_eTaL-fine-tuning"
  - url: "https://github.com/softwarewrighter/X_eTaL-tensors"
    title: "X_eTaL-tensors"
  - url: "https://github.com/sw-ml-study/reasoning-from-scratch"
    title: "reasoning-from-scratch"
  - url: "https://github.com/softwarewrighter/X_eTaL-overview"
    title: "X_eTaL-overview"
papers:
  - title: "Do We Really Need an LLM for Weight-Space Programming? A Unified Forward-Only Optimization Framework and Its Capability Boundaries"
    url: "https://arxiv.org/abs/2611.34612"
  - title: "Plato's Key"
    url: "https://hazyresearch.stanford.edu/blog/2026-11-25-platos-key"
  - title: "Introducing Theta: the first foundation model of neural networks"
    url: "https://weightspacelabs.ai/theta/"
  - title: "Sparks of Weight-Space Programming: LLMs can natively read & write neural network weights"
    url: "https://rikiyat.github.io/blog/weight-space-programming/"
books:
  - title: "The 7 Habits of Highly Effective People"
    author: "Stephen R. Covey"
    year: 1989
    url: "https://en.wikipedia.org/wiki/The_7_Habits_of_Highly_Effective_People"
---

<!-- DRAFT (2026-12-13), Mike: today's saw: CPU-based fine-tuning (X_eTaL-WSP, FWSP, with papers) and X_eTaL features;
     some language changes were required by reasoning-from-scratch, the port of its sw-MLPL version to X_eTaL (Mike
     named sw-MLPL here; the post says only "an earlier implementation", per the AL #36 rule; Mike to confirm); upstream
     asks across repos (Mike: start with the X_eTaL* repos cloned here; some work is on another Mac, so this may be
     incomplete).
     Sources (origin/main after git fetch, 2026-12-13): X_eTaL-WSP b9ac5ee (12/11 to 12/13: scaffold, paper, model,
     faults); X_eTaL b43a5346 (12/06 to 12/12); reasoning-from-scratch c3bafa7.
     Names: the FWSP paper's author is not named (in the repo's README and plan); the reasoning book's author is not
     named (in that repo's README); Mike's go needed for either. The Sparks link was in Saw #18 already.
     Code block: rendered with X_eTaL b43a5346's xetal and every line run (i_nBounds? takes the indices on the left).
     Asks: surveyed from docs/*asks*.md and the upstream ledgers at origin/main (spot-checked: libraries 891e78b, ce4d208;
     extensions b97bb03; graphics 8a20223; ML 9739757; X_eTaL a691088f). Bitwise ops were X_eTaL-libraries' ask X24 (for
     WSP's L1), not the reasoning port's; the port's Byte type (T12) LANDED 2026-12-13 13:26 (b38e2740, step 279,
     after the survey); its byte reads (RX1, step 280) are planned.
     X_eTaL-WSL (Mike, 2026-12-13: "created to pursue CPU only weight training and sharing (w/limited GPU where absolutely required). Complements X_eTaL-WSP"; "so 4 saws"): on GitHub only 0df99de "1st"; README, docs/plan.md, docs/asks.md uncommitted locally (read 2026-12-13); the section follows the local README and plan; push before publishing. Plan names papers (Git Re-Basin, TIES, SANE) as unverified: not cited here. Theta (Mike, 2026-12-13: "no very-recent paper, but there is this link"): page read 2026-12-13, release December 8, 2026, Weight Space Labs (with University of St. Gallen), 3B/1B/200M, 50,000 curated open-weight models from 3.2M+ on Hugging Face, a transformer VAE; 11 authors named on the page, not here; no paper link found. Its results numbers are not quoted. Hardware (page and README, read 2026-12-13): 8 x H100 80 GB per run; README examples .to("cuda"); nothing about CPUs. X_eTaL-overview and X_eTaL-WSL pushed 2026-12-13 (overview 878330d, repos.toml 33 repos: softwarewrighter 28, hardwarewrighter 2, sw-embed, sw-fun, sw-vibe-coding; WSL 98a7023, README tracks match).
     Fonts (Mike, 2026-12-13: "another saw?" JuliaMono first, Noto Sans Mono the only other tier 1; tier 2 DejaVu Sans Mono, Hasklig, Source Code Pro, Sauce Code Pro; the rest probably not usable): X_eTaL fc90987b (PR #219), docs/fonts.md; picture images/fonts-complete.png, resized to xetal-fonts-complete.webp; page 200 on 2026-12-13. Lacks counts from docs/fonts.md's Measured table (27 JetBrains Mono to 53 Roboto Mono). Title does not mention fonts: Mike's call.
     X_eTaL-overview (Mike, 2026-12-13): first commit 51715fc only (empty README); repos.toml (32 repos), scripts/collect.py
     were uncommitted when read; reasoning-from-scratch (sw-ml-study) was NOT in repos.toml. Re-check before publishing.
     The goal section (Mike, 2026-12-13): Plato's Key numbers from X_eTaL-manifolds docs/papers.md (read at source
     2026-12-02); its authors are not named. Proxy-tuning / emulated fine-tuning (from memory) is described as a
     question, not cited; verify before citing.
     TODO: Mike's go. -->

<img src="{{ '/assets/images/posts/block-wsp-saws.webp' | relative_url }}" class="post-marker no-invert" alt="A woodworker in a plaid shirt and leather apron leaps across a cluttered workshop while handsaws, a circular saw, a drill and blocks of wood fly through the air around him">

Five saws this week. The goal behind the first two is to fix a large language model without a GPU; this week's steps are on small networks, and they all run on an ordinary CPU.

- **❶ Repairing one network, without training it.** A new repository, X_eTaL-WSP, implements Forward Weight-Space Programming, a recent paper's way of repairing a trained network by computing its new weights directly.
- **❷ Learning from many networks' weights.** Its companion, X_eTaL-WSL, also new, treats the weights of many trained networks as data, CPU only too.
- **❸ The language.** X_eTaL took a week of new features, half of them asked for by the repositories built on it.
- **❹ Keeping track of the asks.** A new repository, X_eTaL-overview, for the asks that so far I have carried between repositories by hand.
- **❺ A font for X_eTaL.** A new page compares thirteen fonts on the characters X_eTaL draws.

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Weight-space programming** | [X_eTaL-WSP](https://github.com/softwarewrighter/X_eTaL-WSP): [the paper, as a specification](https://github.com/softwarewrighter/X_eTaL-WSP/blob/main/docs/paper.md), [the plan](https://github.com/softwarewrighter/X_eTaL-WSP/blob/main/docs/plan.md) |
| **The paper** | [Do We Really Need an LLM for Weight-Space Programming?](https://arxiv.org/abs/2611.34612) (arXiv 2611.34612, v4) |
| **Background** | [Sparks of Weight-Space Programming](https://rikiyat.github.io/blog/weight-space-programming/), [X_eTaL-fine-tuning](https://github.com/softwarewrighter/X_eTaL-fine-tuning) |
| **Weight-space learning** | [X_eTaL-WSL](https://github.com/softwarewrighter/X_eTaL-WSL) (just started), [Theta](https://weightspacelabs.ai/theta/) |
| **Language** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [playground](https://softwarewrighter.github.io/X_eTaL/) |
| **The port** | [reasoning-from-scratch](https://github.com/sw-ml-study/reasoning-from-scratch) |
| **Fonts** | [the comparison page](https://softwarewrighter.github.io/X_eTaL/fonts/), [how they were measured](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/fonts.md) |
| **The asks, in one place** | [X_eTaL-overview](https://github.com/softwarewrighter/X_eTaL-overview) (just started) |
| **The series** | [Sharpen the Saw: every post](/series/#sharpen-the-saw-sundays) |
| **"Sharpen the Saw"** | [The 7 Habits of Highly Effective People](https://en.wikipedia.org/wiki/The_7_Habits_of_Highly_Effective_People) (Stephen Covey) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## ❶ Fixing a network without training it {#fixing-a-network}

Fine-tuning changes a network by taking many small steps downhill, with a gradient computed by backpropagation at every step. Last month's excitement was a language model reading and writing another network's weights directly ([Sparks of Weight-Space Programming](https://rikiyat.github.io/blog/weight-space-programming/)). A paper posted since asks whether the language model is needed at all: [Do We Really Need an LLM for Weight-Space Programming?](https://arxiv.org/abs/2611.34612) Its answer, for many repairs, is no. Run the network forward on a few examples, look at its weights and at what flows between its layers, and solve for the change in one step of linear algebra. Then check the result on examples it has not seen, and put the old weights back if it is no better.

It has four stages:

| Stage | Question | How |
|-------|----------|-----|
| 1. Probe | where is the problem? | statistics of the weights and the activations |
| 2. Protect (optional) | which direction is safe to change? | a subspace kept away from what must not change |
| 3. Compile | what should the weights be? | one of four operators |
| 4. Verify (optional) | keep the edit? | gain and retention on held-out examples, or roll back |

and four operators, each a closed form:

| Operator | What it does | For |
|----------|--------------|-----|
| O1 | clips outlying weights and scales down outlying rows | damaged weights; needs no data |
| O2 | removes, or adds, a direction | backdoors, unwanted behavior |
| O3 | matches means and variances | inputs that have shifted |
| O4 | solves a ridge regression | new examples, new classes, merging models |

Every step is a product, a projection, a reduction or a solve over whole matrices, which makes it a natural subject for an array language.

## Small, and on a CPU

The paper's experiments run from 50 thousand to 27 billion parameters on GPUs with 98 GB. X_eTaL-WSP's run from about 2 thousand to 50 thousand, on an ordinary CPU, in interpreted X_eTaL. So it tests the paper's mathematics and asks its questions again at small scale; it does not reproduce its results on large models. Every result will say which it is: exact, numerical (checked against a property or a theorem), conceptual (the same question on a smaller model), an extension, or negative.

It is also a clean-room implementation. The paper names a code repository, which did not exist when I looked on December 11th, so the repository works from the paper's text alone (version 4) and nothing can be checked against reference code. The first job was to write the paper down as a specification: its equations moved from the paper's column convention to X_eTaL-ML's rows, every constant with where it is used, and fifteen gaps where the text leaves a choice open, each with the choice made and the step that will settle it.

The first model is `mix2k`: 16 inputs, two hidden layers of 32, 4 outputs, 1,732 numbers in all. It was trained once, offline, and the gate checks that its saved weights still give exactly the recorded accuracy: 94.5% on test, where a linear model gets 75.6%.

## Breaking it on purpose

A repair method needs something to repair, and a way to tell whether it found the right thing. The Faults library damages a model, with a seed and a strength, and labels what it did, for scoring only: one extreme weight, a bit flip in a weight's exponent, an amplified row or column, pruning, a rank-1 spike, two at once, and none. The model's test accuracy under some of them, for three seeds:

| Fault | Seed 1 | Seed 2 | Seed 3 |
|-------|--------|--------|--------|
| none | 94.5% | 94.5% | 94.5% |
| one weight ×10 | 94.2% | 69.2% | 76.1% |
| exponent bit 4 flipped | 94.5% | 94.5% | 94.6% |
| exponent bit 10 flipped | 63.0% | 41.1% | 52.2% |
| one row ×10 | 89.5% | 91.8% | 56.9% |
| 65% pruned | 68.3% | 68.3% | 71.5% |
| rank-1 spike, strength 3 | 45.3% | 61.3% | 49.6% |

Bit 10 is the catastrophic flip of the bit-flip attack literature: it multiplies a weight below 1 by 2<sup>1024</sup>. Flipping bits 4 to 9 shrinks the weight instead, which the model barely notices. X_eTaL had no way to read a float's bits, so the library flips exponent bits as exact powers of 2, and the repository asked X_eTaL for the real thing (more below).

Next is the first operator, O1, with the verifier: find a hidden fault in a 50-thousand-weight network, repair it and verify the repair with one program that reads no label, and leave an undamaged network unchanged. After that, the other operators, a compiler that chooses among them, and the part I most want to see: where it fails, and whether that shows beforehand.

## ❷ Learning from many networks' weights {#learning-from-many-networks}

The first saw, X_eTaL-WSP, repairs one network. The second, its new companion, [X_eTaL-WSL](https://github.com/softwarewrighter/X_eTaL-WSL), started today, asks what can be learned from many: train hundreds or thousands of small networks, and treat their weights as data. Two networks that compute the same function may differ only in the order of their hidden units; put in the same order, they can often be averaged. Specialists fine-tuned from one base differ by changes that may share a few directions, so a new specialist might be a handful of coefficients, not a whole model.

| Track | Question |
|-------|----------|
| zoo | what does a population of trained networks look like? |
| inspect | what do the weights alone reveal, such as how good a network is, without running it? |
| align | are two networks the same, up to the order of their hidden units? |
| merge | can trained networks be combined without training? |
| share | do specialists share structure, so a new one is a few coefficients? |
| represent | can weights be encoded, and decoded into new networks? |

I found no recent paper on sharing weights this way. The nearest recent work is the last track at full scale: [Theta](https://weightspacelabs.ai/theta/), released December 8th by Weight Space Labs, a model of 3 billion parameters trained on the weights of 50,000 open-weight networks, which encodes a network into a latent space and decodes it back into working weights. Theta assumes GPUs: it was trained on a node of eight H100s, and its examples run on one. X_eTaL-WSL's version, if it gets that far, is a small weight autoencoder over its own zoo, and whether that stays cheap enough for CPUs is one of its questions.

It is planned for CPUs only, with a GPU only where one is truly needed. A population of small networks suits a server with many cores, a lot of memory and no GPU: one network per core, all of their weights in memory at once, and the candidates (a merge, an average, a set of coefficients) checked by forward passes, side by side. Each method's cost is measured against simply training. Nothing is built yet; the plan is written.

## The goal: teaching a model something new, cheaply

Weight-space programming is one piece of a larger goal. Several of this year's repositories each implement a recent paper, and together they point at one question: can a model be taught something new, such as a new programming language, a library, a process or a tool, without the cost of training it again on large GPUs? X_eTaL itself is the test case, a language no model has seen.

| Piece | What it gives | Where |
|-------|---------------|-------|
| Circuits | where in a model a capability lives, so a change can go there and nowhere else | [Deep Learning #1](/2026/11/27/deep-learning-xetal-circuits/), X_eTaL-circuits |
| Shared spaces | whether one model's representation of a fact can be turned into another's, even between models of different sizes, with no training | [Plato's Key](https://hazyresearch.stanford.edu/blog/2026-11-25-platos-key), in X_eTaL-manifolds |
| Forward weight-space programming | the change itself, worked out in one step of linear algebra and checked before it is kept | X_eTaL-WSP, above |
| Small models, cheaply trained | a small model taught the new thing by ordinary backpropagation, on a small or old GPU, as the teacher for a larger one | a question, not yet a repository |
| Many networks' weights | what a population of small trained networks has in common, and whether a new specialist can be a few coefficients over the others | [X_eTaL-WSL](https://github.com/softwarewrighter/X_eTaL-WSL), above |
| Recursive self-improvement | an agent that notices what it keeps doing and builds itself a tool, so what it learns is kept | [Deep Learning #3](/2026/12/10/deep-learning-xetal-rsi/), X_eTaL-RSI |

None of them does it alone, and each has a known limit. In the Plato's Key post, a donor model's keys turned into the recipient's space brought back 18% of the facts the recipient knew but could not recall, and that was for facts, not skills; X_eTaL-manifolds' small version recovered facts only when the answers had been seen already. The paper behind X_eTaL-WSP says an edit to one layer can only use what the layers before it already compute, and past that, the earlier layers must change. So the plan is to try them together, small first: find where the change belongs, carry what a small model learned across, write it in with a closed-form edit, verify it, and keep what works.

## ❸ A week of X_eTaL features {#a-week-of-xetal-features}

The first three below were decisions about the language; the rest were asked for by the repositories built on it:

```xetal
'a̲bs 'n̲eg t̲hen -5              ⍝ -5: a̲bs, then n̲eg
3 t̲ake 1 2                       ⍝ 1 2 0, padded
3 t̲akeExact 1 2                  ⍝ error[index]
0 3 4 i̲nBounds? 1 2 3            ⍝ 0 1 0
r̲ankOf 2 3 r̲eshape r̲ange 6      ⍝ 2
r̲ound 2.5 3.5                    ⍝ 2 4, a half to even
12 b̲itXor 10                     ⍝ 6
```

- **Composition in pipeline order.** `t̲hen`{:.language-xetal} composes the way a pipeline reads, f then g, as Haskell's `>>>` does, beside `c̲ompose`{:.language-xetal}, which applies the nearer function last. A new lint warns when either is given a function on its wrong side, the order trap [last week's saw](/2026/12/06/saw-xetal-functions-idiom-finder/) described. And the Combinators library's birds now read in Smullyan's order, as `c̲ompose`{:.language-xetal} does: a breaking change, so the repositories that use them are being fixed as they move to the new version.
- **Indexing that fails rather than guesses.** `t̲ake`{:.language-xetal} and `d̲rop`{:.language-xetal} keep APL's padding and emptying; the new `t̲akeExact`{:.language-xetal} and `d̲ropExact`{:.language-xetal} stop with an error instead, `i̲nBounds?`{:.language-xetal} tests indices first, and the shape lint now reports an index it can prove out of range.
- **Idiom lints**, off by default: number literals joined with `c̲at`{:.language-xetal}, a literal count to `p̲ower`{:.language-xetal}, and `e̲ach`{:.language-xetal} over a function that already works item by item.
- **For X_eTaL-tensors:** `r̲ankOf`{:.language-xetal} and `r̲ound`{:.language-xetal}, a fix to how a branch that stops is typed inside a tuple, and a notebook that reports what each statement bound: name, type, shape and, for small arrays, the value.
- **For X_eTaL-ML:** a lambda's parameter list may break across lines, as a 13-parameter training step needed.
- **For X_eTaL-libraries:** bitwise operations on integers, about 70 times faster than computing them with arithmetic. Its random-number generator, which mixes bits, got about 17 times faster, which X_eTaL-WSP had asked of it. And for the reasoning port, a Byte type, which landed today: a number from 0 to 255 with its own kind of array, printed as two hex digits, compared and combined bit by bit but not used in arithmetic. Reading part of a file into one is next.

## Asks, from a port and from the family

Every X_eTaL repository keeps a file of asks: what it needs from the repositories it builds on, and the bugs it finds in them, each with an example and the workaround it uses meanwhile. A repository never edits its upstream; it files the ask, and the upstream keeps a ledger of what it received and what it decided. This week, across the repositories cloned on this Mac (some work happens on another one, so this may not be all of it):

| Status | Asks |
|--------|------|
| **Landed** | in X_eTaL: X_eTaL-tensors' `r̲ankOf`{:.language-xetal}, `r̲ound`{:.language-xetal}, the tuple typing fix and the notebook's bindings; X_eTaL-ML's lambda parameters across lines; X_eTaL-libraries' bitwise operations; and today, the reasoning port's Byte type. In X_eTaL-libraries: X_eTaL-WSP's faster random numbers (32,000 draws, 6.2 s to 0.4 s); X_eTaL-data-structures' `g̲cd`{:.language-xetal} on whole arrays (1.6 s to 0.24 s for 128,000 pairs). In X_eTaL-graphics: try-forma's 32-bit mesh indices, glow and transforms. In X_eTaL-extensions, one landed earlier and now in use: selecting from an array no longer copies the whole array (11.4 s to 0.27 s) |
| **Declined** | X_eTaL-tensors asked for a comparison's result to have a narrower type; the open type is correct and general, and narrowing it would break callers that use floats |
| **Planned** | for the reasoning port: in X_eTaL, reading a range of a file's bytes into the new Byte type (next), faster matrix products, native code given arrays in binary, and a test command; in X_eTaL-ML, rotary position encoding, grouped-query attention, a key/value cache, top-p sampling, KL divergence and RMSNorm with its epsilon; in X_eTaL-extensions, a safetensors reader. Two more for the port wait on a decision, and one is recommended for decline |
| **Not yet taken** | X_eTaL-WSP: a float's bits as an integer and back, for flipping any bit. X_eTaL-RET: a memory store that keeps bytes, a faster inner product, eigenvalues of a matrix that is not symmetric. X_eTaL-ML: faster singular values (a 32 by 32 matrix takes about 45 s). X_eTaL-manifolds: four geometry asks (principal angles, a discrete curvature, batched determinants, nearest-neighbor graphs). X_eTaL-FBP: a definition used before it is written is not generic. X_eTaL-idiom-finder: a playground that opens a program given in its address |

One ask came back: X_eTaL-extensions had asked to be told when X_eTaL's public Rust types change, the ledger called that done, and then a new kind of value arrived without notice. It is open again.

The port is [reasoning-from-scratch](https://github.com/sw-ml-study/reasoning-from-scratch): a reasoning language model built step by step in X_eTaL, following the method of the book *Build a Reasoning Model (From Scratch)*, starting from a small pretrained Qwen3 model, with no Python and no machine-learning framework. An earlier implementation is kept beside it as a correctness oracle. This week it pinned the X_eTaL toolchain, probed what the language can do for it, and loaded its first test data; what it could not do became the asks above, to X_eTaL, X_eTaL-ML and X_eTaL-extensions. Until they land, it cannot read the real checkpoint.

## ❹ One place for the asks {#one-place-for-the-asks}

The asks above took a survey to put together. They are spread over more than thirty repositories, in tables of different shapes, and an upstream's ledger can say an ask has landed while the asking repository's own file still says it is open; this week that was true of asks from X_eTaL-tensors and X_eTaL-data-structures. So far I have relayed asks from one repository to another by hand, case by case, and the state of the whole family has lived in many places at once, none of them complete.

So today I started [X_eTaL-overview](https://github.com/softwarewrighter/X_eTaL-overview), a repository whose agent's job is to help me manage the family as a whole: its features, asks, blockers and decisions, and what to plan next. Its first list has 33 repositories across five GitHub organizations, each placed in the stream, from the language itself through libraries, extensions and domain libraries down to the applications and tools that use them. A collector reads each repository from GitHub, never from a local checkout that may be stale or in the middle of someone's work, and gathers every ask: who asks whom, its status, and how that status changed over time.

It is a new saw, and not yet sharp. The aim is that next week's asks table comes from it, and not from a survey.

## ❺ A font for X_eTaL {#a-font-for-xetal}

X_eTaL is typed in plain ASCII, so any monospace font shows it as typed. But the drawn form, the one `xetal render`, the REPL, the editor and the pages show, uses characters most programming fonts lack: the combining underline under a function's name, small raised letters for namespaces, raised and lowered digits, APL's alpha, omega, lamp and quad, arrows and math signs. A font that lacks one leaves the terminal or editor to borrow it from another font, at another size or height, or to show an empty box.

So X_eTaL now has a [font comparison page](https://softwarewrighter.github.io/X_eTaL/fonts/). Pick up to four fonts, in your order, at any size: each shows the same program drawn and typed, the characters that are easy to confuse, and all 68 characters the drawn form uses, with any it lacks outlined in red. A script fetches each font, pinned by its checksum, and measures it from its file.

<figure class="zoomable">
<img src="{{ '/assets/images/posts/xetal-fonts-complete.webp' | relative_url }}" alt="The X_eTaL font comparison page with four fonts side by side: JuliaMono and Noto Sans Mono marked tier 1, DejaVu Sans Mono and Source Code Pro marked tier 2. Each column shows a Life program as X_eTaL draws it and as typed, the look-alike characters, and a grid of every character the drawn form uses; Source Code Pro's missing characters, among them the underline and APL's alpha, omega and quad, are outlined in red">
<figcaption>The comparison page: JuliaMono and Noto Sans Mono draw every character; DejaVu Sans Mono puts the underline beside its letter; Source Code Pro lacks eight characters, outlined in red.</figcaption>
</figure>

| Tier | Fonts | Why |
|------|-------|-----|
| 1 | JuliaMono, Noto Sans Mono | every character, with the underline under its letter |
| 2 | DejaVu Sans Mono, Hasklig, Source Code Pro, Sauce Code Pro | DejaVu has every character but draws the underline beside its letter; the others lack eight, among them the underline |
| 3 | Fira Code, JetBrains Mono, Hack, Inconsolata, Roboto Mono, Ubuntu Mono, Terminus | each lacks 27 or more, probably too many to use for X_eTaL |

JuliaMono stays my first choice. It has every character, its underline sits under its letter, its raised digits share one height, and its 0, O, 1, l and I are all distinct. Noto Sans Mono is the only other font in the first tier; its arrows are drawn small. Sauce Code Pro is the Nerd Fonts build of Source Code Pro, renamed because the license reserves the name. To keep a font you like, set JuliaMono as its fallback, so the characters it lacks come from JuliaMono; the page's "fill the gaps from JuliaMono" box shows what that looks like.

## Closing

❶ repairs one network with linear algebra in place of training, small enough to run on a CPU. ❷ learns from many networks' weights at once, on CPUs too, perhaps. ❸ is the language that makes both easy to write, sharpened this week by the projects that use it. ❹, the newest, keeps track of what those projects ask of each other. And ❺ picks the font all of it is read in.

