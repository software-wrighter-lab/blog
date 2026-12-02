---
layout: post
title: "Deep Learning #2: Four Papers, Four Repos, Work in Progress"
categories: [machine-learning, deep-learning]
tags: [deep-learning, work-in-progress, mechanistic-interpretability, circuits, recursive-self-improvement, representational-effective-theory, muon, adamw, xetal, x-etal, array-languages]
keywords: "deep learning study group, paper implementations, transformer circuits, faithfulness, recursive self-improvement, self-improving memory, Representational Effective Theory, Pythia-160M, closure, Muon optimizer, AdamW, X_eTaL array language"
abstract: "Second in the Deep Learning series: a progress report on four papers being implemented in four X_eTaL repositories at once. The induction circuit in GPT-2 Small is found and tested, real but not yet faithful; recursive self-improvement now has eight deterministic experiments, the newest on self-improving memory; Representational Effective Theory is reproducing the paper's Pythia-160M numbers; and X_eTaL-ML has begun Muon against AdamW."
series: "Deep Learning"
series_part: 2
date: 2026-12-02 00:30:00 -0800
papers:
  - title: "A Circuit for In-Context Learning"
    url: "https://arxiv.org/abs/2611.05344"
  - title: "Exo: An Architecture for Self-Improving Systems at Runtime"
    url: "https://arxiv.org/abs/2611.00463"
  - title: "Understanding, Predicting, and Steering LLM Behavior via Representational Effective Theory"
    url: "https://arxiv.org/abs/2605.09294"
  - title: "Muon is Scalable for LLM Training"
    url: "https://arxiv.org/abs/2502.16982"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL-circuits"
    title: "X_eTaL-circuits"
  - url: "https://github.com/softwarewrighter/X_eTaL-RSI"
    title: "X_eTaL-RSI"
  - url: "https://github.com/softwarewrighter/X_eTaL-RET"
    title: "X_eTaL-RET"
  - url: "https://github.com/softwarewrighter/X_eTaL-ML"
    title: "X_eTaL-ML"
---

