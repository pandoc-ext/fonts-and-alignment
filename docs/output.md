---
title: |
  | Demonstration of
  | Fonts and Alignment Filter
  | for Pandoc
---

## Introduction

This document showcases the features of the `fonts-and-alignment` Pandoc
Lua filter. Each example displays the required Markdown syntax alongside
its rendered output, ensuring consistent typography across LaTeX, Typst,
and HTML formats.[^1]

The extension leverages Pandoc's `fenced_divs` and `bracketed_spans`
extensions. If these are disabled, the filter will issue a terminal
warning and render the elements as raw text instead of applying the
styles.

## Bracketed Spans and Fenced Divs Invocations

This filter follows Pandoc's standard conventions for container-based
styling: use Bracketed Spans for inline text and Fenced Divs for
block-level content. For further details on these syntax standards,
please refer to [Pandoc User's Guide: Divs and
Spans](https://pandoc.org/demo/example33/8.18-divs-and-spans.html).

``` markdown
[This is a line of text in extra extra large font.]{.pfa-size-2xl}
```

[This is a line of text in extra extra large font.]{.pfa-size-2xl}

``` markdown
::: {.pfa-size-2xl}
This multiline block showcases the filters's capability to apply extra extra large font to an entire section of text by wrapping the content in a Fenced Div.
:::
```

::: pfa-size-2xl
This multiline block showcases the filters's capability to apply extra
extra large font to an entire section of text by wrapping the content in
a Fenced Div.
:::

## Font Sizing in Bracketed Spans

The extension provides nine predefined sizing hooks to scale text
relative to the document's base/normal font size. The *LaTeX Reference*
column is provided for descriptive purposes, as these labels are not
native to Typst or HTML/CSS.

  -------------------------------------------------------------------------------
  LaTeX Reference   Syntax                           Output
  ----------------- -------------------------------- ----------------------------
  tiny              `[Sample]{.pfa-size-3xs}`        [Sample]{.pfa-size-3xs}

  scriptsize        `[Sample]{.pfa-size-2xs}`        [Sample]{.pfa-size-2xs}

  footnotesize      `[Sample]{.pfa-size-xs}`         [Sample]{.pfa-size-xs}

  small             `[Sample]{.pfa-size-s}`          [Sample]{.pfa-size-s}

  normal            `[Sample]{.pfa-size-normal}`     [Sample]{.pfa-size-normal}

  large             `[Sample]{.pfa-size-l}`          [Sample]{.pfa-size-l}

  Large             `[Sample]{.pfa-size-xl}`         [Sample]{.pfa-size-xl}

  LARGE             `[Sample]{.pfa-size-2xl}`        [Sample]{.pfa-size-2xl}

  huge              `[Sample]{.pfa-size-3xl}`        [Sample]{.pfa-size-3xl}
  -------------------------------------------------------------------------------

## Font Sizing in Fenced Divs

The same sizing classes can also be applied to Fenced Divs, allowing an
entire block of text to be rendered at a specific font size.

### Extra Small Font Size

``` markdown
::: {.pfa-size-xs}
This paragraph renders at the *extra small* font size.
:::
```

::: pfa-size-xs
This paragraph renders at the *extra small* font size.
:::

### Normal Font Size

``` markdown
::: {.pfa-size-normal}
This paragraph renders at the *normal* font size.
:::
```

::: pfa-size-normal
This paragraph renders at the *normal* font size.
:::

### Large Font Size

``` markdown
::: {.pfa-size-l}
This paragraph renders at the *large* font size.
:::
```

::: pfa-size-l
This paragraph renders at the *large* font size.
:::

## Font Weights, Shapes, and Families in Bracketed Spans

The extension provides predefined typographic styles for Bracketed
Spans. These styles are mapped to equivalent rendering properties across
all formats to ensure consistent output, regardless of the underlying
engine.

  -----------------------------------------------------------------------------------------------
  Typographic Style       Syntax                                 Output
  ----------------------- -------------------------------------- --------------------------------
  Normal (weight)         `[Sample]{.pfa-weight-normal}`         [Sample]{.pfa-weight-normal}

  Medium (weight)         `[Sample]{.pfa-weight-medium}`         [Sample]{.pfa-weight-medium}

  Bold (weight)           `[Sample]{.pfa-weight-bold}`           [Sample]{.pfa-weight-bold}

  Emphasis (style)        `[Sample]{.pfa-style-emph}`            [Sample]{.pfa-style-emph}

  Upright (style)         `[Sample]{.pfa-style-upright}`         [Sample]{.pfa-style-upright}

  Italic (style)          `[Sample]{.pfa-style-italic}`          [Sample]{.pfa-style-italic}

  Slanted (style)         `[Sample]{.pfa-style-slanted}`         [Sample]{.pfa-style-slanted}

  Small Caps (style)      `[Sample]{.pfa-style-smallcaps}`       [Sample]{.pfa-style-smallcaps}

  Serif (family)          `[Sample]{.pfa-family-serif}`          [Sample]{.pfa-family-serif}

  Sans-Serif (family)     `[Sample]{.pfa-family-sans}`           [Sample]{.pfa-family-sans}

  Monospace (family)      `[Sample]{.pfa-family-mono}`           [Sample]{.pfa-family-mono}
  -----------------------------------------------------------------------------------------------

## Font Weights, Shapes, and Families in Fenced Divs

These same typographic classes can also be applied to Fenced Divs,
allowing an entire block of text to adopt a particular visual style.

### Bold Weight

``` markdown
::: {.pfa-weight-bold}
This paragraph is in bold weight.
:::
```

::: pfa-weight-bold
This paragraph is in bold weight.
:::

### Small Caps

``` markdown
::: {.pfa-style-smallcaps}
This paragraph is in small caps.
:::
```

::: pfa-style-smallcaps
This paragraph is in small caps.
:::

### Sans-Serif Family

``` markdown
::: {.pfa-family-sans}
This paragraph is in sans-serif.
:::
```

::: pfa-family-sans
This paragraph is in sans-serif.
:::

## Text Casing Transformations

Unlike purely visual styling in HTML/CSS---where
[`text-transform`](https://developer.mozilla.org/en-US/docs/Web/CSS/text-transform)
only changes how text is rendered---these casing transformations operate
at the [Pandoc Abstract Syntax Tree
(AST)](https://pandoc.org/MANUAL.html#abstract-syntax-tree) level and
modify the actual document content. This ensures that uppercase and
lowercase conversions are preserved consistently across all output
formats and remain intact when copied into other applications.

### Casing Transformations in Bracketed Spans

  -----------------------------------------------------------------------
  Casing         Syntax                                         Output
  -------------- ---------------------------------------------- ---------
  Uppercase      `[Sample]{.pfa-case-upper}`                    SAMPLE

  Lowercase      `[SAMPLE]{.pfa-case-lower}`                    sample
  -----------------------------------------------------------------------

### Casing Transformations in Fenced Divs

#### Lowercase

``` markdown
::: {.pfa-case-lower}
THIS PARAGRAPH IS TRANSFORMED TO LOWERCASE.
:::
```

::: {}
this paragraph is transformed to lowercase.
:::

#### Uppercase

``` markdown
::: {.pfa-case-upper}
this paragraph is transformed to uppercase.
:::
```

::: {}
THIS PARAGRAPH IS TRANSFORMED TO UPPERCASE.
:::

## Colors and Backgrounds

This section describes how to apply colors to text, as well as how to
apply background fills, padding, and borders to your content.

### Color Fundamentals

The filter normalizes color inputs to ensure they render identically
across LaTeX, Typst, and HTML.

#### Flexible Color Terminology

For solid colors, the filter is case-insensitive and accepts most naming
conventions. All examples below resolve to the standard CSS3
`mediumvioletred`:

  ------------------------------------------------------------------------------------------------
  Naming           Syntax                                      Output
  ---------------- ------------------------------------------- -----------------------------------
  Lowercase        `[Sample]{pfa-color="mediumvioletred"}`     [Sample]{style="color: #C71585;"}

  Title Case       `[Sample]{pfa-color="Medium Violet Red"}`   [Sample]{style="color: #C71585;"}

  Kebab Case       `[Sample]{pfa-color="medium-violet-red"}`   [Sample]{style="color: #C71585;"}

  Snake Case       `[Sample]{pfa-color="medium_violet_red"}`   [Sample]{style="color: #C71585;"}

  Pascal Case      `[Sample]{pfa-color="MediumVioletRed"}`     [Sample]{style="color: #C71585;"}
  ------------------------------------------------------------------------------------------------

#### Input Types

  -------------------------------------------------------------------------------------------
  Input Type       Syntax                                 Output
  ---------------- -------------------------------------- -----------------------------------
  CSS3 Named       `[Sample]{pfa-color="crimson"}`        [Sample]{style="color: #DC143C;"}

  Hex Full         `[Sample]{pfa-color="#2E8B57"}`        [Sample]{style="color: #2E8B57;"}

  Hex              `[Sample]{pfa-color="#666"}`           [Sample]{style="color: #666666;"}
  Shorthand[^2]                                           
  -------------------------------------------------------------------------------------------

**Compatibility Note:** To ensure cross-platform stability, use standard
CSS3 named colors or hex codes. Avoid LaTeX-specific numbered variants
(e.g., `LightBlue3`), as these are not supported in web browsers or CSS.

### Color Mixing

The extension supports LaTeX's `xcolor` percentage-mixing syntax for
tints, shades, and blends. This is the standardized syntax because it
maps reliably across Typst, LaTeX, and HTML (which leverages the native
CSS `color-mix()` function).

#### Supported Mixing Methods

- **Tinting (blending with white):** Use the pattern
  `BaseColor!Percentage`. For example, `Maroon!40` yields 40% Maroon and
  60% white.

- **Shading (blending with black):** Use the pattern
  `BaseColor!Percentage!black`. For example, `MediumVioletRed!80!black`
  yields 80% MediumVioletRed and 20% black.

- **Two-Color Mix:** Use the pattern `BaseColor!Percentage!MixColor`.
  For example, `RoyalBlue!50!ForestGreen` yields a 50/50 mix of both
  colors.

#### Syntax Examples

  --------------------------------------------------------------------------------------------------------------------------------------------
  Mixing Type          Syntax                                             Output
  -------------------- -------------------------------------------------- --------------------------------------------------------------------
  Tint (40% Base)      `[Sample]{pfa-color="Maroon!40"}`                  [Sample]{style="color: color-mix(in srgb, #800000 40%, #FFFFFF);"}

  Shade (80% Base)     `[Sample]{pfa-color="MediumVioletRed!80!black"}`   [Sample]{style="color: color-mix(in srgb, #C71585 80%, #000000);"}

  Mix (50/50)          `[Sample]{pfa-color="RoyalBlue!50!ForestGreen"}`   [Sample]{style="color: color-mix(in srgb, #4169E1 50%, #228B22);"}
  --------------------------------------------------------------------------------------------------------------------------------------------

#### Important Compatibility Rules

- **Strictly Use LaTeX Syntax:** Always use the `BaseColor!Percentage`
  pattern. This is the only syntax guaranteed to translate correctly
  across all three output formats.

- **Avoid Typst Native Syntax:** If you use native Typst color syntax
  (e.g., `color.mix()`), the filter will pass it directly to Typst. It
  will not be translated for LaTeX or HTML.

- **Binary Mixing Only:** You may blend a maximum of two colors.
  Multi-color mixing (e.g., `Red!30!Blue!30!Green`) is not supported.

- **Casing Matters:** Because mixing strings are passed directly to
  LaTeX, casing must be exact:

  - Use lowercase for [Core LaTeX
    colors](https://www.overleaf.com/learn/latex/Using_colours_in_LaTeX#Reference_guide)
    (e.g., `black`, `red`).

  - Use PascalCase for [CSS3 named
    colors](https://developer.mozilla.org/en-US/docs/Web/CSS/named-color)
    (e.g., `RoyalBlue`, `MediumVioletRed`).

### Foreground Styling

Use the `pfa-color` attribute to change the color of the text itself. It
can be applied to inline spans or multiline blocks.

``` markdown
This is normal text, but [Sample]{pfa-color="tomato"} overrides the default text color.
```

This is normal text, but [Sample]{style="color: #FF6347;"} overrides the
default text color.

### Backgrounds and Borders

By combining background fills, padding, borders, and corner radii, you
can highlight and emphasize text. These attributes can be applied to
both inline bracketed spans and multiline fenced divs.

#### The Core Attributes

- `pfa-bg-color`: Defines the background fill color of the container.

- `pfa-padding`: Controls internal spacing using standard CSS
  shorthands. Only `pt`, `em`, and `ex` are supported to guarantee
  cross-platform stability.

  - One value (`1em`): Applied to all four sides evenly.

  - Two values (`1em 0.5em`): Top/Bottom, then Left/Right.

  - Three values (`1em 0.5em 2em`): Top, Left/Right, Bottom.

  - Four values (`1em 0.5em 2em 0.2em`): Top, Right, Bottom, Left.

- `pfa-bg-border-width`: Defines the thickness of the border around all
  four sides. We strongly recommend using `pt` to ensure crisp print
  rendering. If this is omitted, the border defaults to `1pt`.

- `pfa-bg-border-color`: Defines the color of the border.

- `pfa-bg-radius`: Rounds all four corners of the container uniformly.
  We recommend using `em` so the curve scales naturally with your text
  size.

#### Example 1: Inline Spans

``` markdown
This is a [Sample]{pfa-bg-color="aliceblue" pfa-color="navy" pfa-padding="0.2em 0.6em" pfa-bg-border-width="0.5pt" pfa-bg-border-color="steelblue" pfa-bg-radius="1em"} of an inline badge.
```

This is a
[Sample]{style="color: #000080;background-color: #F0F8FF;padding: 0.2em 0.6em;border: 0.5pt solid #4682B4;border-radius: 1em;"}
of an inline badge.

#### Example 2: Multiline Blocks

``` markdown
::: {pfa-bg-color="ghostwhite" pfa-padding="1.5em" pfa-bg-border-width="1.5pt" pfa-bg-border-color="maroon" pfa-bg-radius="0.4em"}
**Important Note:** This block utilizes the full suite of styling attributes to create a container with a light background, a maroon border, and rounded corners.
:::
```

::: {style="background-color: #F8F8FF;padding: 1.5em;border: 1.5pt solid #800000;border-radius: 0.4em;"}
**Important Note:** This block utilizes the full suite of styling
attributes to create a container with a light background, a maroon
border, and rounded corners.
:::

### Typst Named Palette

You can access Typst's native predefined colors by prefixing the color
name with `typst`.

- **Syntax:**
  `[Sample]{pfa-bg-color="typstmaroon" pfa-color="white" pfa-padding="0.2em"}`

- **Output:**
  [Sample]{style="color: #FFFFFF;background-color: #85144B;padding: 0.2em;"}

## Text Alignment within Fenced Divs

The `pfa-align-*` classes control text alignment within a Fenced Div
while explicitly preserving hard line breaks (`\`). These utilities map
directly to native LaTeX commands (`\raggedright`, `\centering`, and
`\raggedleft`) in PDF output and equivalent CSS behaviors in HTML,
making them ideal for formatting poetry, lyrics, or multi-line blocks.

### Left-aligned Text

``` markdown
::: {.pfa-align-left}
This block of text is *left-aligned*.
:::
```

::: pfa-align-left
This block of text is *left-aligned*.
:::

### Center-aligned Text

``` markdown
::: {.pfa-align-center}
This block of text is *center-aligned*.
:::
```

::: pfa-align-center
This block of text is *center-aligned*.
:::

### Right-aligned Text

``` markdown
::: {.pfa-align-right}
This block of text is *right-aligned*.
:::
```

::: pfa-align-right
This block of text is *right-aligned*.
:::

### Line Break Preservation

``` markdown
::: {.pfa-align-center}
This block of text\
is *center-aligned*\
while preserving explicit line breaks.
:::
```

::: pfa-align-center
This block of text\
is *center-aligned*\
while preserving explicit line breaks.
:::

## Combining Multiple Classes

Multiple typographic utilities can be combined within the same element.
Font, size, color, alignment, and decoration classes are designed to
compose independently and can be applied together to both Bracketed
Spans and Fenced Divs.

Class names are space-separated within `{}` following Pandoc attribute
syntax. In addition to classes, key-value attributes such as `pfa-color`
may be included alongside class definitions.

### Bracketed Span Composition

  -------------------------------------------------------------------------------------------------------------------------------
  Style                Syntax                                                                     Output
  -------------------- -------------------------------------------------------------------------- -------------------------------
  Bold Sans-Serif      `[Sample]{.pfa-wight-bold .pfa-family-sans .pfa-size-l pfa-color="red"}`   [Sample]{.pfa-weight-bold
                                                                                                  .pfa-family-sans .pfa-size-l
                                                                                                  style="color: #FF0000;"}

  Italic Monospace     `[Sample]{.pfa-style-italic .pfa-family-mono .pfa-size-s}`                 [Sample]{.pfa-style-italic
                                                                                                  .pfa-family-mono .pfa-size-s}

  Small Caps, Colored  `[Sample]{.pfa-style-smallcaps pfa-color="forestgreen"}`                   [Sample]{.pfa-style-smallcaps
                                                                                                  style="color: #228B22;"}
  -------------------------------------------------------------------------------------------------------------------------------

### Fenced Div Composition

Multiple utilities can also be applied to Fenced Divs to control
alignment, typography, and color simultaneously. The resulting block
inherits all specified styles while preserving Pandoc's standard
attribute behavior.

``` markdown
::: {.pfa-align-center .pfa-family-sans .pfa-weight-bold .pfa-size-l pfa-color="midnightblue"}
A centered, bold, sans-serif, large, midnight-blue Fenced Div demonstrating multiple combined utilities from the filter.
:::
```

::: {.pfa-align-center .pfa-family-sans .pfa-weight-bold .pfa-size-l style="color: #191970;"}
A centered, bold, sans-serif, large, midnight-blue Fenced Div
demonstrating multiple combined utilities from the filter.
:::

## Legacy Aliases (Deprecated)

**Warning:** Legacy aliases are deprecated. They are retained strictly
for backward compatibility and will be entirely removed in the next
major release. New documents should use the `pfa-*` namespaces going
forward.

### Font Sizing Aliases

  Legacy Class   Modern Class
  -------------- -------------------
  `xsmall`       `pfa-text-xs`
  `small`        `pfa-text-s`
  `normal`       `pfa-text-normal`
  `large`        `pfa-text-l`
  `xlarge`       `pfa-text-xl`
  `xxlarge`      `pfa-text-2xl`
  `huge`         `pfa-text-3xl`

### Font Weight, Shape, and Family Aliases

  Legacy Class   Shorthand   Modern Class
  -------------- ----------- ----------------------
  `bold`         `bf`        `pfa-font-bold`
  `emphasis`     `em`        `pfa-font-emphasis`
  `italic`       `it`        `pfa-font-italic`
  `medium`       `md`        `pfa-font-medium`
  `monospace`    `tt`        `pfa-font-mono`
  `normalfont`   `nf`        `pfa-font-normal`
  `sans`         `sf`        `pfa-font-sans`
  `serif`        `rm`        `pfa-font-serif`
  `slanted`      `sl`        `pfa-font-slanted`
  `smallcaps`    `sc`        `pfa-font-smallcaps`
  `upright`      `up`        `pfa-font-upright`

### Alignment Aliases

  Legacy Class    Modern Class
  --------------- --------------------
  `centering`     `pfa-align-center`
  `raggedleft`    `pfa-align-right`
  `raggedright`   `pfa-align-left`

### Text Decoration Aliases

  Legacy Class   Shorthand   Modern Class
  -------------- ----------- -------------------------
  `uline`        `u`         `pfa-text-uline`
  `uuline`       `uu`        `pfa-text-uline-double`
  `dashuline`    `dau`       `pfa-text-uline-dashed`
  `dotuline`     `dou`       `pfa-text-uline-dotted`
  `uwave`        `uw`        `pfa-text-uline-wave`
  `sout`         `so`        `pfa-text-strikeout`

## Removed Classes

The following legacy classes were removed in version 2.0.0 and are no
longer recognized by the filter. Existing documents should be updated to
use the replacement classes shown below.

  Removed Class   Shorthand   Removed In   Replacement
  --------------- ----------- ------------ ----------------------
  `center`        ---         2.0.0        `pfa-align-center`
  `flushleft`     ---         2.0.0        `pfa-align-left`
  `flushright`    ---         2.0.0        `pfa-align-right`
  `xout`          `xo`        2.0.0        `pfa-text-strikeout`

[^1]: HTML output requires the companion fonts-and-alignment.css
    stylesheet.

[^2]: Three-digit shorthand expands by duplicating each single
    hexadecimal digit per RGB channel (e.g., '#666' expands to
    '#666666').
