== 1. Links Inherit the Span Color
<links-inherit-the-span-color>
Verifies that a link inside a span with `pfa-color` takes the span's
color instead of the default link color.

```markdown
Visit [[the Pandoc manual](https://pandoc.org/MANUAL.html)]{pfa-color="mediumvioletred"} for details.
```

Visit #[
#show link: set text(fill: rgb("#c71585"))
#text(fill: rgb("#c71585"))[#link("https://pandoc.org/MANUAL.html")[the Pandoc manual]]]
for details.

== 2. Hex Color with Link
<hex-color-with-link>
Visit #[
#show link: set text(fill: rgb("#239dad"))
#text(fill: rgb("#239dad"))[#link("https://pandoc.org/MANUAL.html")[the Pandoc manual]]]
for details.

== 3. Background Color Only Leaves Links Alone
<background-color-only-leaves-links-alone>
Visit
#box(inset: (top: 0pt, right: 0pt, bottom: 0pt, left: 0pt), fill: rgb("#ffffe0"))[#link("https://pandoc.org/MANUAL.html")[the Pandoc manual]]
for details.
