# Insert the block-print separator before every top-level ## heading but the first, outside code fences; idempotent.
use strict;
my $f = shift; open my $h, '<', $f or die; my @l = <$h>; close $h;
my $sep = qq{<div style="clear: both; text-align: center; margin: 2.6em 0 1.8em; opacity: 0.45;">\n<img src="{{ '/assets/images/posts/block-hr-rule.webp' | relative_url }}" class="theme-light-only no-invert" alt="" style="width: 45%;">\n<img src="{{ '/assets/images/posts/block-hr-rule-dark.webp' | relative_url }}" class="theme-dark-only no-invert" alt="" style="width: 45%;">\n</div>\n\n};
my ($fm, $fence, $seen, $out, $n) = (0, 0, 0, '', 0);
for my $i (0..$#l) {
  my $x = $l[$i];
  if ($i == 0 && $x =~ /^---/) { $fm = 1; $out .= $x; next }
  if ($fm) { $fm = 0 if $x =~ /^---/; $out .= $x; next }
  if ($x =~ /^(```|~~~)/) { $fence = !$fence }
  if (!$fence && $x =~ /^## /) {
    if ($seen++) {
      my $before = join '', grep { defined } @l[($i>8?$i-8:0)..$i-1];
      unless ($before =~ /block-hr-rule\.webp/) { $out .= $sep; $n++ }
    }
  }
  $out .= $x;
}
open $h, '>', $f or die; print $h $out; close $h;
print "$n added: $f\n";
