---
layout: post
title: "Deep Learning #2: Four Papers, Four Repos, Work in Progress"
categories: [machine-learning, deep-learning]
tags: [deep-learning, work-in-progress, mechanistic-interpretability, circuits, recursive-self-improvement, representational-effective-theory, platonic-representation, representation-alignment, manifolds, xetal, x-etal, array-languages]
keywords: "deep learning study group, paper implementations, transformer circuits, faithfulness, recursive self-improvement, self-improving memory, Representational Effective Theory, Pythia-160M, closure, Plato's Key, platonic representation hypothesis, representation alignment, orthogonal Procrustes, X_eTaL array language"
abstract: "Second in the Deep Learning series: a progress report on four papers being implemented in four X_eTaL repositories at once, three from the Deep Learning meetup and one picked on my own. The induction circuit in GPT-2 Small is found and tested, real but not yet faithful; recursive self-improvement now has eight deterministic experiments, the newest on self-improving memory; Representational Effective Theory is reproducing the paper's Pythia-160M numbers; and Plato's Key, carrying facts from one model to another by a rotation and a scale, is planned as a live demo in X_eTaL-manifolds."
series: "Deep Learning"
series_part: 2
date: 2026-12-02 00:30:00 -0800
papers:
  - title: "A Circuit for In-Context Learning"
    url: "https://arxiv.org/abs/2611.05344"
  - title: "Exo: An Architecture for Self-Improving Systems at Runtime"
    url: "https://arxiv.org/abs/2611.00463"
  - title: "Self-Improvement Memory Enables Continual Recursive Self-Improvement"
    url: "https://arxiv.org/abs/2611.18856"
  - title: "Understanding, Predicting, and Steering LLM Behavior via Representational Effective Theory"
    url: "https://arxiv.org/abs/2605.09294"
  - title: "Plato's Key"
    url: "https://hazyresearch.stanford.edu/blog/2026-11-25-platos-key"
  - title: "The Platonic Representation Hypothesis"
    url: "https://arxiv.org/abs/2405.07987"
  - title: "Recursa: Toward Recursively Self-Improving Foundation Model Systems"
    url: "https://arxiv.org/abs/2611.04035"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL-circuits"
    title: "X_eTaL-circuits"
  - url: "https://github.com/softwarewrighter/X_eTaL-RSI"
    title: "X_eTaL-RSI"
  - url: "https://github.com/softwarewrighter/X_eTaL-RET"
    title: "X_eTaL-RET"
  - url: "https://github.com/softwarewrighter/X_eTaL-manifolds"
    title: "X_eTaL-manifolds"
  - url: "https://github.com/softwarewrighter/X_eTaL-ML"
    title: "X_eTaL-ML"
  - url: "https://github.com/softwarewrighter/X_eTaL-fine-tuning"
    title: "X_eTaL-fine-tuning"
  - url: "https://github.com/hardwarewrighter/X_eTaL-fpga"
    title: "X_eTaL-fpga"
---

<!-- DRAFT (2026-12-02), Mike: today's post is about work in progress: the relative states of implementing 4 papers in
     4 repos (X_eTaL-circuits, X_eTaL-RSI, X_eTaL-RET, X_eTaL-manifolds' Plato's Key; Mike first said -ML, corrected 2026-12-02). Each project gets its own post when it
     "finishes" (circuits part 2, RSI, RET, Plato, future); in-flight projects get a periodic status post, about weekly.
     Circuits: next is Saga 3b (Mike, 2026-12-02). Repo states read 2026-12-02: circuits e35893c, RSI 7c63c7a (Recursa as Saga 6 and experiment 10 in progress: uncommitted working tree, 2026-12-02; recheck before publish),
     RET 8f4e5e6 (origin/main; local clone 44 behind), manifolds 39921a3. No timings or costs. Paper authors not named.
     The one picked on his own (not from the meetup): Plato's Key, inferred (RET says it is a study-group paper; circuits and RSI are). Mike: the closing.
     Lead image: Mike's block-plato-scroll (Dropbox, 2026-12-02), no-invert. -->

<img src="{{ '/assets/images/posts/block-plato-scroll.webp' | relative_url }}" class="post-marker no-invert" alt="A painting of a white-bearded teacher in a toga reading from a scroll to a group of students who sit on stone benches under a colonnade, taking notes, with olive trees behind" style="width: 205px;">

