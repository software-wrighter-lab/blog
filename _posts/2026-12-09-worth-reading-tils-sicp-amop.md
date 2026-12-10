---
layout: post
title: "Worth Reading #6: Building Languages --- Loeliger, SICP and AMOP"
categories: [books, programming-history]
tags: [worth-reading, books, forth, threaded-interpretive-languages, loeliger, sicp, scheme, metacircular-evaluator, amop, metaobject-protocol, clos, common-lisp]
keywords: "books worth reading, Threaded Interpretive Languages, R. G. Loeliger, Forth, inner interpreter, Structure and Interpretation of Computer Programs, SICP, Abelson, Sussman, Scheme, metacircular evaluator, The Art of the Metaobject Protocol, AMOP, Gregor Kiczales, CLOS, Common Lisp"
abstract: "Sixth in the series on books worth reading: three on building a language from a small core. R. G. Loeliger's Threaded Interpretive Languages (1981), a Forth-like language from the inner interpreter up; Abelson and Sussman's Structure and Interpretation of Computer Programs (1985), which ends by writing Scheme in Scheme; and Kiczales, des Rivières and Bobrow's The Art of the Metaobject Protocol (1991), a Lisp object system a program can reshape from inside."
series: "Worth Reading"
series_part: 6
date: 2026-12-09 00:15:00 -0800
books:
  - title: "Threaded Interpretive Languages"
    author: "R. G. Loeliger"
    year: 1981
  - title: "Structure and Interpretation of Computer Programs"
    author: "Harold Abelson, Gerald Jay Sussman"
    year: 1985
  - title: "The Art of the Metaobject Protocol"
    author: "Gregor Kiczales, Jim des Rivières, Daniel G. Bobrow"
    year: 1991
---

<img src="{{ '/assets/images/posts/logo-til-sicp-amop.webp' | relative_url }}" class="post-marker no-invert" alt="Gothic towers and staircases built of glowing code, wrapped in ribbons of light and geometric symbols" style="width: 205px;">

Early in my professional programming career I used an internal IBM system development language, PL/AS, that supported executable macros (code that runs at compile time). I've always preferred languages that have this capability, especially Lisp. So these books were very interesting to me to learn more about Lisp (Scheme) and metaprogramming. The [prior post](/2026/12/02/worth-reading-geb-mockingbird/) in this series was about logic and self-reference.

<!--more-->

<div class="resource-box" markdown="1">

| Book | Author(s), year |
|----------|------|
| **Threaded Interpretive Languages** | R. G. Loeliger, 1981 |
| **Structure and Interpretation of Computer Programs** | Abelson and Sussman, with Julie Sussman, 1985 |
| **The Art of the Metaobject Protocol** | Kiczales, des Rivières, Bobrow, 1991 |
| **The series** | [Worth Reading: every post](/series/#worth-reading) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## Threaded Interpretive Languages

<figure class="zoomable" style="float: left; width: 90px; margin: 0.3em 1.2em 0.4em 0;">
<img src="{{ '/assets/images/posts/block-til-book.webp' | relative_url }}" class="no-invert" alt="Threaded Interpretive Languages by R. G. Loeliger: a cream dust jacket with the title in red over a starry black panel of stacked gray blocks labeled DOUBLE, plus and DUPLICATE, linked by threads">
</figure>

R. G. Loeliger, *Threaded Interpretive Languages: Their Design and Implementation* (BYTE Books, 1981). How to build a Forth-like language from an inner interpreter up, on a small machine. My own Forths are [here](/2026/10/24/embedded-forth-from-forth/) and [here](/2026/04/20/embedded-forth-self-hosting-spectrum/).

I've always been fascinated with building up more powerful expressions by combining simpler ones. Separating the what from the how is important to me, when producing understandable code. Forth is an elegant way of composing reusable primitives into higher-level building blocks.

## Structure and Interpretation of Computer Programs

<figure class="zoomable" style="float: left; width: 90px; margin: 0.3em 1.2em 0.4em 0;">
<img src="{{ '/assets/images/posts/block-sicp-book.webp' | relative_url }}" class="no-invert" alt="The second edition of Structure and Interpretation of Computer Programs: a purple cover with a red panel showing two robed figures and a glowing lambda">
</figure>

Harold Abelson and Gerald Jay Sussman, with Julie Sussman, *Structure and Interpretation of Computer Programs* (MIT Press, 1985; second edition 1996), known as SICP. Programming taught in Scheme, ending in interpreters: a metacircular evaluator, Scheme written in Scheme, then a register machine and a compiler for it. I've wanted to write a Lisp [since I first read it decades ago](/2026/04/03/bucket-list-software-tools-landing-page/).

This book changed the way I thought about coding and helped me learn recursion. Again, composing reusable smaller functions in Scheme helps when separating the what from the how.

## The Art of the Metaobject Protocol

<figure class="zoomable" style="float: left; width: 90px; margin: 0.3em 1.2em 0.4em 0;">
<img src="{{ '/assets/images/posts/block-amop-book.webp' | relative_url }}" class="no-invert" alt="The Art of the Metaobject Protocol: a cream cover in blackletter, framed by an illuminated medieval border with a large decorated initial and a small scene of figures in a room">
</figure>

Gregor Kiczales, Jim des Rivières and Daniel G. Bobrow, *The Art of the Metaobject Protocol* (MIT Press, 1991), known as AMOP. The Common Lisp Object System, opened up: its classes, generic functions and methods are themselves objects, and a program can change how the language behaves by extending them. The book builds a small version of CLOS to show how.

Later in my career, object-oriented programming was the fashion, and I was always looking for ways to use more powerful abstractions and metaprogramming. Early on I preferred delegation and composition over the more brittle inheritance approach.

## Closing

From PL/AS's executable macros to Lisp, what has held my interest is code that writes code. Object orientation matters less to me now, since I prefer functional programming, but control over what runs where and when still matters a great deal. These three books made an impression, and each one made me a better programmer.
