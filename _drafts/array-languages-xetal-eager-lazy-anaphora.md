---
layout: post
title: "Array Languages #32: Eager by Default, Lazy on Request, and Macros That Say \"it\""
categories: [programming-languages, array-languages, video]
tags: [array-languages, xetal, x-etal, eager-evaluation, lazy-evaluation, strict-evaluation, call-by-need, call-by-name, thunks, macros, hygiene, anaphora, anaphoric-macros, apl, apl2, bqn, j, k, uiua, haskell, rust, lisp, common-lisp, scheme, racket, clojure, javascript]
keywords: "eager evaluation, lazy evaluation, strict evaluation, non-strict, call-by-need, call-by-name, thunk, delay and force, lazy parameter, X_eTaL tilde, escape hatch, seq, bang patterns, lazy sequences, Lisp macros, special forms, fexpr, hygiene, gensym, anaphoric macro, aif, it, syntax parameters, APL, APL2, BQN, J, K, Uiua, Haskell, Rust, Common Lisp, Scheme, Clojure, JavaScript"
abstract: "Thirty-second in the Array Languages series: episode 12 of the video series that teaches array programming with X_eTaL. X_eTaL evaluates every argument before a call, as almost every language does, and has one escape hatch: a lambda parameter marked ~ is evaluated on first use, at most once. That one mark is enough to add your own unless as an ordinary function, and to run the textbook Y combinator. Here is how APL, APL2, BQN, J, K, Uiua, Haskell, Rust, Common Lisp, Scheme, Clojure and JavaScript decide what to evaluate and when, how each lets you change it (or doesn't), and a related question macros raise: can a macro bind a name, such as it, for the code you hand it?"
series: "Array Languages"
series_part: 32
date: 2026-12-09 00:15:00 -0800
video_url: "https://www.youtube.com/watch?v=iJ-KiYzKKgs"
video_title: "Eager and Lazy: Lazy on Request, and Macros That Say It: Array Languages #12"
repo_urls:
  - url: "https://github.com/softwarewrighter/X_eTaL"
    title: "X_eTaL"
  - url: "https://github.com/softwarewrighter/X_eTaL-video"
    title: "X_eTaL-video"
books:
  - title: "On Lisp"
    author: "Paul Graham"
    year: 1993
    url: "https://paulgraham.com/onlisp.html"
  - title: "Structure and Interpretation of Computer Programs"
    author: "Harold Abelson and Gerald Jay Sussman"
    year: 1985
    url: "https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/index.html"
---

