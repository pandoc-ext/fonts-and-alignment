# Fonts and Alignment Filter

Fonts and Alignment is a Pandoc Lua filter that brings rich, typographic control to Markdown source documents, ensuring beautiful and consistent results across LaTeX/PDF, Typst and HTML using a unified namespaced class system (`pfa-*`).

* **LaTeX/PDF Output:** Maps `pfa-*` classes to native LaTeX commands and environments.
* **Typst Output:** Maps the same classes to native Typst `#text`, `#set`, `#box`, `#block` and `#align` calls.
* **HTML Output:** Retains the structural classes in the markup, allowing the companion stylesheet to handle the CSS rendering. Color and box attributes are emitted as inline `style` declarations.

The repository includes complete specimen documents demonstrating every feature provided by the filter. Each example showcases the exact Markdown syntax used to generate the output, making the specimens useful both as a feature showcase and as a direct library of copy-and-paste examples.

* [HTML Specimen](docs/input-html.html)
* [LaTeX PDF Specimen](docs/input-latex.pdf)
* [Typst PDF Specimen](docs/input-typst.pdf)

## Extension Requirements

The filter relies completely on Pandoc's `bracketed_spans` and `fenced_divs` extensions, which are enabled by default in modern Pandoc distributions. Pandoc 3.2 or newer is required.

> ⚠️ **Important:** In the unlikely event that these extensions are explicitly disabled in your workflow, the Lua filter will emit a warning to `stderr` and ignore the custom elements, causing them to appear as unformatted raw text in your rendered output.

## Feature Highlights

* **Nine-step font sizing scale** — `pfa-size-3xs` through `pfa-size-3xl`.
* **Font weights, styles, and families** — bold, medium, normal, italic, slanted, upright, emphasis, small caps, serif, sans and mono.
* **Color support** — solid CSS3, Typst and hex colors with permissive parsing, plus `xcolor`-style percentage-based color mixing.
* **Background boxes** — background color, padding, borders and rounded corners on both inline spans and fenced divs.
* **Text casing transformations** — uppercase and lowercase conversions applied directly to the Abstract Syntax Tree (AST) text nodes.
* **Text alignment** — left, center and right alignment within Fenced Divs.
* **Consistent PDF and HTML rendering** — equivalent styling through a shared class vocabulary.

## Installation

### Quarto

