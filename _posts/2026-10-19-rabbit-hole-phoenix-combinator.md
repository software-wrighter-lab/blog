---
layout: post
title: "Rabbit-hole #7: The Phoenix Combinator, and Why X_eTaL Brackets Its Forks"
categories: [rabbit-hole, programming-languages, deep-dive]
tags: [rabbit-hole, phoenix, birds, aviary, xetal, x-etal, apl, j, haskell, lisp, racket, clojure, bqn, tacit, point-free, trains, fork, combinators, leetcode, gcd]
keywords: "LeetCode 1979, find greatest common divisor of array, gcd min max, APL train, J fork, J hook, Haskell liftM2 point-free, Racket gcd, Clojure gcd, X_eTaL train, fork combinator, S' combinator, phoenix, tacit programming"
abstract: "LeetCode 1979 asks for the greatest common divisor of an array's smallest and largest numbers. Conor Hoekstra solved it in sixteen languages; here it is in five, APL, J, Haskell, Lisp and X_eTaL, all asking for the same shape: one argument handed to two functions, their results to a third. APL and J write that fork as three functions side by side; X_eTaL needs brackets around them. This post is about why. Along the way the fork becomes a bird: Curry's Phoenix, just added to X_eTaL's Combinators library."
series: "Down the Rabbit-Hole"
series_part: 7
date: 2026-10-19 00:15:00 -0700
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
video_urls:
  - "https://www.youtube.com/watch?v=UVUjnzpQKUo"
  - "https://www.youtube.com/watch?v=LWgcukcpo9A"
video_titles:
  - "code_report: 1 Problem, 16 Programming Languages"
  - "code_report: 1 Problem, 5 Programming Languages"
---

<!-- DRAFT (2026-10-19), from a conversation with an agent about GCD in X_eTaL. Series: Down the Rabbit-Hole #7 (after #6, the Sage Bird: the same aviary).
     X_eTaL: run with xetal at X_eTaL 87cc1031 (clean build) and X_eTaL-libraries 357849b (Numbers), shown as xetal render draws it.
     Note: xetal run prints each statement's value; the conversation's p_rint! lines printed twice for that reason, not a quirk.
     APL: GNU APL 2.0 ran the lambda; it rejects the train (SYNTAX ERROR: APL2 has no trains). The train is code_report's (Dyalog),
     not run here. J: J 9.7.1 ran code_report's fork and the two-verb hook. Haskell, Racket, Clojure, BQN: code_report's files,
     quoted, not run here.
     Phoenix: c:P_hi from X_eTaL 9e667493 (step 156), with atop trains as its arguments, run (2 1 3) and linted with a clean
     build of 0b427a30.
     Lead image: Mike's block-phoenix.jpg (2026-10-19; replaced the screenshot of the five solutions), dark, not inverted. -->

<img src="{{ '/assets/images/posts/block-phoenix.webp' | relative_url }}" class="post-marker no-invert" alt="" style="width: 205px;">

