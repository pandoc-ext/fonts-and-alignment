== 1. Links Inherit the Div Color
<links-inherit-the-div-color>
Verifies that a link inside a div with `pfa-color` takes the div's color
instead of the default link color.

```markdown
::: {pfa-color="mediumvioletred"}
Visit [the Pandoc manual](https://pandoc.org/MANUAL.html) for details.
:::
```

#block[
#set text(fill: rgb("#c71585"))
#show link: set text(fill: rgb("#c71585"))
Visit #link("https://pandoc.org/MANUAL.html")[the Pandoc manual] for
details.

]
== 2. Hex Color with Link
<hex-color-with-link>
```markdown
::: {pfa-color="#239dad"}
Visit [the Pandoc manual](https://pandoc.org/MANUAL.html) for details.
:::
```

#block[
#set text(fill: rgb("#239dad"))
#show link: set text(fill: rgb("#239dad"))
Visit #link("https://pandoc.org/MANUAL.html")[the Pandoc manual] for
details.

]
== 3. Background Color Only Leaves Links Alone
<background-color-only-leaves-links-alone>
```markdown
::: {pfa-bg-color="lightyellow"}
Visit [the Pandoc manual](https://pandoc.org/MANUAL.html) for details.
:::
```

#block[
#block(width: 100%, inset: (top: 0pt, right: 0pt, bottom: 0pt, left: 0pt), fill: rgb("#ffffe0"))[
Visit #link("https://pandoc.org/MANUAL.html")[the Pandoc manual] for
details.

]
]
== 4. A Different Color for One Link
<a-different-color-for-one-link>
Wrapping the link in its own span overrides the div's color for that
link only.

```markdown
::: {pfa-color="red"}
Red text and [[a green link](https://pandoc.org/MANUAL.html)]{pfa-color="green"}.
:::
```

#block[
#set text(fill: rgb("#ff0000"))
#show link: set text(fill: rgb("#ff0000"))
Red text and #[
#show link: set text(fill: rgb("#008000"))
#text(fill: rgb("#008000"))[#link("https://pandoc.org/MANUAL.html")[a green link]]].

]
