---
layout: post
title: "Worth Reading #5: Logic and Self-Reference --- Hofstadter and Smullyan"
categories: [books, programming-history]
tags: [worth-reading, books, hofstadter, godel-escher-bach, strange-loops, self-reference, smullyan, to-mock-a-mockingbird, combinators, logic]
keywords: "books worth reading, Gödel, Escher, Bach, Douglas Hofstadter, strange loops, self-reference, To Mock a Mockingbird, Raymond Smullyan, combinators, combinatory logic"
abstract: "Fifth in the series on books worth reading: two on formal systems, taught through puzzles and play. Douglas Hofstadter's Gödel, Escher, Bach (1979), on recursion, self-reference and strange loops, and Raymond Smullyan's To Mock a Mockingbird (1985), combinatory logic as puzzles about birds."
series: "Worth Reading"
series_part: 5
date: 2026-12-02 00:15:00 -0800
books:
  - title: "Gödel, Escher, Bach: An Eternal Golden Braid"
    author: "Douglas Hofstadter"
    year: 1979
  - title: "To Mock a Mockingbird"
    author: "Raymond Smullyan"
    year: 1985
    url: "https://en.wikipedia.org/wiki/To_Mock_a_Mockingbird"
---

<!-- DRAFT (2026-11-02), Mike: "start a new blog post for thursday 11/5, influential books", then "maybe a new series, worth reading".
     Split into posts of 2 to 4 books, about 3 on average, one a week; more books coming (Mike, 2026-11-02). Added the same day at
     Mike's request: Loosely Coupled (Doug Kaye, RDS Press, 2003), The Timeless Way of Building (Alexander, 1979), Gödel, Escher, Bach
     (Hofstadter, 1979); SICP (Abelson and Sussman, 1985), 2026-11-03, when the languages post split into logic (GEB, Mockingbird) and building languages (Loeliger, SICP, AMOP); Flow-Based Programming (Morrison, VNR 1994, first edition), added to #4 on 2026-11-05; Design Thinking (Rowe, 1987), placeholder in #2 on 2026-11-05; Your Code as a Crime Scene (Tornhill, 2015) and Design Patterns for Object-Oriented Software Development (Pree, 1995), both 2026-11-03, when #3 split into the pattern books and the coupling books; The Art of the Metaobject Protocol (Kiczales, des Rivières, Bobrow, 1991), added to the languages post 2026-11-03; Alexander's two books split from Design Patterns and Loosely Coupled. Within each post the books are in order
     of first publication until Mike reorders them by when he read them. What each book taught him is Mike: TODO; do not add reasons
     he has not given. Links point only to published posts that already cite the book or its subject. Lead image: Mike's block-godel-mockingbird (Downloads, 2026-11-03), no-invert. -->

<img src="{{ '/assets/images/posts/block-godel-mockingbird.webp' | relative_url }}" class="post-marker no-invert" alt="An Escher-like maze of impossible staircases and arches, with birds, trees and small figures climbing through it" style="width: 205px;">

The [prior post](/2026/11/25/worth-reading-loosely-coupled-crime-scene/) in this series was about components, coupling and code forensics. While I find most technical books to be informative, today's post is about books that were entertaining and fun, too.

<!--more-->

<div class="resource-box" markdown="1">

| Book | Author(s), year |
|----------|------|
| **Gödel, Escher, Bach** | Douglas Hofstadter, 1979 |
| **To Mock a Mockingbird** | Raymond Smullyan, 1985 |
| **The series** | [Worth Reading: every post](/series/#worth-reading) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Gödel, Escher, Bach

<figure class="zoomable" style="float: left; width: 90px; margin: 0.3em 1.2em 0.4em 0;">
<img src="{{ '/assets/images/posts/cover-godel-escher-bach.webp' | relative_url }}" class="no-invert" alt="The cover of Gödel, Escher, Bach: An Eternal Golden Braid by Douglas R. Hofstadter, cream title on navy over a lit cube whose shadows spell G, E and B">
</figure>

Douglas Hofstadter, *Gödel, Escher, Bach: An Eternal Golden Braid* (1979). Formal systems, recursion and self-reference, told through Gödel's incompleteness theorem, Escher's drawings and Bach's canons, with dialogues between the chapters. Its "strange loops" are systems that refer to themselves, like a [Forth that rebuilds itself](/2026/10/24/embedded-forth-from-forth/) or the [Sage bird](/2026/09/21/rabbit-hole-sage-y-combinator/). Recursion is one of its threads: [Array Languages #1](/2026/10/07/array-languages-xetal/#recursion-six-ways) writes one recursive function, factorial, six ways, from a function that calls its own name to the Y combinator.

I grew up in a family that appreciated Bach and Escher. When I found this book, I started gaining an appreciation for Gödel. This book opened up possibilities and contributed to my ongoing curiosity about many subjects.

## To Mock a Mockingbird

<figure class="zoomable" style="float: left; width: 90px; margin: 0.3em 1.2em 0.4em 0;">
<img src="{{ '/assets/images/posts/cover-to-mock-a-mockingbird.webp' | relative_url }}" class="no-invert" alt="The cover of To Mock a Mockingbird and Other Logic Puzzles by Raymond Smullyan, a yellow bird among pine trees and speech bubbles of shapes and hearts, on graph paper">
</figure>

Raymond Smullyan (1985). Combinatory logic as puzzles about an enchanted forest of birds. Its birds have flown through this blog: the [Sage](/2026/09/21/rabbit-hole-sage-y-combinator/), the [Phoenix](/2026/10/19/rabbit-hole-phoenix-combinator/), the [birds in APLSV](/2026/09/24/tbt-aplsv-birds-tttml/), and [in APL, Lisp and Forth](/2026/10/29/why-i-use-apl-lisp-forth/).

Mockingbird is a book I discovered in retirement. I'd been learning Haskell and Rust, and embracing functional programming. I was learning more about lambda calculus and trying to learn category theory. This introduction to combinators was very appealing, and it took me a while to see [these concepts in action](/2026/10/29/why-i-use-apl-lisp-forth/#one-idea-three-languages-the-birds).

I've since used combinator implementations to dogfood my programming languages. At least one combinator required me to add a language feature: the Sage bird requires X_eTaL to support lazy argument evaluation, so that recursion can end properly (see the section "Laziness, only where asked for" in [Array Languages #16](/2026/10/22/array-languages-xetal-language-history/#laziness-only-where-asked-for)).

## Closing

<figure class="zoomable outdent-right" style="width: 160px;">
<img src="{{ '/assets/images/posts/block-entertaining-fun.webp' | relative_url }}" class="no-invert" alt="A painting of three teacups with faces playing chess on a tilted board, among melting pocket watches, floating keys and stars">
</figure>

I'd love to find more books like these. Future posts in this series will cover some other books that are also fun and entertaining.
