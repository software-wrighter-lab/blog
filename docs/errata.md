# Errata: X_eTaL code in published posts

What the published posts' X_eTaL code gets wrong at the current X_eTaL,
and what to edit. Written for the blog agent; `docs/` is not built into
the site.

Checked 2026-11-29 against X_eTaL bcdd3530 (main), with the sibling
repositories' main branches for library code. 31 posts, 179 `xetal`
blocks: 160 OK, 13 changed since publication, 4 never matched, 2 not
checkable (an illustrative macro, `q:s_quare<`, that exists in no
library). Each post's blocks were run in order, so a block sees the
definitions of the blocks above it.

Code below is ASCII (`u:f_n`, `act:r_elu`); in a post, write it in the
drawn form the post already uses (`xetal render FILE` draws it).

## How to apply a fix

1. Edit the block or sentence; keep the rest of the post as published.
2. Re-run the edited block with the current `xetal` (and the post's
   earlier blocks above it) before committing.
3. Add an editor's note at the end of the post, after a `---` line if the
   post has none yet, in the form the blog already uses:

   ```html
   <p class="ed-note" style="font-size: 0.85em;"><em>[Ed. YYYY/MM/DD: what changed, in one or two sentences. <a href="https://github.com/software-wrighter-lab/blog/commits/main/_posts/FILE.md">Post history</a>.]</em></p>
   ```

   One note per editing session; list every change made in it.
4. Mark the item done in the status column below.

## Status

| # | Post | Line | Kind | Status |
| - | ---- | ---- | ---- | ------ |
| 1 | 2026-11-27-array-languages-xetal-video-family | 177 | never matched | done on branch errata/xetal-2026-11-29 |
| 2 | 2026-11-08-saw-fine-tuning-manifolds-ray-reva | 214 | never matched | to do |
| 3 | 2026-10-26-array-languages-xetal-ergonomics | 311, 321, 330 | changed (X_eTaL) | to do |
| 4 | 2026-10-20-array-languages-xetal-typing-errors | 164 | changed (library) | to do |
| 5 | 2026-10-20-array-languages-xetal-typing-errors | 245 | never matched | to do |
| 6 | 2026-10-18-array-languages-xetal-pipelines | 72, 85, 125, 202, 214 | changed (library) | to do |
| 7 | 2026-10-18-array-languages-xetal-pipelines | 148 | never matched | to do |
| 8 | 2026-10-18-array-languages-xetal-pipelines | 178 | changed (library, X_eTaL) | to do |
| 9 | 2026-10-17-array-languages-xetal-equations | 156 | changed (library, layout) | to do |
| 10 | 2026-10-17-array-languages-xetal-equations | 204 | changed (library) | to do |
| 11 | 2026-10-12-array-languages-xetal-games | 110 | changed (X_eTaL) | to do |
| 12 | 2026-10-07-array-languages-xetal | 122 and prose | changed (X_eTaL) | to do |
| 13 | 2026-10-19-rabbit-hole-phoenix-combinator | 114, 197, 198 | changed (X_eTaL step 270) | done on branch errata/combinator-order-2026-12-07 |
| 14 | 2026-10-29-why-i-use-apl-lisp-forth | 145 | changed (X_eTaL step 270) | done on branch errata/combinator-order-2026-12-07 |
| 15 | 2026-11-29-array-languages-xetal-video-syntax | 445, 450, 451 | changed (X_eTaL step 270) | done on branch errata/combinator-order-2026-12-07 |
| 16 | 2026-12-07-array-languages-xetal-video-pipelines | 270 | changed (X_eTaL step 270) | done on branch errata/combinator-order-2026-12-07 |
| 17 | 2026-12-06-saw-xetal-functions-idiom-finder | 94 (a plan, now landed) | note only | done on branch errata/combinator-order-2026-12-07 |

Optional clarifications (context a reader needs to run a block as
shown; no result is wrong) are listed after the items.

## Items

### 1. 2026-11-27-array-languages-xetal-video-family, line 177 (done)

The block defined `u:s_pread` twice, explicit and tacit, then called it:
run as one program that is `error[duplicate-definition]` (every X_eTaL
since 2026-10-08). Each form alone gives 8, type `Num a => a -> a`.

Fixed on branch `errata/xetal-2026-11-29`: the tacit form is
`u:s_preadTacit`, and both are called (8 and 8). Note added:

> [Ed. 2026/11/29: the spread example now gives its tacit form its own
> name, `ᵘs̲preadTacit`. Run as one program, two definitions of
> `ᵘs̲pread` were refused (`error[duplicate-definition]`); each form
> still gives 8, with the type `Num a => a -> a`.]

### 2. 2026-11-08-saw-fine-tuning-manifolds-ray-reva, line 214