Install the extension using [Quarto](https://quarto.org):

```bash
quarto add pandoc-ext/fonts-and-alignment
```

The extension automatically handles asset registration:

* Registers `fonts-and-alignment.lua` for all supported output formats.
* Registers `fonts-and-alignment.css` for HTML output.
* Adds the `tcolorbox` and `varwidth` preambles (`pfa-tcolorbox-preamble.tex`, `pfa-varwidth-preamble.tex`) for PDF output.

### Pandoc

Download the filter and stylesheet directly into your project directory:

```bash
# fonts-and-alignment.lua
curl -O https://raw.githubusercontent.com/pandoc-ext/fonts-and-alignment/refs/tags/v3.0.0/_extensions/fonts-and-alignment/fonts-and-alignment.lua

# fonts-and-alignment.css
curl -O https://raw.githubusercontent.com/pandoc-ext/fonts-and-alignment/refs/tags/v3.0.0/_extensions/fonts-and-alignment/fonts-and-alignment.css
```

Unlike Quarto, Pandoc requires you to explicitly pass these assets as arguments during compilation:

* Use `--lua-filter=fonts-and-alignment.lua` for all output formats.
* Use `--css=fonts-and-alignment.css` specifically for HTML output.
* For LaTeX/PDF output, load `tcolorbox` with its `most` library if you use background colors, padding, borders or radii (see [PDF Requirements](#pdf-requirements)).

For font customization options, see the [Configuration](#configuration) section below. Full terminal commands and configuration templates are available in the [Compilation and Usage](#compilation-and-usage) section.

### PDF Requirements

Backgrounds, padding, borders and rounded corners are rendered with `tcolorbox` in LaTeX. Quarto picks this up automatically; with plain Pandoc, add the following to your header includes:

```latex
\usepackage{tcolorbox}
\tcbuselibrary{most}
```

The extension's `pfa-tcolorbox-preamble.tex` contains exactly these lines and can be passed with `--include-in-header`.

## Configuration

The following examples demonstrate how to configure PDF, Typst and HTML outputs to use a consistent set of custom typefaces such as Noto Serif, Noto Sans, and Fira Mono.

### PDF Typography

By default, the typeface family classes `.pfa-family-serif`, `.pfa-family-sans`, and `.pfa-family-mono` map directly to your LaTeX engine's standard default fonts.

To use specific typefaces for PDF output, define them using Pandoc's standard font variables in a defaults file:

```yaml
variables:
  fontsize: 12pt
  mainfont: "Noto Serif"   # Customizes generic text and .pfa-family-serif
  sansfont: "Noto Sans"    # Customizes .pfa-family-sans
  monofont: "Fira Mono"    # Customizes .pfa-family-mono
```

Or on a per-document basis inside your Markdown frontmatter:

```yaml
---
fontsize: 12pt
mainfont: "Noto Serif"
sansfont: "Noto Sans"
monofont: "Fira Mono"
---
```

### Typst Typography

Typst has no equivalent of LaTeX's family commands, so the filter reads the font names from your document metadata and emits them explicitly. For each family, the first value found is used:

| Class | Metadata keys (in order of precedence) | Fallback |
| :--- | :--- | :--- |
| `pfa-family-serif` | `pfa-family-serif`, `mainfont` | `Libertinus Serif` |
| `pfa-family-sans` | `pfa-family-sans`, `sansfont` | `DejaVu Sans Mono` |
| `pfa-family-mono` | `pfa-family-mono`, `codefont`, `monofont` | `DejaVu Sans Mono` |

```yaml
---
mainfont: "Noto Serif"
sansfont: "Noto Sans"
monofont: "Fira Mono"
---
```

### HTML Typography

For HTML output, the bundled companion stylesheet automatically maps those same family classes to cross-platform, generic web fallbacks `serif`, `sans-serif`, and `monospace`.

To load and customize these fonts to match your preferred web typography, structure your project's main stylesheet as follows:

```css
/* Load custom web fonts from Google Fonts */
@import url('https://fonts.googleapis.com/css2?family=Noto+Serif:ital,wght@0,100..900;1,100..900&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Noto+Sans:ital,wght@0,100..900;1,100..900&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Fira+Mono:wght@400;500;700&display=swap');

/* Import the filter rules to inherit your custom configuration variables */
@import url("fonts-and-alignment.css");

:root {
  /* Customize the baseline document font size (maps to .pfa-size-normal) */
  --pfa-normal-size: 1rem; /* Corresponds to your base text size, e.g., 12pt */

  /* Customize typeface selections for each family class */
  --pfa-mainfont: "Noto Serif", serif;     /* Customizes .pfa-family-serif */
  --pfa-sansfont: "Noto Sans", sans-serif;  /* Customizes .pfa-family-sans */
  --pfa-monofont: "Fira Mono", monospace;   /* Customizes .pfa-family-mono */
}
```

The `--pfa-normal-size` property acts as your typographic baseline. All other font sizing classes (`.pfa-size-3xs` through `.pfa-size-3xl`) scale up or down proportionally from whatever custom value you declare here (such as `1rem`), mimicking LaTeX's relative scaling behaviors on the web.

#### Customization and Token Reuse (HTML Only)

The companion stylesheet explicitly exposes the complete LaTeX-scaled hierarchy and family definitions as native CSS Custom Properties inside the `:root` block. This makes them fully available for global customization if desired, as well as direct reuse in other custom elements within your stylesheets (such as sidebars, headers, or navigation menus) to ensure uniform typographic proportions across your entire web layout:

* Sizing Range: `var(--pfa-size-3xs)` through `var(--pfa-size-3xl)`
* Font Families: `var(--pfa-mainfont)`, `var(--pfa-sansfont)`, and `var(--pfa-monofont)`

```css
.client-custom-sidebar {
  /* Safely reuse design tokens for independent interface elements */
  font-size: var(--pfa-size-s);
  font-family: var(--pfa-sansfont);
}
```

> ⚠️ **Backend Limitation:** These design tokens are purely runtime CSS variables for web rendering engines. They have no effect on LaTeX or Typst compilation workflows, which must rely on standard Pandoc variables or native style overrides.

## Markdown Syntax

The filter uses native Pandoc elements to apply styles. Use **Bracketed Spans** for inline text elements and **Fenced Divs** for block-level elements.

### Inline Elements (Bracketed Spans)

Best for styling words, phrases, or short inline selections:

```markdown
[This text is bold.]{.pfa-weight-bold}

[This text is italic and large.]{.pfa-style-italic .pfa-size-l}

[This text is green on a pale background.]{pfa-color="forestgreen" pfa-bg-color="honeydew" pfa-padding="0.1em 0.4em"}
```

### Block Elements (Fenced Divs)

Best for styling entire paragraphs, quotes, or multi-line sections:

```markdown
::: {.pfa-align-center}
An entire block of text centered on the page.
:::

::: {.pfa-family-sans .pfa-weight-bold pfa-color="midnightblue"}
A complete bold, sans-serif block of content styled in midnight blue.
:::
```

## Compilation and Usage

If you are using **Quarto**, no special compilation configuration is needed—simply execute `quarto render document.qmd`. For **Pandoc**, apply the filter and assets via the command line or a defaults file configuration.

### PDF Generation (LaTeX)

Compile using the Lua filter along with an explicit LaTeX rendering engine and the `tcolorbox` preamble:

```bash
pandoc \
  --lua-filter=fonts-and-alignment.lua \
  --include-in-header=pfa-tcolorbox-preamble.tex \
  --pdf-engine=lualatex \
  --output=document.pdf \
  document.md
```

Or declare them cleanly inside a Pandoc defaults YAML file:

```yaml
filters:
  - fonts-and-alignment.lua
include-in-header:
  - pfa-tcolorbox-preamble.tex
pdf-engine: lualatex
```

### PDF Generation (Typst)

No extra assets are required:

```bash
pandoc \
  --lua-filter=fonts-and-alignment.lua \
  --to=typst \
  --output=document.pdf \
  document.md
```

### HTML Generation

Compile using both the Lua filter and the companion stylesheet. Use the `--standalone` flag if you need a complete, self-contained web page. If you are generating raw HTML body fragments to feed into a static site generator (like Pelican or Hugo), simply omit the standalone flag:

```bash
pandoc \
  --lua-filter=fonts-and-alignment.lua \
  --css=fonts-and-alignment.css \
  --standalone \
  --output=document.html \
  document.md
```

Or declare them cleanly inside a Pandoc defaults YAML file:

```yaml
filters:
  - fonts-and-alignment.lua
css:
  - fonts-and-alignment.css
standalone: true  # Omit or set to false if building content fragments for an SSG
```

## Class Reference

### Font Sizing

Nine sizing hooks, applicable to both Bracketed Spans and Fenced Divs. In Typst and HTML the sizes are relative (`em`) multiples of the base size.

| Class | LaTeX Equivalent | Description |
|--------|--------|--------|
| `pfa-size-3xs` | `\tiny` | Tiny |
| `pfa-size-2xs` | `\scriptsize` | Script size |
| `pfa-size-xs` | `\footnotesize` | Footnote size |
| `pfa-size-s` | `\small` | Small |
| `pfa-size-normal` | `\normalsize` | Normal |
| `pfa-size-l` | `\large` | Large |
| `pfa-size-xl` | `\Large` | Extra large |
| `pfa-size-2xl` | `\LARGE` | Extra-extra large |
| `pfa-size-3xl` | `\huge` | Huge |

### Font Weight and Style

| Class | LaTeX (Bracketed Span / Fenced Div) | Description |
| :--- | :--- | :--- |
| `pfa-weight-normal` | `\textnormal{…}` / `{\normalfont …}` | Normal weight |
| `pfa-weight-medium` | `\textmd{…}` / `{\mdseries …}` | Medium weight |
| `pfa-weight-bold` | `\textbf{…}` / `{\bfseries …}` | Bold |
| `pfa-style-emph` | `\emph{…}` / `{\em …}` | Emphasis |
| `pfa-style-upright` | `\textup{…}` / `{\upshape …}` | Upright |
| `pfa-style-italic` | `\textit{…}` / `{\itshape …}` | Italic |
| `pfa-style-slanted` | `\textsl{…}` / `{\slshape …}` | Slanted |
| `pfa-style-smallcaps` | `\textsc{…}` / `{\scshape …}` | Small Caps |

### Font Family

| Class | LaTeX (Bracketed Span / Fenced Div) | Description |
| :--- | :--- | :--- |
| `pfa-family-serif` | `\textrm{…}` / `{\rmfamily …}` | Serif |
| `pfa-family-sans` | `\textsf{…}` / `{\sffamily …}` | Sans-Serif |
| `pfa-family-mono` | `\texttt{…}` / `{\ttfamily …}` | Monospace |

> ⚠️ **Font Support:** Make sure your selected fonts actually provide the requested shapes and weights. LaTeX and Typst may substitute alternatives when they are unavailable.

### Text Casing

Both classes work for Bracketed Spans and Fenced Divs. The transformation operates directly on AST text nodes, so the resulting case survives copy-and-paste from the rendered document.

| Class | Description |
|--------|--------|
| `pfa-case-upper` | Uppercase every letter |
| `pfa-case-lower` | Lowercase every letter |

### Text Alignment

The `pfa-align-*` family controls text alignment within a Fenced Div while preserving hard line breaks (`\`). These classes map to `\raggedright`, `\centering` and `\raggedleft` in LaTeX, `#align(...)` in Typst, and `text-align` in HTML. They apply to Fenced Divs only.

| Class | Behavior |
|--------|--------|
| `pfa-align-left` | Left-aligned layout |
| `pfa-align-center` | Centered layout |
| `pfa-align-right` | Right-aligned layout |

```markdown
::: {.pfa-align-center}
First centered line\
Second centered line\
Third centered line
:::
```

## Color and Boxes

Color and box styling are controlled by attributes (not classes) and work on both Bracketed Spans and Fenced Divs.

| Attribute | Description |
| :--- | :--- |
| `pfa-color` | Text color. Also colors links inside the element. |
| `pfa-bg-color` | Background fill color. |
| `pfa-padding` | Internal spacing, using CSS-style shorthand with one to four values (`1`, `2`, `3` and `4` values follow the CSS rules). |
| `pfa-bg-border-width` | Border thickness. Defaults to `1pt` when a border color is set. |
| `pfa-bg-border-color` | Border color. Defaults to black when only a border width is set. |
| `pfa-bg-radius` | Uniform corner radius. |

Setting any of `pfa-bg-color`, `pfa-padding`, `pfa-bg-border-width`, `pfa-bg-border-color` or `pfa-bg-radius` creates a box. Inline spans become an inline box (`\tcbox`, `#box`); Fenced Divs become a block (`tcolorbox`, `#block(width: 100%)`) that can break across pages in LaTeX.

> ⚠️ **Units:** Only `pt`, `em` and `ex` are accepted for `pfa-padding`, `pfa-bg-border-width` and `pfa-bg-radius`, to guarantee identical results across backends. Any other unit is replaced by the numeric value with a default unit (`pt` for padding and border width, `em` for radius) and a warning is written to `stderr`. We recommend `pt` for borders and `em` for radii.

```markdown
This is a [badge]{pfa-bg-color="aliceblue" pfa-color="navy" pfa-padding="0.2em 0.6em" pfa-bg-border-width="0.5pt" pfa-bg-border-color="steelblue" pfa-bg-radius="1em"} inside a sentence.

::: {pfa-bg-color="#FFF8DC" pfa-padding="8pt 12pt" pfa-bg-border-color="goldenrod" pfa-bg-radius="0.3em"}
A padded, bordered, rounded callout block.
:::
```

### Solid Colors

Accepts [CSS3 named colors](https://www.w3.org/TR/css-color-3/#svg-color), Typst's named colors (prefixed with `typst`, e.g. `typstnavy`), and hexadecimal values in 3- or 6-digit form. Color names are case-insensitive and all non-alphanumeric characters are ignored, so `mediumvioletred`, `MediumVioletRed`, `Medium Violet Red`, `medium-violet-red` and `medium_violet_red` resolve identically.

```markdown
[crimson sample]{pfa-color="crimson"}
[hex sample]{pfa-color="#2E8B57"}
[shorthand hex sample]{pfa-color="#666"}
```

> ⚠️ **Unknown color names halt the build.** A value consisting only of letters and hyphens that matches no known color (and contains no `!`) raises an error rather than passing a bad value to the LaTeX engine.

### Color Mixing

The filter supports LaTeX's `xcolor` percentage syntax. It is passed to `xcolor` unchanged for LaTeX, translated to `color.mix()` for Typst and to `color-mix(in srgb, …)` for HTML.

The mixing syntax uses the exclamation mark (`!`) to separate values:

| Mixing Type | Syntax Pattern | Description & Example |
| :--- | :--- | :--- |
| Tinting | `BaseColor!Percentage` | Blends with white. `Maroon!30` keeps 30% Maroon and 70% white. |
| Shading | `BaseColor!Percentage!black` | Blends with black. `MediumVioletRed!80!black` keeps 80% MediumVioletRed and 20% black. |
| Two-Color Mix | `BaseColor!Percentage!MixColor` | Blends two specific colors. `RoyalBlue!50!ForestGreen` yields a 50/50 mix of both colors. |

> ⚠️ **LaTeX casing rule:** In LaTeX the expression is handed to `xcolor` verbatim, so color names must be ones `xcolor` defines: the [19 core LaTeX colors](https://www.overleaf.com/learn/latex/Using_colours_in_LaTeX#Reference_guide) in **lowercase**, and the `svgnames` colors in **PascalCase** (which requires `\usepackage[svgnames]{xcolor}`). Following this convention keeps mixed colors portable across all backends.

```markdown
[Tinted]{pfa-color="Maroon!40"}
[Shaded]{pfa-color="MediumVioletRed!80!black"}
[Mixed]{pfa-color="RoyalBlue!50!ForestGreen"}
```

### Inheriting Colors

When applied to a Fenced Div, all enclosed content inherits the color unless explicitly overridden. Links inside a colored element take on its color in LaTeX (via `hyperref`), Typst and HTML.

```markdown
::: {pfa-color="darkslategray"}
The entire Fenced Div inherits dark slate gray.

[This span overrides to tomato.]{pfa-color="tomato"}

The remainder reverts to the parent color.
:::
```

## Combining Classes

Classes and attributes compose freely on both Bracketed Spans and Fenced Divs.

```markdown
[Sample]{.pfa-weight-bold .pfa-family-sans .pfa-size-l pfa-color="red"}

[Sample]{.pfa-style-smallcaps pfa-color="forestgreen" pfa-bg-color="honeydew" pfa-padding="0.1em 0.4em"}

::: {.pfa-align-center .pfa-family-sans .pfa-weight-bold .pfa-size-l pfa-color="midnightblue"}
A centered, bold, sans-serif, large, midnight-blue Fenced Div.
:::
```

Unrecognized `pfa-*` classes are reported with a warning on `stderr` and otherwise ignored.

## Troubleshooting

### Colors don't appear in PDF output

The filter emits `\color{…}` and `\definecolor{…}` commands, which require the `xcolor` package. Most modern Pandoc templates load it automatically. If yours does not:

```yaml
header-includes:
  - \usepackage[dvipsnames,svgnames]{xcolor}
```

### Backgrounds, borders or padding break the PDF build

These features use `tcolorbox` with its `most` library. Make sure it is loaded (see [PDF Requirements](#pdf-requirements)) and that your TeX installation includes it:

```bash
tlmgr install tcolorbox pgf
```

### Build stops with "Undefined color keyword"

A color value made only of letters did not match any CSS3 or Typst color name. Check the spelling, or use a hex code such as `#FF0000`.

### Font sizes don't scale as expected

The HTML stylesheet derives all typography sizes from the `--pfa-normal-size` CSS custom property.

```css
:root {
  --pfa-normal-size: 1rem;
}
```

Changing this value scales the entire typography hierarchy while preserving the relative proportions between size classes.

## Migration Guide: Upgrading to v3.0.0

All legacy, un-namespaced classes and shorthand aliases have been removed as of version 3.0.0 of this filter. The engine now operates exclusively on the `pfa-*` namespace, organized by category: `pfa-weight-*`, `pfa-style-*`, `pfa-family-*`, `pfa-size-*`, `pfa-case-*` and `pfa-align-*`.

> ⚠️ **Breaking Change Notice:** If you are migrating older documents, you must update your markup to use the namespaced equivalents (e.g., replacing `.bold` or `.bf` with `.pfa-weight-bold`) to ensure consistent rendering across HTML, LaTeX, and Typst backends.

### Complete Namespace Mapping Index

| Legacy Class (Removed) | Current Class | Scope |
| :--- | :--- | :--- |
| `.bold`, `.bf` | `.pfa-weight-bold` | Spans & Divs |
| `.medium`, `.md` | `.pfa-weight-medium` | Spans & Divs |
| `.normalfont`, `.nf` | `.pfa-weight-normal` | Spans & Divs |
| `.italic`, `.it` | `.pfa-style-italic` | Spans & Divs |
| `.slanted`, `.sl` | `.pfa-style-slanted` | Spans & Divs |
| `.upright`, `.up` | `.pfa-style-upright` | Spans & Divs |
| `.emphasis` | `.pfa-style-emph` | Spans & Divs |
| `.smallcaps`, `.sc` | `.pfa-style-smallcaps` | Spans & Divs |
| `.monospace`, `.tt` | `.pfa-family-mono` | Spans & Divs |
| `.sans`, `.sf` | `.pfa-family-sans` | Spans & Divs |
| `.serif`, `.rm` | `.pfa-family-serif` | Spans & Divs |
| `.upper`, `.lower` | `.pfa-case-upper`, `.pfa-case-lower` | Spans & Divs |
| `.xsmall` | `.pfa-size-xs` | Spans & Divs |
| `.small` | `.pfa-size-s` | Spans & Divs |
| `.normal` | `.pfa-size-normal` | Spans & Divs |
| `.large` | `.pfa-size-l` | Spans & Divs |
| `.xlarge` | `.pfa-size-xl` | Spans & Divs |
| `.xxlarge` | `.pfa-size-2xl` | Spans & Divs |
| `.huge` | `.pfa-size-3xl` | Spans & Divs |
| `pfa-font-color` attribute | `pfa-color` attribute | Spans & Divs |

### Migration Examples

#### Inline Typography & Shorthands

* **Before:** `This is [important text]{.bold} and some [code block terms]{.tt}.`
* **After:** `This is [important text]{.pfa-weight-bold} and some [code block terms]{.pfa-family-mono}.`

#### Layout & Container Text Blocks

* **Before:**

    ```markdown
    ::: {.large}
    This block is scaled up globally using a legacy layout class.
    :::
    ```

* **After:**

    ```markdown
    ::: {.pfa-size-l}
    This block is scaled up globally using the namespaced class.
    :::
    ```

## Acknowledgements

Special thanks to Albert Krewinkel and Benct Philip Jonsson for their valuable feedback and suggestions during the development of this filter.

## License

MIT — see `LICENSE` for the full text.