[LeetCode 1979](https://leetcode.com/problems/find-greatest-common-divisor-of-array/) is a small problem: given an array of numbers, return the greatest common divisor of its smallest and its largest. For `2 5 6 9 10` that is the GCD of 2 and 10, which is 2. (Not the GCD of the whole array, which is 1: the title says "of array", but the problem means its two extremes.)

<!--more-->

In 2021 Conor Hoekstra solved it in [sixteen languages](https://www.youtube.com/watch?v=UVUjnzpQKUo) on his code_report channel, with each solution [on GitHub](https://github.com/codereport/LeetCode). I asked an agent how to write it in X_eTaL, and the answer turned into a question about notation: why does X_eTaL need brackets for something APL and J write with no brackets at all?

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **The problem** | [LeetCode 1979: Find Greatest Common Divisor of Array](https://leetcode.com/problems/find-greatest-common-divisor-of-array/) |
| **Sixteen languages** | code_report: [1 Problem, 16 Programming Languages](https://www.youtube.com/watch?v=UVUjnzpQKUo) and [the follow-up](https://www.youtube.com/watch?v=LWgcukcpo9A); the solutions in [codereport/LeetCode](https://github.com/codereport/LeetCode) (`0255_Problem_1.*`) |
| **X_eTaL** | [Numbers](https://github.com/softwarewrighter/X_eTaL-libraries/blob/main/libs/Numbers/src/Numbers.xtl) (`g_cd`), and trains in [lang-choices.md](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/lang-choices.md) (TR1 to TR4) |
| **The series** | [Array Languages #1: X_eTaL](/2026/10/07/array-languages-xetal/) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## APL and J: three functions side by side

In APL `∨` is GCD (on Booleans it is "or", and GCD is how it generalizes). Hoekstra's solution:

```text
findGCD ← ⌈/∨⌊/
```

Three functions in a row, `⌈/` (the largest), `∨` and `⌊/` (the smallest), with nothing between them, form a *train*. A train of three is a fork: `(f g h) x` is `(f x) g (h x)`. That works in Dyalog APL. It does not work in the APL2 dialect that GNU APL implements, which has no trains; there the three are read as ordinary functions and the line is a `SYNTAX ERROR`. The explicit form runs in both:

```text
      {(⌈/⍵)∨⌊/⍵} 2 5 6 9 10
2
```

Trains come from J, where the hook and the fork first appeared (from Iverson and McDonnell's "Phrasal Forms", 1989), and J has the same fork in ASCII: `>./` is the largest, `<./` the smallest, `+.` GCD:

```text
   findGCD =. <./+.>./
   > findGCD each (<2 5 6 9 10),(<7 5 6 8 3),<3 3
2 1 3
```

The fork is not marked anywhere. What makes the three functions a fork is that they are three functions with nothing after them, and how many there are matters: in J two functions side by side are a *hook*, `(f g) y` is `y f (g y)`, a different combinator. So `(<./ >./) 2 5 6 9 10` is not the smaller of the largest; it is each number's smaller with 10:

```text
   (<./ >./) 2 5 6 9 10
2 5 6 9 10
```

BQN, Hoekstra's third array language, has the same fork, `⌈´GCD⌊´`, with a GCD it defines first, since BQN has no GCD primitive.

## Haskell: liftM2

```haskell
import Control.Monad (liftM2)

findGCD = liftM2 gcd minimum maximum
```

There is no argument at all. For functions, `liftM2 f g h` is the function `\x -> f (g x) (h x)`: give the same `x` to `g` and to `h`, then combine their results with `f`. Here that is `gcd (minimum xs) (maximum xs)`. It is the same fork as APL's and J's, and combinatory logic has names for it too: the S' combinator, or Curry's Phoenix.

## Lisp: naming the argument

The direct solution names the array and says what to do with it. Hoekstra's Racket:

```racket
(define (find-gcd nums)
  (gcd (apply min nums)
       (apply max nums)))
```

His Clojure is the same, with `gcd` from `clojure.math.numeric-tower`. Nothing here is hard to read, and `nums` appears twice: once for the smallest, once for the largest. The forks above are ways of not writing that name.

## X_eTaL: the same fork, in brackets
{: .pos-right}

<div class="aside-box outdent-left" markdown="1">
**New: the Phoenix.** The fork is also a bird, Curry's Phoenix, just added to X_eTaL's Combinators library as `ᶜP̲hi` ([9e66749](https://github.com/softwarewrighter/X_eTaL/commit/9e667493)). With it the solution reads like Haskell's `liftM2 gcd minimum maximum`:

<pre style="white-space: pre-wrap; font-size: 0.85em;"><code>"n:" u̲se&lt; "Numbers"
"c:" u̲se&lt; "Combinators"
'ⁿg̲cd '['m̲in r̲/ i̲d] '['m̲ax r̲/ i̲d] ᶜP̲hi 2 5 6 9 10</code></pre>

A bird takes quoted functions, and a quote touches one name, a lambda or a train, so each reduction is wrapped in a train: `['m̲ax r̲/ i̲d]` is an atop, the largest of the array itself (`i̲d` is the identity).
</div>


X_eTaL's GCD is in the Numbers library, Euclid's algorithm applied item by item:

```xetal
ʰe̲uclid ← { a b → b = 0 ? a̲bs a◆ b ʰe̲uclid a m̲od b }
ˡg̲cd ← { a b → a 'ʰe̲uclid e̲ach b }
```

Imported under the alias `n:` (the importer chooses it; `n:` for Numbers), `12 ⁿg̲cd 8 9 10 0` gives `4 3 2 12`. The LeetCode function, naming its argument as the Lisp does:

```xetal
"n:" u̲se< "Numbers"
ᵘf̲indGcd ← { nums → ('m̲in r̲/ nums) ⁿg̲cd 'm̲ax r̲/ nums }
```

and as a fork, with no name for the argument:

```xetal
"n:" u̲se< "Numbers"
ᵘf̲indGcd ← ['m̲in r̲/ ⁿg̲cd 'm̲ax r̲/]
ᵘf̲indGcd 2 5 6 9 10
ᵘf̲indGcd 7 5 6 8 3
ᵘf̲indGcd 3 3
```

```text
2
1
3
```

`'m̲in r̲/` is the minimum reduction (a quoted function given to reduce), `'m̲ax r̲/` the maximum, and `ⁿg̲cd` combines them. Both versions pass the linter without a finding. Take the brackets away and the line is an error:

```xetal
error[type-mismatch]: expected a number, found Int -> Int
 --> c.xtl:2:1
  |
2 | 'm_in r_/ n:g_cd 'm_ax r_/ 2 5 6 9 10
  | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  |           --------------------------- this is an Int -> Int
  = help: this is a function still waiting for an argument: give it one, or quote it ('f_) to pass the function itself
```

## Why the brackets

Without brackets X_eTaL reads that line the only way it reads any line: right to left, each function applied to what is on its right. `'m̲ax r̲/` takes the array and gives 10. `ⁿg̲cd` takes 10 as its right argument and is still waiting for its left one, and nothing gives it one. There is no second reading to fall back on.

That is a choice. A fork needs one thing that plain application cannot do: hand the *same* argument to two functions. Composition does not need it. In X_eTaL `n̲eg a̲bs -5` is already "negate the absolute value", with no brackets, because each function takes the result of the one on its right. Duplicating the argument is the new part, and every language above marks it somehow. APL and J mark it by position: three functions in a row, with no argument between them, are given a meaning they do not have anywhere else, and two in a row are given yet another. Haskell calls `liftM2`, and X_eTaL can call the Phoenix. The Lisp names the argument and writes the name twice.

X_eTaL marks the fork with brackets ([TR1](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/lang-choices.md)): `[F G H] x` is `(F x) G (H x)`. The brackets also settle what two functions mean. In X_eTaL `[F G] x` is `F (G x)`, as in BQN and Dyalog, not J's hook (TR2), and the same two functions in brackets give the smaller of the largest:

```xetal
ᵘf̲indGcd ← ['m̲in r̲/ 'm̲ax r̲/]
ᵘf̲indGcd 2 5 6 9 10
```

```text
10
```

Longer trains group from the right into forks (TR3), and a train turns into ordinary application before it runs, so the evaluator never sees one. One rule decides this: the language never chooses between two readings of the same text. A run of names means application, always, and the one construction that means something else is written so that it looks different.

<hr>

<div class="clearfix" markdown="1">

## Many ways to say it

<table style="table-layout: fixed; width: 100%;">
<colgroup><col style="width: 14%;"><col style="width: 50%;"><col style="width: 36%;"></colgroup>
<thead><tr><th>Language</th><th>Solution</th><th>The fork is</th></tr></thead>
<tbody>
<tr><td>APL (Dyalog)</td><td style="white-space: nowrap;"><code>⌈/∨⌊/</code></td><td>three functions in a row</td></tr>
<tr><td>J</td><td style="white-space: nowrap;"><code>&lt;./+.&gt;./</code></td><td>three functions in a row (two would be a hook)</td></tr>
<tr><td>Haskell</td><td style="white-space: nowrap;"><code>liftM2 gcd minimum maximum</code></td><td>a library function, <code>liftM2</code></td></tr>
<tr><td>Lisp (Racket)</td><td style="white-space: nowrap;"><code>(gcd (apply min nums) (apply max nums))</code></td><td>not point-free: names its argument twice</td></tr>
<tr><td>X_eTaL</td><td style="white-space: nowrap;"><code>{ nums → ('m̲in r̲/ nums) ⁿg̲cd 'm̲ax r̲/ nums }</code></td><td>not point-free: names its argument twice</td></tr>
<tr><td>X_eTaL</td><td style="white-space: nowrap;"><code>['m̲in r̲/ ⁿg̲cd 'm̲ax r̲/]</code></td><td>a train of three in brackets</td></tr>
<tr><td>X_eTaL</td><td style="white-space: nowrap;"><code>'ⁿg̲cd '['m̲in r̲/ i̲d] '['m̲ax r̲/ i̲d] ᶜP̲hi</code></td><td>the Phoenix, given trains</td></tr>
<tr><td>X_eTaL</td><td style="white-space: nowrap;"><code>'ⁿg̲cd '{ 'm̲in r̲/ ⍵ } '{ 'm̲ax r̲/ ⍵ } ᶜP̲hi</code></td><td>the Phoenix, given lambdas</td></tr>
</tbody>
</table>

The array languages are the shortest, and X_eTaL pays two characters for its brackets. In return, a row of names in X_eTaL always means the same thing, and counting the functions never changes it.

</div>

---

<p class="ed-note" style="font-size: 0.85em;"><em>[Ed. 2026/10/21: Listed Conor Hoekstra's two code_report videos in this post's metadata, so the post appears with them in the blog's Videos index; the post's text is unchanged. This post's <a href="https://github.com/software-wrighter-lab/blog/commits/main/_posts/2026-10-19-rabbit-hole-phoenix-combinator.md">history</a>.]</em></p>
<p class="ed-note" style="font-size: 0.85em;"><em>[Ed. 2026/10/26: added color syntax highlighting for the X_eTaL source. <a href="https://github.com/software-wrighter-lab/blog/commits/main/_posts/2026-10-19-rabbit-hole-phoenix-combinator.md">Post history</a>.]</em></p>
<p class="ed-note" style="font-size: 0.85em;"><em>[Ed. 2026/12/07: X_eTaL's Combinators library now takes a bird's functions in Smullyan's order, as written, so the Phoenix examples read <code>'ⁿg̲cd '['m̲in r̲/ i̲d] '['m̲ax r̲/ i̲d] ᶜP̲hi</code>, Phi gcd min max, word for word Haskell's <code>liftM2 gcd minimum maximum</code>. They were written <code>'['m̲ax r̲/ i̲d] '['m̲in r̲/ i̲d] 'ⁿg̲cd ᶜP̲hi</code>, the functions in reverse, which now fails to type-check; the result is still 2. <a href="https://github.com/softwarewrighter/X_eTaL/pull/206">X_eTaL change</a>; <a href="https://github.com/software-wrighter-lab/blog/commits/main/_posts/2026-10-19-rabbit-hole-phoenix-combinator.md">Post history</a>.]</em></p>