`u:s_hadeTuple := { (clip, tris, mats, logomats,` continues its tuple
pattern on the next line: `error[unexpected-token]: '->' separates
parameters from the body inside { }` on every build. A lambda's parameter
list cannot break across lines, even inside parentheses.

Edit: put the whole pattern on one line (shorten the names if it is too
long); the call's tuple may stay broken across lines.

Note: `[Ed. YYYY/MM/DD: the shadeTuple example writes its tuple
parameters on one line; broken across two lines, X_eTaL refuses the
lambda.]`

### 3. 2026-10-26-array-languages-xetal-ergonomics, lines 311, 321, 330

`xetal doc --test` on the Avg.xtl of line 311 labels its examples
`(file) >>`, not `l:m_ean >>` (lines 321 and 330): since X_eTaL D130
(2026-10-08) the top `##` block of a file documents the file, and the
example block is at the top.

Edit: add a one-line file header above the example block in line 311,
for example `## Avg: means.` followed by a blank line. The output shown at
321 and 330 is then exactly what X_eTaL prints (verified).

Note: `[Ed. YYYY/MM/DD: Avg.xtl gains a one-line header, so its examples
document l:m_ean as the doc-test output shows (a file's first ## block
documents the file).]`

### 4. 2026-10-20-array-languages-xetal-typing-errors, line 164

The quoted Flow message names `nn:r_elu`; X_eTaL-ML moved `r_elu` to its
Activations library and reworded the message. It now reads: `a stage is
a function (act:r_elu, [f_ g_], '{ x -> ... }) or an expression naming
the previous value it (or a name bound before it), in an equation's
strings or out: 3`.

Edit: replace the quoted message with the current one.

### 5. 2026-10-20-array-languages-xetal-typing-errors, line 245

The error shown points at `reject-trailing.xtl:5:17`; the program shown
at line 238 has the call on line 4, and X_eTaL reports `4:17`.

Edit: change `5:17` to `4:17` (and the line number in the snippet under
it), or show the file's first lines as the test has them.

Note for 4 and 5 together: `[Ed. YYYY/MM/DD: the Flow message is quoted
as X_eTaL-ML now words it (r_elu moved to its Activations library), and
the trailing-expression error points at line 4, where the program shown
has it.]`

### 6. 2026-10-18-array-languages-xetal-pipelines, lines 72, 85, 125, 202, 214

`nn:r_elu` is now `error[not-exported]`: X_eTaL-ML moved `r_elu` to the
Activations library. With `"act:" u_se< "Activations"` and `act:r_elu`
every block gives what the post shows (the XOR softmax, the hand-written
network's 1; line 125's expansion differs only in
`g3:stage := act:r_elu g2:stage`; lines 202 and 214 are then verbatim
in X_eTaL-ML demos/pipelines/rosetta.xtl).

Edit: add the Activations import where NN is imported, and write
`act:r_elu` in all five blocks.

### 7. 2026-10-18-array-languages-xetal-pipelines, line 148

With `x := 1 2 3 4`, as the prose says, the pipeline gives `3 6 9 12`,
not `3.0 6.0 9.0 12.0`, on every build. The library's own example used
`x := f_loat 1 2 3 4`.

Edit: write `x := f_loat 1 2 3 4` in the prose (or show `3 6 9 12`).

### 8. 2026-10-18-array-languages-xetal-pipelines, line 178

Two of the five quoted errors changed. Line 4 is the stage message of
item 4. Line 5, `x $ m` in a code string, is now refused by X_eTaL
itself: `error[bad-label]: '$' labels a pipeline stage and touches the
name or tuple it gives: '$h', '$(Q, K)'` (X_eTaL checks code strings,
the step this post announces).

Edit: update lines 4 and 5 of the quoted output.

Note for 6 to 8 together: `[Ed. YYYY/MM/DD: the examples import ReLU
from X_eTaL-ML's Activations library (act:r_elu), where it moved; the
scaling example says its data is Float; two quoted errors read as X_eTaL
and X_eTaL-ML now word them.]`

### 9. 2026-10-17-array-languages-xetal-equations, line 156