<!-- DRAFT (2026-12-07), Mike asked: "start a new draft scheduled tentatively for today, on Eager vs Lazy Evaluation", then: "the discussion is about X_eTal using eager evaluation by default with an 'escape hatch' for lazy evaluation. Discuss how other languages evaluate and if they have a way to change the default behavior (like Lisp macros). The 'other languages' should include APL, APL2, BQN, J, K, UIUA, Haskell, Rust, Lisp, and JavaScript." Then: anaphora (aif in Lisp) and how each language can or cannot support it; add Scheme; add Clojure; a table of eager languages, one of lazy languages, one of anaphora. Lead image: block-eager-lazy (Mike).
Series: Mike, 2026-12-07: "the eager/lazy draft is for an AL series ... Tomorrow is checking video. Wednesday is eager/lazy/anaphora video and worth reading next." So: Array Languages #32, the companion of video episode 12 (episode 11, checking, is AL #31 on 12/08), Wed 12/09. Was Rabbit-hole #10. Episode 12 is in X_eTaL-video, narrated and rendered for review (67f5996, 4:27; music a85aaf3), published 12/09 (https://www.youtube.com/watch?v=iJ-KiYzKKgs): video_url, video_title and the Video row set. Checked against its narration and examples (12/07): added the video's if (eager and lazy), the i_f< guard and its expansion, the aif use line and its SBCL result, the w_ith< doc lines and the shadows-anaphor error, and its next-time preview and exercise. Kept unless (Mike's choice) as the post's main example; the video teaches if.
Run here: every X_eTaL block (X_eTaL-video's pinned bin/xetal, dec771ee; rendered by it), BQN (CBQN), J (jconsole), K (ngn/k), Uiua 0.19.1, Rust (rustc), JavaScript (node); outputs shown are theirs.
Common Lisp aif run with SBCL 2.6.11 (found 42; missing for an absent key). NOT run (no interpreter here): APL/APL2 (GNU APL hung in script mode), Haskell, Scheme/Racket, Clojure. Those snippets are standard forms; TODO check them on a machine that has them, or mark them.
X_eTaL sources: docs/lang-choices.md E1-E4 (evaluation), G1 (guards), MC14 (i_f<), MC30 (hygiene by choice, ## binds:, []G_ENSYM, shadows-anaphor); lib/Macros.xtlm w_ith< and t_wice<.
Closing: Mike chose suggestions 5, 1, 2, 3 in that order (2026-12-07). TODO: Mike's opening. Third parties: none named beyond book authors and language names. -->

<img src="{{ '/assets/images/posts/block-eager-lazy.webp' | relative_url }}" class="post-marker no-invert" alt="A beaver gnawing a stick beside a sloth hanging on a mossy branch, in a green forest" style="width: 205px;">

When a function is called, are its arguments worked out first, or only when the function needs them? Most languages answer "first", and are called eager, or strict. A few answer "when needed", and are called lazy. X_eTaL is eager, with one escape hatch: a parameter can ask to be lazy. This post looks at that choice next to a dozen other languages, how each one lets you change its default, and a question that comes with macros, the strongest way to change it: can a macro give a name, such as `it`, to the code you hand it?

<!--more-->

<div class="resource-box" markdown="1">

| Resource | Link |
|----------|------|
| **Video** | [Eager and Lazy: Lazy on Request, and Macros That Say It: Array Languages #12](https://www.youtube.com/watch?v=iJ-KiYzKKgs)<br>[![Video](https://img.youtube.com/vi/iJ-KiYzKKgs/mqdefault.jpg){: .video-thumb}](https://www.youtube.com/watch?v=iJ-KiYzKKgs) |
| **All the videos** | [X_eTaL-video's page](https://softwarewrighter.github.io/X_eTaL-video/) |
| **Language** | [X_eTaL](https://github.com/softwarewrighter/X_eTaL), [playground](https://softwarewrighter.github.io/X_eTaL/) |
| **Design notes** | [Language choices](https://github.com/softwarewrighter/X_eTaL/blob/main/docs/lang-choices.md) (evaluation: E1 to E4; macros: MC30) |
| **Related posts** | [Rabbit-hole #6: The Sage Bird](/2026/09/21/rabbit-hole-sage-y-combinator/), [Array Languages #29: Functions as Values](/2026/12/04/array-languages-xetal-video-functions/), [Array Languages #31: Check It, Types and Lints](/2026/12/08/array-languages-xetal-video-check/) |
| **Books** | [On Lisp](https://paulgraham.com/onlisp.html) (anaphoric macros), [SICP](https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/index.html) (streams, delay and force) |
| **The series** | [Array Languages: every post](/series/#array-languages) |
| **Comments** | [Discord](https://discord.com/invite/Ctzk5uHggZ) |

</div>

## X_eTaL: eager, with a tilde

X_eTaL evaluates the function first, then its arguments, right to left, as APL does: in `x f y`, `f`, then `y`, then `x`. So this prints 2, then 1:

```xetal
_ ← (p̲rint! 1) + p̲rint! 2
```

### Adding unless

Many languages have `if`, `then` and `else` built into their syntax. What if you want to add one of your own, such as `unless`: run this, unless that holds? Write `unless` as an ordinary function and it fails in any eager language, because the body is evaluated at the call, before `unless` can look at the condition. There are two ways around that: delay the argument, or rewrite the code before it runs. X_eTaL has both.

The first is a mark on a parameter. A lambda parameter written with a `~` in front is lazy: its argument isn't evaluated at the call, but on first use in the body, and then remembered (call-by-need). If the body never uses it, it is never evaluated. So `unless` can be a function whose body parameter is lazy. The two functions below differ only in a tilde, and `ᵘs̲hare` is a function that divides by zero when it is given 0:

```xetal
ᵘu̲nless ← { c ~b → c ? @◆ b◆ @ }
ᵘe̲ager ← { c b → c ? @◆ b◆ @ }
ᵘs̲hare ← { n → p̲rint! 100 ÷ n }
n ← 0
(n = 0) ᵘu̲nless ᵘs̲hare n                  ⍝ @: ᵘs̲hare is never called
m ← 4
(m = 0) ᵘu̲nless ᵘs̲hare m                  ⍝ prints 25.0
(n = 0) ᵘe̲ager ᵘs̲hare n                   ⍝ error[division-by-zero]
```

Read `c ? @◆ b◆ @` as: if `c` holds, give `@` (nothing) and stop; else run `b`, then give `@`. With the tilde, `ᵘs̲hare n` is held back until the body uses `b`, and when `n` is 0 it never does. Without it, `ᵘs̲hare n` runs at the call, and the division by zero stops the program before `ᵘe̲ager` can look at its condition.

The video makes the same point with an `if` of its own (a separate program, so the names are its own). Without tildes, both branches print before it chooses; with them, only the chosen one does:

```xetal
ᵘe̲ager ← { c a b → c ? a ◆ b }
(̲1 ᵘe̲ager p̲rint! "then")̲ p̲rint! "else"      ⍝ prints then, else; gives then
ᵘl̲azy ← { c ~a ~b → c ? a ◆ b }
(̲1 ᵘl̲azy p̲rint! "then")̲ p̲rint! "else"       ⍝ prints then; gives then
```

The second is a macro. X_eTaL's macros work on text, before the program runs. A macro is an ordinary X_eTaL function that takes the text written on each side of its call and returns new text, which replaces the call. X_eTaL's own `u̲nless<` is written that way, in its `lib/System.xtlm` (shown here without the trimming of spaces):

```xetal
ˢu̲nless< ← { cond body →
  "{ @ -> (" c̲at cond c̲at ") ? @; " c̲at body c̲at "; @ } @"
}
```

A call passes the condition and the body as code strings, and `xetal expand` shows what each call becomes: the same guard as the function above, written out in place.

```xetal
n ← 0
c"n = 0" u̲nless< c"p̲rint! 100 ÷ n"           ⍝ @
m ← 4
c"m = 0" u̲nless< c"p̲rint! 100 ÷ m"           ⍝ prints 25.0
```

```xetal
{ @ → (n = 0) ? @◆ p̲rint! 100 ÷ n◆ @ } @
{ @ → (m = 0) ? @◆ p̲rint! 100 ÷ m◆ @ } @
```

Outside Lisp, the other languages here split the same way. Rust adds syntax with a macro, run here:

```rust
macro_rules! unless {
    ($cond:expr, $body:block) => { if !$cond $body };
}
unless!(n == 0, { println!("{}", 100 / n); });   // nothing when n is 0
```

Scheme does it with `define-syntax` and `syntax-rules`. Haskell needs neither: its arguments are lazy already, so `unless` is a plain function in its standard library (`Control.Monad`). In K and the APLs, without macros or lazy parameters, the caller wraps the body in a function and `unless` calls it, or doesn't; so does plain JavaScript. JavaScript has no macros of its own, but a library can add them as a build step: [sweet.js](https://www.sweetjs.org/) reads JavaScript with macros in it and writes plain JavaScript, so `unless` becomes syntax there, before the program reaches the engine. The bundlers [Bun](https://bun.com/docs/bundler/macros) and [Parcel](https://parceljs.org/features/macros/) also have macros, but of another kind: a function imported `with { type: "macro" }` runs at build time and its result replaces the call. Its arguments must be known at build time (constants, or simple expressions of them), so it can compute a value ahead of time, but it can't take a body unevaluated, and so can't add `unless` or bind an `it`.

### Lazy, once

An argument nobody reads is never evaluated, and one read twice is evaluated once:

```xetal
ᵘk̲eep ← { a ~▁ → a }
7 ᵘk̲eep p̲rint! "never"                   ⍝ 7, and nothing printed
ᵘt̲wice ← { ~x → x + x }
ᵘt̲wice p̲rint! 21                         ⍝ prints 21 once; gives 42
```

`xetal type` gives `ᵘu̲nless` and `ᵘe̲ager` the same type, `(Truthy a, Any b) => a -> b -> Unit`, and the two `if`s the same type too, `(Truthy a, Any b) => a -> b -> b -> b`: laziness belongs to the function value at run time, not to its type. That is also why the function is evaluated before its arguments: only then does the evaluator know which of them to hold back.

The tilde also makes the textbook Y combinator work, which in an eager language normally loops forever (the subject of [Rabbit-hole #6](/2026/09/21/rabbit-hole-sage-y-combinator/)):

```xetal
ᵘY̲ ← { f̲ → f̲ ᵘY̲ 'f̲ }
ᵘF̲ ← { ~s̲elf n → n ≤ 1 ? 1◆ n × s̲elf n − 1 }
(̲ᵘY̲ 'ᵘF̲)̲ 5                                ⍝ 120
```

Take the `~` off `s̲elf` and the same program stops with `error[stack-overflow]: recursion is too deep`, because `ᵘY̲ 'ᵘF̲` is worked out before `ᵘF̲` can decide it doesn't need it yet.

A guard (`c ? a`) inside a lambda is the one built-in form that skips evaluation: it evaluates only the result it returns. The system macro `i̲f<` writes such a guard for you, as `u̲nless<` does, before the program runs:

```xetal
"1 > 0" i̲f< "p_rint! \"then\"; p_rint! \"else\""      ⍝ prints then; gives then
```

`xetal expand` shows the guard it wrote:

```xetal
{ @ → (1 > 0) ? p̲rint! "then"◆ p̲rint! "else" } @
```

Laziness lives in the parameter; macros live in the text.

## The eager languages

<figure class="zoomable" style="float: left; width: 130px; margin: 0.3em 1.2em 0.4em 0;"><img src="{{ '/assets/images/posts/block-beaver-dam.webp' | relative_url }}" class="no-invert" alt="A block print of an eager beaver building its dam of sticks in a forest river, on deckle-edged paper"></figure>

Every language in this list except Haskell evaluates a function's arguments before the call. Each still has a few built-in forms that don't (a conditional, and usually `and` and `or`), and each has some way for you to delay a value: pass a function instead of a value, and call it when the value is needed (a thunk).

| Language | Default | Built-in forms that skip evaluation | How you delay a value | Can you change what gets evaluated? |
|----------|---------|-------------------------------------|----------------------|-------------------------------------|
| APL (APL\360) | eager, right to left | branch (`→`) | a string, run with `⍎` | no macros; `⍎` builds code at run time |
| APL2 | eager, right to left | branch (`→`) | `⍎`; a defined operator takes a function | no macros |
| BQN | eager | guards `?` in a block; `◶` chooses a function to call | a block (function) | no macros |
| J | eager | `if.` and `select.` in explicit definitions; `@.` chooses a verb | a verb or a gerund | no macros; definitions can be built from strings |
| K (ngn/k) | eager | `$[c;t;f]` evaluates one branch | a lambda; `.` evaluates a string | no macros |
| Uiua | eager (a stack) | `⨬` (switch) calls one function | a function | yes, at compile time: index macros (`!`) and code macros (`^`) |
| Rust | eager | `if`, `match`, `&&`, `\|\|` | a closure (`unwrap_or_else`); iterators are lazy; `LazyLock` | yes: `macro_rules!` and procedural macros receive tokens, not values |
| Common Lisp | eager (applicative order) | special forms: `if`, `and`, `or`, `quote`, ... | `(lambda () ...)` | yes: `defmacro` receives the code unevaluated |
| Scheme | eager | special forms | `delay` and `force` (and `delay-force`) | yes: hygienic `syntax-rules`, `syntax-case` |
| Clojure | eager calls, lazy sequences | special forms | `delay`; `lazy-seq`; `map`, `filter`, `range` are lazy | yes: `defmacro` |
| JavaScript | eager | `?:`, `&&`, `\|\|`, `??` | an arrow function; generators | no macros in the language; a library can add them at build time ([sweet.js](https://www.sweetjs.org/), Babel plugins); Bun's and Parcel's "macros" run a function at build time and inline its value |
| X_eTaL | eager, function first, right to left | guards `?` in a lambda | a `~` parameter (call-by-need) | yes: text macros, before the program runs |

What eager means, in the languages here that ran: an argument the function throws away is still computed first.

```
BQN      •Show 7 {𝕨} •Show "never"        prints "never", then 7
J        echo 7 [ echo 'never'            prints never, then 7
K        {[a;b]a}[7;`0:"never"]            prints never, then 7
JS       k(7, console.log("never"))        prints never, then 7
Rust     keep(7, println!("never"))        prints never, then 7
```

And each one's way around it, also run:

```
BQN      {𝕩 ? •Show "then" ; •Show "else"} 1     prints "then" only
J        (g`f) @. ] 1                             calls f only
K        $[1;`0:"then";`0:"else"]                prints then only
Uiua     ⨬(&p"else"|&p"then") 1                   prints then only
Rust     (1..).map(|n| n * n).take(5)             [1, 4, 9, 16, 25] from an endless range
JS       function* nat() { ... }                  the first five of an endless generator
```

Two families stand out. The array languages (APL, APL2, BQN, J, K, Uiua) keep evaluation simple and predictable, and get their control from functions that take functions: choose a function, then call only that one. APL's laziness, where it has any, is in the implementation, not the language: Philip Abrams' "APL machine" (1970) kept arrays virtual, so a reverse or a take is an index change, and chains of element-wise operations are worked out together, one element at a time ("drag-along" and "beating"). X_eTaL's notes allow the same, since its values are immutable.

The Lisps get their control from macros. A Lisp function evaluates its arguments, but a macro gets the code of its arguments, unevaluated, and writes new code with it; `when`, `unless` and most of `loop` are macros. Older Lisps had a third kind, the fexpr (MacLisp's and Interlisp's `nlambda`), a function that receives its arguments unevaluated at run time. That is the closest relative of X_eTaL's `~` parameter: decided per function, at run time, not part of any type.

## The lazy languages

<figure class="zoomable" style="float: left; width: 130px; margin: 0.3em 1.2em 0.4em 0;"><img src="{{ '/assets/images/posts/block-sloth-sleeps.webp' | relative_url }}" class="no-invert" alt="A block print of a sloth asleep, smiling, hanging from a branch in a jungle of leaves"></figure>

Lazy by default is rarer, and each lazy language has a way back to eager, the mirror image of X_eTaL's tilde.

| Language | Default | How you ask for eager |
|----------|---------|-----------------------|
| Algol 60 | parameters are by name (re-evaluated at each use) | declare the parameter `value` |
| Miranda | lazy (call-by-need) | none in the language |
| Haskell | lazy (call-by-need) | `seq`, `$!`, bang patterns (`!x`), strict fields, `Strict` and `StrictData`, `deepseq` |
| Clean | lazy | strictness annotations (`!`) on arguments and fields |
| R | arguments are promises, evaluated on first use | `force()`; and `substitute()` reads the expression unevaluated |
| Clojure (sequences only) | `map`, `filter` and `range` are lazy, in chunks of 32 | `doall`, `dorun`, `vec`, `mapv` |

In Haskell, `const 7 undefined` is 7: the second argument is never looked at, so it never fails. An endless list is ordinary (`take 5 (map (^2) [1..])` is `[1,4,9,16,25]`). The cost shows up as memory: `foldl (+) 0 [1..10000000]` builds ten million unevaluated additions before doing any of them, which is why `foldl'`, the strict version, exists, and why "where do I need a bang?" is a question Haskell programmers ask and X_eTaL programmers don't. X_eTaL makes the opposite trade: eager everywhere, so cost and order are easy to see, and lazy only where a `~` says so.

## Anaphora: macros that say "it"

<figure class="zoomable" style="float: right; width: 130px; margin: 0.3em 0 0.4em 1.2em;"><img src="{{ '/assets/images/posts/block-cousin-it.webp' | relative_url }}" class="no-invert" alt="A block print of a figure covered head to floor in long hair, wearing a top hat and round dark glasses"></figure>

An anaphor is a word that refers back, as "it" does in English. Paul Graham's *On Lisp* made the anaphoric macro famous: `aif` is an `if` that names the value of its test `it`, so the branches can use it.

```lisp
(defmacro aif (test then &optional else)
  `(let ((it ,test))
     (if it ,then ,else)))

(setf (gethash 'answer table) 42)
(aif (gethash 'answer table)
     (format t "found ~a" it)
     (format t "missing"))
```

SBCL 2.6.11 prints `found 42`; ask for a key that isn't there and it prints `missing`.

This works because Common Lisp macros are not hygienic: the `it` the macro writes and the `it` in your code are the same symbol. The danger is the same fact, the other way round: a temporary name the macro writes can collide with one of yours, so careful macros use `gensym` for their own names and capture a name only on purpose. Scheme's answer was hygiene: names a `syntax-rules` macro writes are renamed so they can't collide, which makes `aif` impossible to write that way. The `it` it writes is not the `it` you wrote.

X_eTaL went from Scheme's answer to Common Lisp's (decided in October): a name a macro writes stays as written, a macro that wants a private name asks for one (`[]G_ENSYM`), and a macro that binds a name for your code says so in its documentation, `## binds: it`. Its Macros library has one, `w̲ith<`:

```xetal
"x:" u̲se< "Macros"
c"3 + 4" ˣw̲ith< c"it × it"                ⍝ 49
t ← 5
@ ˣt̲wice< c"t + 1"                        ⍝ 12
```

`xetal expand` shows what they wrote: `{ @ -> it := (3 + 4); it * it } @`, and, for `t̲wice<`, `{ @ -> g1:t := 2; g1:t * (t + 1) } @`, with its own `t` renamed so that yours is untouched. `w̲ith<` declares its anaphor in its documentation, in `lib/Macros.xtlm`:

```
## The text on the right with it bound to the value of the expression
## on the left (an anaphoric macro: it is meant for your text, declared
## below, so your text cannot bind an it of its own).
## binds: it
## takes: code code
```

So your text can't bind an `it` of its own. It is refused, instead of quietly meaning something else:

```
c"3 + 4" x:w_ith< c"it := 1; it"
error[shadows-anaphor]: it is bound by x:w_ith< for this text (## binds: it);
the text cannot bind it again: use another name
```

| Language | Can a macro bind `it` for your code? | How | Names bound for you anyway |
|----------|--------------------------------------|-----|----------------------------|
| Common Lisp | yes | `defmacro` is not hygienic; `gensym` for private names | `loop`'s `it` (`when x return it`) |
| Scheme | not with `syntax-rules`; yes with `syntax-case` | `datum->syntax`; in Racket, a syntax parameter | none |
| Clojure | yes, if you ask | syntax-quote qualifies symbols (`it` becomes `user/it`), so write `~'it` | `%`, `%1`, `%2` in `#(...)` |
| Haskell | only with Template Haskell | `mkName "it"` | GHCi's `it`, the last result |
| Rust | not with `macro_rules!` (hygienic for local names); yes with a procedural macro | the caller passes the name, or `Span::call_site()` | none |
| JavaScript | not in the language; with a build-time library, yes | sweet.js macros are hygienic, but can make a name in the caller's scope; a Babel plugin rewrites the syntax tree and can bind any name | `this`, `arguments` |
| APL, APL2 | no macros | dynamic scope: a called function sees its caller's names | `⍺`, `⍵`, `∇` in dfns (Dyalog) |
| BQN | no macros | | `𝕨`, `𝕩`, `𝕊`, `𝕗`, `𝕘` in blocks |
| J | no macros | | `x`, `y` (and `u`, `v`, `m`, `n`) in explicit definitions |
| K | no macros | | `x`, `y`, `z` in a lambda |
| Uiua | not applicable | values are on the stack, unnamed; there's nothing for `it` to name | none |
| X_eTaL | yes, declared | `## binds: it`; `[]G_ENSYM` for private names; `shadows-anaphor` | `⍵` and `⍺` in a shorthand lambda |

Scheme can still have `aif`; it just has to say so. In Racket the usual way is a syntax parameter, an `it` that means something only inside `aif`:

```racket
(require racket/stxparam)
(define-syntax-parameter it
  (lambda (stx) (raise-syntax-error #f "it is only for aif" stx)))
(define-syntax-rule (aif test then else)
  (let ([t test])
    (if t (syntax-parameterize ([it (make-rename-transformer #'t)]) then)
        else)))
```

And Clojure's syntax-quote makes the capture visible on the page:

```clojure
(defmacro aif [test then else]
  `(let [~'it ~test]
     (if ~'it ~then ~else)))
```

The column on the right is the array languages' version of the same idea, built in instead of written: every dfn, block and lambda binds `⍵`, `𝕩` or `x` for you, and nobody calls that unhygienic, because the language, not a macro, does it.

## In short, and next time
{: .pos-right}

<figure class="outdent-left" style="text-align: center;"><img src="{{ '/assets/images/posts/xetal-logo-yellow.webp' | relative_url }}" class="no-invert theme-light-only" alt="The X_eTaL logo" style="width: 160px;"><img src="{{ '/assets/images/posts/xetal-logo-yellow-dark.webp' | relative_url }}" class="no-invert theme-dark-only" alt="The X_eTaL logo" style="width: 170px;"></figure>

Eager by default is the common choice because it makes cost and order easy to see. Every language here needs some way out of it, for conditionals at least, and they differ mostly in how much of that way out they give you: a few built-in forms (JavaScript, K), functions that take functions (the array languages), thunks and lazy iterators (Rust, Scheme, Clojure), macros that rewrite code before it runs (the Lisps, Rust, Uiua, X_eTaL), or a mark on a parameter (X_eTaL's `~`, and Algol 60's `value` the other way round). Haskell starts from the other end and gives you ways back to eager. X_eTaL takes both of the strongest: a tilde for a lazy parameter, and text macros, which may bind an `it` for your code, as long as they say so.

Episode 13 is about reading a program. `xetal fmt` writes every bracket out:

```xetal
2 3 r̲eshape r̲ange 6 c̲at 7
(2 3 r̲eshape (r̲ange (6 c̲at 7)))
```

`xetal --box run` draws an array with its shape:

```
┌→────┐
↓1 2 3│
│4 5 6│
└~────┘
```

And `xetal debug` steps in, over, out, and back.

Before then, the episode's exercise: write an `if` of your own, with tildes. Then take one tilde away, and see what prints.

## Conclusion
{: .pos-left}

<div class="aside-box outdent-right wide" markdown="1">

Eager by default, lazy when you ask, and macros when neither is enough. And if a macro binds `it` for you, it has to say so.

</div>

Most days, eager is what you want: you can see what runs and when. The tilde is for the few times you don't want that, such as a branch that shouldn't run, a value that might never be needed, or a recursion that has to wait its turn. One character marks the exception, so the rule stays easy to read.

Every language decides what to evaluate and when, and most also decide what you may change about it. Syntax is usually off limits: `if` is built in, and an `unless` of your own has to be a function, which evaluates its body too soon. I have always appreciated Lisp's approach, which lets you define things that Algol-derived languages generally keep for themselves. So I made X_eTaL flexible in Lisp's spirit, in two ways: a tilde on a parameter, and a macro on the text.
