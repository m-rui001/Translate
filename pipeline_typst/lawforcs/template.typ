// Law for Computer Scientists and Other Folk — Chinese Typst template
// Chinese typography and reusable components.

#let book-title = "计算机科学家所需的法律"
#let book-subtitle = "Law for Computer Scientists and Other Folk"
#let translator = "坟头草译"
#let body-started = state("body-started", false)

// Wrap the whole document with #show: book-setup so that all page, text,
// paragraph, and heading rules apply to included chapter files as well.
#let book-setup(body) = {
  set document(
    title: "计算机科学家所需的法律（坟头草译）",
    author: "Mireille Hildebrandt（米蕾耶·希尔德布兰特）著；坟头草译",
  )

  set page(
    paper: "a4",
    margin: (inside: 2.35cm, outside: 2.0cm, top: 2.35cm, bottom: 2.25cm),
    numbering: "1",
    number-align: center,
    header: context {
      if body-started.get() {
        set text(size: 8.5pt, fill: luma(110), font: "Noto Serif SC")
        grid(
          columns: (1fr, auto),
          align(left)[#book-title],
          align(right)[#translator],
          gutter: 1em,
        )
        v(-2pt)
        line(length: 100%, stroke: 0.35pt + luma(185))
      }
    },
  )

  set text(
    lang: "zh",
    region: "cn",
    font: ("Times New Roman", "Noto Serif SC"),
    size: 10.5pt,
    hyphenate: true,
  )

  set par(
    first-line-indent: (amount: 2em, all: true),
    justify: true,
    leading: 0.78em,
    spacing: 1.1em,
  )

  set heading(numbering: none)
  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.4pt, font: "Noto Serif SC")
  set figure.caption(separator: "　")

  // Heading styles: level 1 = Part / front matter, 2 = Chapter,
  // 3 = section, 4 = subsection, 5 = subsubsection.
  show heading.where(level: 1): it => block(
    above: 2.5em,
    below: 1.4em,
    align(center)[
      #set text(font: "Noto Sans SC", size: 24pt, weight: "bold", fill: rgb("#2b2b2b"))
      #it.body
    ],
  )

  show heading.where(level: 2): it => block(
    above: 1.0em,
    below: 1.4em,
    breakable: false,
    {
      set text(font: "Noto Sans SC", size: 19pt, weight: "bold", fill: rgb("#222222"))
      it.body
    },
  )

  show heading.where(level: 3): it => block(
    above: 1.5em,
    below: 0.8em,
    breakable: false,
    {
      set text(font: "Noto Sans SC", size: 13.5pt, weight: "bold", fill: rgb("#222222"))
      it.body
    },
  )

  show heading.where(level: 4): it => block(
    above: 1.2em,
    below: 0.6em,
    breakable: false,
    {
      set text(font: "Noto Sans SC", size: 11.8pt, weight: "bold", fill: rgb("#2b2b2b"))
      it.body
    },
  )

  show heading.where(level: 5): it => block(
    above: 1.0em,
    below: 0.5em,
    breakable: false,
    {
      set text(font: "Noto Sans SC", size: 11pt, weight: "bold", fill: rgb("#2b2b2b"))
      it.body
    },
  )

  body
}

// Chapter opening.
#let chapter-heading(num, title) = {
  pagebreak(weak: true)
  counter(footnote).update(0)
  heading(level: 2, outlined: true, bookmarked: true)[第#(num)章　#title]
}

// Part title page with introductory abstract.
#let part-page(kicker, title, intro) = {
  pagebreak(weak: true)
  heading(level: 1, outlined: true, bookmarked: true)[#kicker　#title]
  v(1.2em)
  align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 2em, justify: true, leading: 0.85em)
      #set text(size: 10.5pt)
      #intro
    ]
  ]
  v(1.5em)
  pagebreak()
}

// Shaded and ruled box for examples, cases, and side notes.
#let casebox(body) = block(
  width: 100%,
  fill: rgb("#f5f3ee"),
  stroke: (left: 2.2pt + rgb("#7d725f")),
  inset: (left: 13pt, right: 12pt, top: 10pt, bottom: 10pt),
  radius: 0pt,
  above: 1.0em,
  below: 1.0em,
  breakable: true,
  {
    set text(size: 9.6pt)
    set par(first-line-indent: 2em, justify: true, leading: 0.72em, spacing: 0.9em)
    body
  },
)

// Indented and ruled quote (statutes, judgments, extracts).
#let quote-block(body) = block(
  width: 100%,
  stroke: (left: 1.6pt + rgb("#b5b0a5")),
  inset: (left: 16pt, right: 10pt, top: 6pt, bottom: 6pt),
  above: 0.9em,
  below: 0.9em,
  breakable: true,
  {
    set text(size: 9.5pt)
    set par(first-line-indent: 2em, justify: true, leading: 0.7em, spacing: 0.85em)
    body
  },
)

// Hanging-indent list item that retains its original marker (1., •, (a), etc.).
#let list-item(level, body) = block(
  above: 0.22em,
  below: 0.22em,
  breakable: true,
  inset: (left: 0.6em + level * 1.5em),
  {
    set par(justify: true, first-line-indent: 0em, hanging-indent: 1.05em)
    body
  },
)

#let quote-list-item(level, body) = block(
  above: 0.2em,
  below: 0.2em,
  breakable: true,
  inset: (left: 0.4em + level * 1.3em),
  {
    set par(justify: true, first-line-indent: 0em, hanging-indent: 1.05em)
    body
  },
)

// Reference group heading and numbered reference item.
#let ref-group(body) = block(
  above: 1.25em,
  below: 0.4em,
  breakable: false,
  {
    set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, weight: "bold", fill: rgb("#333333"))
    body
  },
)

#let ref-item(n, body) = block(
  above: 0.28em,
  below: 0.28em,
  breakable: true,
  {
    set text(size: 9.6pt, font: ("Times New Roman", "Noto Serif SC"))
    set par(justify: true, first-line-indent: 0em)
    let label = "[" + str(n) + "]"
    grid(
      columns: (auto, 1fr),
      column-gutter: 0.45em,
      align: (left + top, left + top),
      text(fill: rgb("#444444"))[#label],
      body,
    )
  },
)

// Figure with Chinese caption (the caption itself already carries "图x.y").
#let book-figure(path, cap) = figure(
  image(path, width: 80%),
  caption: cap,
  supplement: none,
)

// Figure with a redrawn vector body (CeTZ / Typst) and Chinese caption.
#let book-figure-cetz(body, cap) = figure(
  body,
  caption: cap,
  supplement: none,
)