The quoted `xetal expand` listing is out of date: the Equations library
now wraps each range's extent in a check (`({ v -> (0 <= v) ? v;
"bad-equation" []S_IGNAL "sum's range runs low..high: 0..C - 1" } (1 +
(C - 1) - 0))`), and the formatter lays long lines out over several. The
structure is the same.

Edit: re-run `xetal expand` on the post's program and paste it, or label
the listing abridged.

### 10. 2026-10-17-array-languages-xetal-equations, line 204

The message is now `an index is bound once: o, h, w, c, h` (free indices
first), not `c, h, o, h, w`. The 10-20 post already shows the new order.

Edit: update the order.

Note for 9 and 10 together: `[Ed. YYYY/MM/DD: the expansion and the
repeated-index message are shown as the Equations library now gives
them (it checks each range's extent).]`

### 11. 2026-10-12-array-languages-xetal-games, line 110

Three lines rebind a name (`piece := o_\ r_ev piece`, `W := (n_ot full)
r_eplicate W`, `x := x * (1 - hit) + snap * hit`): each is
`error[rebind]` since names became bound once (X_eTaL, 2026-10-09). The
games' current code uses new names.

Edit: give each left side a fresh name (`turned`, `kept`, `y`) and use it
after; the block then runs.

Note: `[Ed. YYYY/MM/DD: the excerpt gives each new value a new name; X_eTaL
binds a name once (write x! for one that changes).]`

### 12. 2026-10-07-array-languages-xetal, line 122 and its prose

The library example's helpers `s_quare` and `d_eviations` are bare; it
still gives 2.5, 1.25 and 2.0, but X_eTaL warns twice
`deprecated-private`, and the sentence "a bare name stays private"
contradicts the rule decided the same day (lang-choices PN1, PN2): a
file-private helper is written `h:`.

Edit: write `h:s_quare` and `h:d_eviations`, and change the sentence to
say that `h:` marks a file-private helper.

Note: `[Ed. YYYY/MM/DD: the library example writes its helpers h:, as
X_eTaL now requires of a library's file-private functions.]`

### 13 to 17. The Combinators birds in Smullyan's order (done)

X_eTaL step 270 (https://github.com/softwarewrighter/X_eTaL/pull/206,
merged 2026-12-07) made the Combinators birds take their functions in
Smullyan's order, as written: `'x 'y c:B_ z` is B x y z, x (y z), as
`c_ompose` and `[x y]` are. Changed birds: B, B1, B2, B3, D2, Eh, G,
Q, S, Phi, Psi. A post that wrote a changed bird's functions in the old
order now fails to type-check; each is rewritten with its functions
swapped and gives the published result, checked at X_eTaL 777a1e71
(with X_eTaL-libraries' Numbers for the GCD):

| Post | Was | Now | Result |
| ---- | --- | --- | ------ |
| Rabbit-hole #7 | `'['m_ax r_/ i_d] '['m_in r_/ i_d] 'n:g_cd c:P_hi` | `'n:g_cd '['m_in r_/ i_d] '['m_ax r_/ i_d] c:P_hi` | 2 |
| Rabbit-hole #7 | `'{ 'm_ax r_/ _r } '{ 'm_in r_/ _r } 'n:g_cd c:P_hi` | `'n:g_cd '{ 'm_in r_/ _r } '{ 'm_ax r_/ _r } c:P_hi` | 2 |
| Why I Use #2 | `'u:d_ouble 'u:i_nc '+ c:P_hi 3` | `'+ 'u:i_nc 'u:d_ouble c:P_hi 3` | 10 |
| Array Languages #27 | `'u:s_um '/ c:S_ 1 2 3 4` | `'/ 'u:s_um c:S_ 1 2 3 4` | 0.1 0.2 0.3 0.4 |
| Array Languages #27 | `'n_eg '- c:S_ 3` | `'- 'n_eg c:S_ 3` | 6 |
| Array Languages #30 | `"hello" 't_ally '= c:P_si "world"` | `"hello" '= 't_ally c:P_si "world"` | 1 |

Array Languages #27's sentence before its block said "the nearest one
first"; it now says Smullyan's order. The idiom-finder post of
2026-12-06 announced the change as planned; its note says it landed and
links the posts above. The episode 10 video shows the old Psi spelling;
its YouTube description gets the correction (the author edits it).

## Optional clarifications

No stated result is wrong; a reader copying the block alone needs this:

- 2026-10-07 and 2026-10-29 (line 141): the Combinators import,
  `"c:" u_se< "Combinators"`, is used before the post shows it.
- 2026-10-07, line 188: the macro's right side is drawn decorated but
  written as a plain string; X_eTaL draws only a code string decorated:
  write it `c"..."`, as the 10-29 post does.
- 2026-10-19 integrals: `A` must be Float (`A := 1.0 2 3`), and `pi` must
  be defined (`pi := 3.141592653589793`, as the library's demo does).
- 2026-10-13 gpu, line 86: the quoted expansion matches in content; the
  formatter now puts the lambda's body on its own line (layout only).

## Not changed by these errata

The posts from 2026-11-23 to 2026-11-27 other than item 1 (loops, shape,
broadcast, idioms, the assembly-cell post) and the circuits post check
completely: every result, box and quoted error matches X_eTaL bcdd3530.