Each week the Deep Learning meetup studies one paper, and several of those papers have become X_eTaL repositories of mine. Four papers are in progress at once, at very different stages. Three came from the meetup; the fourth, Plato's Key, is one I picked on my own. A full post on each will come when that project is done; until then, a short report like this one will say where each stands. The [first post in this series](/2026/11/27/deep-learning-xetal-circuits/) covered the circuits workbench in detail, and it is still under development. This post covers several in-progress repos related to several deep learning papers.

<!--more-->

<div class="resource-box" markdown="1">

| Repository | Live demo |
|----------|------|
| **[X_eTaL-circuits](https://github.com/softwarewrighter/X_eTaL-circuits)** | [The model map, every head](https://softwarewrighter.github.io/X_eTaL-circuits/) |
| **[X_eTaL-RSI](https://github.com/softwarewrighter/X_eTaL-RSI)** | [The experiments](https://softwarewrighter.github.io/X_eTaL-RSI/) |
| **[X_eTaL-RET](https://github.com/softwarewrighter/X_eTaL-RET)** | [Pythia-160M explorer](https://softwarewrighter.github.io/X_eTaL-RET/) |
| **[X_eTaL-manifolds](https://github.com/softwarewrighter/X_eTaL-manifolds)** | [The explorers](https://softwarewrighter.github.io/X_eTaL-manifolds/) |
| **[X_eTaL-ML](https://github.com/softwarewrighter/X_eTaL-ML)** | [The ML demos](https://softwarewrighter.github.io/X_eTaL-ML/) |
| **[X_eTaL-fine-tuning](https://github.com/softwarewrighter/X_eTaL-fine-tuning)** | [The lessons](https://softwarewrighter.github.io/X_eTaL-fine-tuning/) |
| **[X_eTaL-fpga](https://github.com/hardwarewrighter/X_eTaL-fpga)** | [The circuits](https://hardwarewrighter.github.io/X_eTaL-fpga/) |
| **The papers** | [The table below](#the-papers) |
| **X_eTaL** | [The language](https://github.com/softwarewrighter/X_eTaL), [try it in your browser](https://softwarewrighter.github.io/X_eTaL/) |
| **The series** | [Deep Learning: every post](/series/#deep-learning) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## The papers

| Paper | Where it came from | Repository |
|-------|--------------------|------------|
| [A Circuit for In-Context Learning](https://arxiv.org/abs/2611.05344) (arXiv 2611.05344) | the meetup | X_eTaL-circuits |
| [Exo: An Architecture for Self-Improving Systems at Runtime](https://arxiv.org/abs/2611.00463) (arXiv 2611.00463) | the meetup | X_eTaL-RSI |
| [Self-Improvement Memory Enables Continual Recursive Self-Improvement](https://arxiv.org/abs/2611.18856) (arXiv 2611.18856) | a follow-on to Exo | X_eTaL-RSI, experiment 11 |
| [Understanding, Predicting, and Steering LLM Behavior via Representational Effective Theory](https://arxiv.org/abs/2605.09294) (arXiv 2605.09294) | the meetup | X_eTaL-RET |
| [Plato's Key](https://hazyresearch.stanford.edu/blog/2026-11-25-platos-key) (a research blog post, 2026-11-25) | my own pick | X_eTaL-manifolds |
| [The Platonic Representation Hypothesis](https://arxiv.org/abs/2405.07987) (arXiv 2405.07987) | prior work Plato's Key builds on | X_eTaL-manifolds |
| [Recursa: Toward Recursively Self-Improving Foundation Model Systems](https://arxiv.org/abs/2611.04035) (arXiv 2611.04035) | next week's meetup | X_eTaL-RSI, planned |

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Where each one stands

Each repository is built in sagas: a saga is a milestone you can demonstrate, made of small steps, each tested and committed.

| Repository | Done | Now | Next |
|------------|------|-----|------|
| X_eTaL-circuits | Sagas 1 to 3: viewer, causal tests, circuit edges, faithfulness | between sagas | Saga 3b, closing the faithfulness gap |
| X_eTaL-RSI | eight experiments, the latest on self-improving memory | a local model in the loop | Recursa, the third paper |
| X_eTaL-RET | the method on simulated systems; the native GPU lab | reproducing the paper's Pythia-160M numbers | a trajectory explorer in the browser |
| X_eTaL-manifolds | geometry explorers: optimization, mixing, flows | Plato's Key planned | the alignment and transfer demos, live |

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Circuits: real, but not yet faithful

<figure class="zoomable outdent-right" style="width: 200px;">
<img src="{{ '/assets/images/posts/dl-progress-circuit-graph.webp' | relative_url }}" class="no-invert" alt="The induction circuit in GPT-2 Small drawn as a graph, a panel per input of the receiving head, a row per layer: 17 edges into queries and 5 into keys, red where an edge helps and teal where it pushes away">
<figcaption style="font-size: 0.85em;">The circuit alone, a panel per input. Click to enlarge.</figcaption>
</figure>

When the first post went out, two checks remained. Both are done, and they close the repository's third saga.

The first was faithfulness: keep only the circuit's heads and edges, blank out the rest, and see how much of the behavior survives. The circuit keeps 13% of it (9% on held-out seeds), and random subgraphs of the same size keep under 2%. So the circuit is real, about eight times better than chance, but it is not enough on its own, and the model without it still keeps about 20%. Adding the ten heads outside the circuit that feed it raises the share to 52%. The MLP layers are always kept and are not yet parts of the circuit, so 13% is an upper bound for attention heads alone.

The second was a graph view. Every edge now ends at the input it feeds, a head's query, key or value. All 22 edges between the circuit's twelve heads are confirmed on held-out seeds, and none of them feeds a value.

Next is Saga 3b, closing the gap: add the outside heads and test their edges, make the MLPs parts of the circuit, and search for the smallest subgraph that keeps 80% of the behavior.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Recursive self-improvement

<img src="{{ '/assets/images/posts/dl-progress-rsi-mobius.webp' | relative_url }}" class="inline-left no-invert" alt="An iridescent violet ring twisted like a Möbius strip, a loop that folds back on itself" style="width: 130px; margin-top: 0.3em;">
[X_eTaL-RSI](https://github.com/softwarewrighter/X_eTaL-RSI) follows the Exo paper: a frozen model's agent harness rewrites its own tools, and then the procedure that rewrites them, with a guardian it cannot touch. No weights change. Here it is a set of small, deterministic simulations in X_eTaL, where every cost can be measured exactly.

Seven experiments are done: tools learned from the history, context optimization, policy evolution, an optimizer that edits itself, when specialization pays, what transfers, and the guardian. An eighth, added this week, follows a second paper, [Self-Improvement Memory Enables Continual Recursive Self-Improvement](https://arxiv.org/abs/2611.18856): the optimizer keeps a record of what it tried for each problem. On recurring work the record paid, mostly by not rerunning reviews, and proposing the tool known to work cut review tokens by 27%. Memory has its own economics, though: reading a large record cost more than it saved, and a capped one forgot a route.

What the experiments add up to so far: whether self-improvement pays depends on reuse, on how close new work is to old, and on the cost of checking, more than on whether the harness can improve. Four of the hypotheses need a real model in the loop, and that saga has begun: small local models propose the tools, their answers recorded once and replayed, so the runs stay deterministic.

The repository is now a laboratory for papers on self-improvement, each with its own page and its own range of experiments, on shared libraries, so that papers can be compared on the same workloads. Recursa is the third. Where Exo improves the harness, Recursa improves what the system knows: a repository of instructions, skills and memory, bootstrapped from a domain's documents and refined by learners that split, merge and reflect. The plan is deterministic first: a fictional firm's documents, with tasks whose answers are computed exactly, then a single learner, then several, and finally Exo and Recursa side by side on one workload.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Representational Effective Theory

<figure class="zoomable outdent-left" style="width: 200px;">
<img src="{{ '/assets/images/posts/dl-progress-ret-similarity.webp' | relative_url }}" class="no-invert" alt="A square heatmap of similarity between every pair of positions in a story, red where similar and blue where opposite, with black lines at the two scene changes dividing it into blocks that are red along the diagonal">
<figcaption style="font-size: 0.85em;">RET's macrostates on one story: red similar, blue opposite, black lines where a scene starts. Click to enlarge.</figcaption>
</figure>

[X_eTaL-RET](https://github.com/softwarewrighter/X_eTaL-RET), started this week, asks whether a language model has variables like temperature and pressure: a small macrostate, learned from the model's hidden states, that predicts its own future. If it does, it is an effective theory of what the model computes, and can be used to predict and steer it.

The first saga built the method in X_eTaL, with hand-derived gradients, and tested it on simulated systems whose physics is known. On a gas, RET's macrostate was far more predictable from itself than any baseline's, but it did not carry temperature or momentum. Being predictable and being about the physics came apart.

The second saga is the native lab, in Rust on the GPU, checked against the X_eTaL version. It has trained the paper's run on Pythia-160M, and is now reproducing the paper's numbers. The first are close. At a planted scene change in a story, the paper's contrast is 0.643 and this run's is 0.621, against 0.082 for the raw hidden states. Closure, how well the macrostate predicts its own next value, is 0.94 on both the Pile and TinyStories, inside the paper's range. The comparisons with the baselines are still running.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Plato's Key, in X_eTaL-manifolds

<figure class="zoomable outdent-right">
<img src="{{ '/assets/images/posts/dl-progress-plato-alignment.webp' | relative_url }}" class="no-invert" alt="Three panels of points: donor points, the recipient after a quarter turn and a 2.5 times scale, where both fits land on the held-out probes, and a mirrored recipient, where the closed-form rotation misses the probes and the SVD fit still finds them">
<figcaption style="font-size: 0.85em;">The alignment demo's first check: a rotation fitted in closed form cannot undo a mirror; the SVD fit can. Click to enlarge.</figcaption>
</figure>

[X_eTaL-manifolds](https://github.com/softwarewrighter/X_eTaL-manifolds) explores where geometry meets machine learning. Its first saga, a set of [live explorers](https://softwarewrighter.github.io/X_eTaL-manifolds/) of optimization, of mixing across a stack of layers, and of vector fields and flows, closed this week.

Its next saga is [Plato's Key](https://hazyresearch.stanford.edu/blog/2026-11-25-platos-key), a research post that asks whether one language model can use another's representation in place of its own, with no training. It reads factual recall as a key-value lookup, where the key is the model's hidden state at the subject of a fact. It fits a rotation and a single scale between two models' keys on facts both know, then gives a model the other's key for a fact it has lost. The post presents this as functional evidence for [the Platonic representation hypothesis](https://arxiv.org/abs/2405.07987): that models trained separately converge toward a shared representation.

The starting point is a literate experiment I wrote in X_eTaL, an Org document of small runnable blocks. Two small networks are trained separately on the same 24 facts, the map between their keys is fitted on 18, and 6 are damaged in one network. In its one run, five facts were lost to the damage, and all five came back through the other network's keys. The saga, planned today, turns it into a live demo in two parts: first the alignment itself, on constructed examples with known answers; then the memory transfer over five seeds, beside controls (random rotations, shuffled pairs, random keys). The hypothesis was written down before any run, so that a null result counts as a result.

<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">
<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">
<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">
</div>

## Closing

The paper voted for next Tuesday's Zoom call is [Recursa: Toward Recursively Self-Improving Foundation Model Systems](https://arxiv.org/abs/2611.04035), and I will be starting work on that soon, in [X_eTaL-RSI](https://github.com/softwarewrighter/X_eTaL-RSI).

Other machine learning work is ongoing beside these four papers: we are adding more activation functions and optimizers, comparing algorithms, and looking into machine learning on an FPGA.

- **[X_eTaL-ML](https://github.com/softwarewrighter/X_eTaL-ML)**, the small models and ML libraries written in X_eTaL, has just finished a saga on in-context learning (a demo of a changed task learned by fine-tuning, by an adapter, or by a memory, and a timeline of its milestones). Its new saga adds optimizers, AdamW and then Muon, which orthogonalizes each weight matrix's update, with a live demo comparing them. It also brings gated layers into its network specs: SwiGLU, GEGLU, ReGLU and GLU, which its activations library already computes, become words a network can be written with. Then a small GPT's feed-forward layer, GELU today, is trained beside a SwiGLU one with the same number of weights.
- **[X_eTaL-fine-tuning](https://github.com/softwarewrighter/X_eTaL-fine-tuning)** is a guided laboratory for adapting a trained model, from a single weight to low-rank adapters, at three depths from beginner to advanced. Its latest track compared three kinds of skip connection at 12, 24 and 48 layers: at 48, the plain skip did not learn, and both mixed-stream forms did.
- **[X_eTaL-fpga](https://github.com/hardwarewrighter/X_eTaL-fpga)** turns X_eTaL programs into circuits on small Tang FPGA boards. It has just added an activation unit at 8 bits: ReLU and its hard relatives as logic, sigmoid, tanh, SiLU and GELU as tables, and a GLU gate; it is specified and checked, waiting for its run on the board. Gated recurrence (sigmoid and tanh gates) and a SwiGLU block, bit-exact with X_eTaL-ML, are planned after it. Its next saga plans a small mixture-of-experts vision transformer as circuits, bit-exact with an 8-bit model from X_eTaL-ML.
