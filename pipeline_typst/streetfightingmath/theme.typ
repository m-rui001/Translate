// ============================================================
//  共享主题：颜色与自定义排版组件
// ============================================================
#let accent = rgb("#1f4e79")
#let accent-soft = rgb("#e8eef5")
#let ink-soft = luma(90)
#let rule-gray = luma(175)

// 章首：大号章号、章名、题记
#let chapter-open(num, title, epigraph: none, sections: ()) = {
  pagebreak(weak: true)
  block(above: 16mm, below: 8mm, {
    set par(first-line-indent: 0pt)
    text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 46pt, weight: "bold", fill: accent)[#num]
    v(2mm)
    heading(level: 1, numbering: "1", bookmarked: true, outlined: true, title)
  })
  if sections.len() > 0 {
    block(
      width: 100%,
      fill: accent-soft,
      inset: (x: 12pt, y: 9pt),
      radius: 2pt,
      above: 2mm,
      below: 6mm,
      {
        set text(size: 9pt, fill: luma(55))
        for (n, t) in sections {
          grid(columns: (2.9em, 1fr), text(fill: accent, weight: "bold")[#n], t)
        }
      },
    )
  }
  if epigraph != none {
    block(above: 7mm, below: 7mm, inset: (left: 14pt), stroke: (left: 1.6pt + accent), {
      set par(first-line-indent: 0pt, leading: 0.8em)
      text(size: 10.5pt, fill: luma(45), epigraph)
    })
  }
}

// 问题框
#let prob(num, title, body, breakable: true) = block(
  width: 100%,
  fill: rgb("#efefef"),
  inset: (x: 12pt, y: 8pt),
  radius: 1.5pt,
  above: 9pt,
  below: 9pt,
  breakable: breakable,
  {
    set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.65em)
    set text(size: 9.3pt)
    block(below: 3pt, {
      set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", size: 9.6pt)
      [问题 #num　#title]
    })
    body
  },
)

// 行内思考题
#let q(body) = block(
  width: 100%,
  inset: (left: 13pt, right: 4pt, y: 2pt),
  above: 7pt,
  below: 7pt,
  breakable: true,
  stroke: (left: 1.6pt + rgb("#7a9ab8")),
  {
    set par(first-line-indent: 0pt, leading: 0.8em)
    set text(style: "italic", fill: luma(35))
    body
  },
)

// 公式编号：eq("(1.1)", <公式>)
#let eq(num, body) = block(above: 7pt, below: 7pt, breakable: false, {
  grid(
    columns: (1fr, 2.9em),
    align(center, text(size: 10.5pt, body)),
    align(right, text(size: 8.5pt, fill: ink-soft, num)),
  )
})

// 无编号居中公式块
#let ceq(body) = block(above: 7pt, below: 7pt, align(center, text(size: 10.5pt, body)))

// 插图容器：自动编号"图 N"并配中文图注
#let _fig = counter("fig")
#let fig(body, width: 80%, caption: none) = {
  _fig.step()
  block(
    width: 100%,
    above: 10pt,
    below: 10pt,
    breakable: false,
    align(center, {
      block(width: width, align(center, body))
      if caption != none {
        v(1pt)
        context text(size: 8.5pt, fill: ink-soft, [
          #text(weight: "bold")[图 #_fig.get().first()]　#caption
        ])
      }
    }),
  )
}

// 引文摘录
#let excerpt(body) = block(
  width: 90%,
  inset: (left: 14pt, right: 8pt, y: 3pt),
  above: 7pt,
  below: 7pt,
  stroke: (left: 1.2pt + rule-gray),
  {
    set par(first-line-indent: 0pt, leading: 0.8em)
    set text(size: 9.4pt, fill: luma(55))
    body
  },
)

// 小标题（不作为章节）
#let subhead(body) = block(above: 10pt, below: 4pt, {
  set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold", fill: accent)
  body
})

// 英文术语首次出现
#let en(body) = text(fill: ink-soft, body)
