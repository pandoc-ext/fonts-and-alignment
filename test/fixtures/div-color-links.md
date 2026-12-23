---
title: "Test Case: Links Inside Colored Fenced Divs"
---

## 1. Links Inherit the Div Color

Verifies that a link inside a div with `pfa-color` takes the div's color instead of the default link color.

```markdown
::: {pfa-color="mediumvioletred"}
Visit [the Pandoc manual](https://pandoc.org/MANUAL.html) for details.
:::
```

::: {pfa-color="mediumvioletred"}
Visit [the Pandoc manual](https://pandoc.org/MANUAL.html) for details.
:::

## 2. Hex Color with Link

```markdown
::: {pfa-color="#239dad"}
Visit [the Pandoc manual](https://pandoc.org/MANUAL.html) for details.
:::
```

::: {pfa-color="#239dad"}
Visit [the Pandoc manual](https://pandoc.org/MANUAL.html) for details.
:::

## 3. Background Color Only Leaves Links Alone

```markdown
::: {pfa-bg-color="lightyellow"}
Visit [the Pandoc manual](https://pandoc.org/MANUAL.html) for details.
:::
```

::: {pfa-bg-color="lightyellow"}
Visit [the Pandoc manual](https://pandoc.org/MANUAL.html) for details.
:::

## 4. A Different Color for One Link

Wrapping the link in its own span overrides the div's color for that link only.

```markdown
::: {pfa-color="red"}
Red text and [[a green link](https://pandoc.org/MANUAL.html)]{pfa-color="green"}.
:::
```

::: {pfa-color="red"}
Red text and [[a green link](https://pandoc.org/MANUAL.html)]{pfa-color="green"}.
:::