<!-- DRAFT (2026-12-02), Mike: today's post is about work in progress: the relative states of implementing 4 papers in
     4 repos (X_eTaL-circuits, X_eTaL-RSI, X_eTaL-RET, X_eTaL-ML's 4th paper). Each project gets its own post when it
     "finishes" (circuits part 2, RSI, RET, Plato, future); in-flight projects get a periodic status post, about weekly.
     Circuits: next is Saga 3b (Mike, 2026-12-02). Repo states read 2026-12-02: circuits e35893c, RSI 7c63c7a,
     RET 8f4e5e6 (origin/main; local clone 44 behind), ML eb0063b. No timings or costs. Paper authors not named.
     Mike: confirm X_eTaL-ML's 4th paper is Muon (Saga 8; docs/muon-plan.md) and what Plato is; the closing.
     Lead image: Mike's block-plato-scroll (Dropbox, 2026-12-02), no-invert. -->

<img src="{{ '/assets/images/posts/block-plato-scroll.webp' | relative_url }}" class="post-marker no-invert" alt="A painting of a white-bearded teacher in a toga reading from a scroll to a group of students who sit on stone benches under a colonnade, taking notes, with olive trees behind" style="width: 205px;">

Each week the Deep Learning meetup studies one paper, and several of those papers have become X_eTaL repositories of mine. Four papers are in progress at once, at very different stages. Three came from the meetup; the fourth, on the Muon optimizer, is one I picked on my own. A full post on each will come when that project is done; until then, a short report like this one will say where each stands. The [first post in this series](/2026/11/27/deep-learning-xetal-circuits/) covered the circuits workbench in detail.

<!--more-->

<div class="resource-box" markdown="1">

| Paper | Repository and live demo |
|----------|------|
| **[A Circuit for In-Context Learning](https://arxiv.org/abs/2611.05344)** | [X_eTaL-circuits](https://github.com/softwarewrighter/X_eTaL-circuits), [demo](https://softwarewrighter.github.io/X_eTaL-circuits/) |
| **[Exo: Self-Improving Systems at Runtime](https://arxiv.org/abs/2611.00463)** | [X_eTaL-RSI](https://github.com/softwarewrighter/X_eTaL-RSI), [demo](https://softwarewrighter.github.io/X_eTaL-RSI/) |
| **[Representational Effective Theory](https://arxiv.org/abs/2605.09294)** | [X_eTaL-RET](https://github.com/softwarewrighter/X_eTaL-RET), [demo](https://softwarewrighter.github.io/X_eTaL-RET/) |
| **[Muon is Scalable for LLM Training](https://arxiv.org/abs/2502.16982)** | [X_eTaL-ML](https://github.com/softwarewrighter/X_eTaL-ML), [demos](https://softwarewrighter.github.io/X_eTaL-ML/) |
| **X_eTaL** | [The language](https://github.com/softwarewrighter/X_eTaL), [try it in your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **The series** | [Deep Learning: every post](/series/#deep-learning) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Where each one stands

Each repository is built in sagas: a saga is a milestone you can demonstrate, made of small steps, each tested and committed.

| Repository | Done | Now | Next |
|------------|------|-----|------|
| X_eTaL-circuits | Sagas 1 to 3: viewer, causal tests, circuit edges, faithfulness | between sagas | Saga 3b, closing the faithfulness gap |
| X_eTaL-RSI | eight experiments, the latest on self-improving memory | between sagas | a local model in the loop |
| X_eTaL-RET | the method on simulated systems; the native GPU lab | reproducing the paper's Pythia-160M numbers | a trajectory explorer in the browser |
| X_eTaL-ML | in-context learning demos | Saga 8: AdamW, Muon, gated layers | Muon against AdamW, live |

## Circuits: real, but not yet faithful

<figure class="zoomable" style="float: right; width: 200px; margin: 0.3em 0 0.6em 1.2em;">
<img src="{{ '/assets/images/posts/dl-progress-circuit-graph.webp' | relative_url }}" class="no-invert" alt="The induction circuit in GPT-2 Small drawn as a graph, a panel per input of the receiving head, a row per layer: 17 edges into queries and 5 into keys, red where an edge helps and teal where it pushes away">
<figcaption style="font-size: 0.85em;">The circuit alone, a panel per input. Click to enlarge.</figcaption>
</figure>

When the first post went out, two checks remained. Both are done, and they close the repository's third saga.

The first was faithfulness: keep only the circuit's heads and edges, blank out the rest, and see how much of the behavior survives. The circuit keeps 13% of it (9% on held-out seeds), and random subgraphs of the same size keep under 2%. So the circuit is real, about eight times better than chance, but it is not enough on its own, and the model without it still keeps about 20%. Adding the ten heads outside the circuit that feed it raises the share to 52%. The MLP layers are always kept and are not yet parts of the circuit, so 13% is an upper bound for attention heads alone.

The second was a graph view. Every edge now ends at the input it feeds, a head's query, key or value. All 22 edges between the circuit's twelve heads are confirmed on held-out seeds, and none of them feeds a value.

Next is Saga 3b, closing the gap: add the outside heads and test their edges, make the MLPs parts of the circuit, and search for the smallest subgraph that keeps 80% of the behavior.

## Recursive self-improvement

[X_eTaL-RSI](https://github.com/softwarewrighter/X_eTaL-RSI) follows the Exo paper: a frozen model's agent harness rewrites its own tools, and then the procedure that rewrites them, with a guardian it cannot touch. No weights change. Here it is a set of small, deterministic simulations in X_eTaL, where every cost can be measured exactly.

Seven experiments are done: tools learned from the history, context optimization, policy evolution, an optimizer that edits itself, when specialization pays, what transfers, and the guardian. An eighth, added this week, follows a second paper, [Self-Improvement Memory Enables Continual Recursive Self-Improvement](https://arxiv.org/abs/2611.18856): the optimizer keeps a record of what it tried for each problem. On recurring work the record paid, mostly by not rerunning reviews, and proposing the tool known to work cut review tokens by 27%. Memory has its own economics, though: reading a large record cost more than it saved, and a capped one forgot a route.

What the experiments add up to so far: whether self-improvement pays depends on reuse, on how close new work is to old, and on the cost of checking, more than on whether the harness can improve. Four of the hypotheses need a real model in the loop, which is the next saga.

## Representational Effective Theory

[X_eTaL-RET](https://github.com/softwarewrighter/X_eTaL-RET), started this week, asks whether a language model has variables like temperature and pressure: a small macrostate, learned from the model's hidden states, that predicts its own future. If it does, it is an effective theory of what the model computes, and can be used to predict and steer it.

The first saga built the method in X_eTaL, with hand-derived gradients, and tested it on simulated systems whose physics is known. On a gas, RET's macrostate was far more predictable from itself than any baseline's, but it did not carry temperature or momentum. Being predictable and being about the physics came apart.

The second saga is the native lab, in Rust on the GPU, checked against the X_eTaL version. It has trained the paper's run on Pythia-160M, and is now reproducing the paper's numbers. The first are close. At a planted scene change in a story, the paper's contrast is 0.643 and this run's is 0.621, against 0.082 for the raw hidden states. Closure, how well the macrostate predicts its own next value, is 0.94 on both the Pile and TinyStories, inside the paper's range. The comparisons with the baselines are still running.

## Muon, in X_eTaL-ML

[X_eTaL-ML](https://github.com/softwarewrighter/X_eTaL-ML) is where X_eTaL's machine learning demos live. Its last saga was about in-context learning, the first paper's subject, and among other demos reproduced that paper's hand-built circuit to twelve digits.

This week it began a saga on Muon, the optimizer behind Kimi K2. Muon orthogonalizes each hidden weight matrix's update, so that no direction dominates. The saga adds AdamW, the optimizer Muon is measured against, then Muon itself, then lets X_eTaL's network macros train with either and use gated layers such as SwiGLU. Its live demo will train the same network with each, in the browser. The reported gains shrink as the baseline is tuned better, and nothing has been reported at this repository's tiny sizes, so the demo will measure and say what it finds.

## Closing

Mike: TODO, a closing in your words.
