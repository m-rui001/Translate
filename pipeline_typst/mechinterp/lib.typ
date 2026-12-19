// 公共样式与辅助函数
#let callout-colors = (
  blue: (edge: rgb("#335C84"), bg: rgb("#F2F5F7")),
  green: (edge: rgb("#4D9470"), bg: rgb("#F2F7F5")),
  red: (edge: rgb("#B84D4D"), bg: rgb("#FAF2F2")),
  teal: (edge: rgb("#4D9494"), bg: rgb("#F2F7F7")),
  orange: (edge: rgb("#AE8433"), bg: rgb("#F7F3EB")),
)
#let callout(kind, title, body) = {
  let c = callout-colors.at(kind, default: callout-colors.blue)
  block(width: 100%, fill: c.bg, stroke: (left: 2.4pt + c.edge), inset: (x: 11pt, y: 8pt), radius: 2pt, above: 0.85em, below: 0.85em, breakable: true)[
    #if title != none [
      #set par(first-line-indent: 0em, justify: false)
      #block(sticky: true, width: 100%, below: 0.45em)[
        #text(weight: "bold", fill: c.edge, size: 10.8pt)[#title]
      ]
    ]
    #body
  ]
}
#let fig(path, cap, width: 90%) = figure(
  image(path, width: width),
  caption: cap,
  supplement: [图],
)
#let widefig(path, cap, width: 100%) = figure(
  image(path, width: width),
  caption: cap,
  supplement: [图],
)
#let tablefig(body, cap, columns) = figure(
  table(columns: columns, ..body),
  caption: cap,
  supplement: [表],
)
