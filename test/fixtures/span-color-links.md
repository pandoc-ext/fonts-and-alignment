---
title: "Test Case: Links Inside Colored Spans"
---

## 1. Links Inherit the Span Color

Verifies that a link inside a span with `pfa-color` takes the span's color instead of the default link color.

```markdown
Visit [[the Pandoc manual](https://pandoc.org/MANUAL.html)]{pfa-color="mediumvioletred"} for details.
```

Visit [[the Pandoc manual](https://pandoc.org/MANUAL.html)]{pfa-color="mediumvioletred"} for details.

## 2. Hex Color with Link

Visit [[the Pandoc manual](https://pandoc.org/MANUAL.html)]{pfa-color="#239dad"} for details.

## 3. Background Color Only Leaves Links Alone

Visit [[the Pandoc manual](https://pandoc.org/MANUAL.html)]{pfa-bg-color="lightyellow"} for details.
