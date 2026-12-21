// 《用 Python 学渗流理论》中文译本样式与辅助函数
// 原作者：Anders Malthe-Sørenssen（Lecture Notes in Physics 1029, Springer 2024）
// 中文翻译：坟头草
// 排版：Typst 0.15.1 + CeTZ 0.5.3

// ---------- 颜色 ----------
#let accent = rgb("#1f4e79")
#let accent-soft = rgb("#e8eef5")
#let ink-soft = luma(95)
#let rule-gray = luma(180)

// ---------- 统一样式包装 ----------
// 必须通过 main.typ 的 #show: book 生效，避免顶层 set/show 不继承的问题
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))

  // 标题字体：无衬线中文 + Times 西文
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))

  // 一级标题：章标题，单行纯文本，居中
  show heading.where(level: 1): it => block(
    above: 1.0em, below: 1.35em, width: 100%, {
      align(center, {
        set text(font: ("Noto Sans SC", "Times New Roman"), size: 19.5pt,
                 weight: "bold", fill: accent)
        it.body
      })
      v(0.45em)
      align(center, line(length: 30%, stroke: 0.7pt + accent.lighten(35%)))
    }
  )

  // 二级标题：节标题
  show heading.where(level: 2): it => block(
    above: 1.15em, below: 0.55em, {
      set text(font: ("Noto Sans SC", "Times New Roman"), size: 12.8pt,
               weight: "bold", fill: accent)
      it.body
    }
  )

  // 三级标题（若使用）：小标题
  show heading.where(level: 3): it => block(
    above: 0.9em, below: 0.35em, {
      set text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt,
               weight: "bold", fill: rgb("#2b5f8a"))
      it.body
    }
  )

  // 列表全局：取消首行缩进
  show list: set par(first-line-indent: 0pt, leading: 0.78em)
  show enum: set par(first-line-indent: 0pt, leading: 0.78em)

  // 行内代码
  show raw.where(block: false): it => box(
    fill: rgb("#f1f4f8"), inset: (x: 2.5pt, y: 1pt), radius: 1.5pt,
    text(font: ("Consolas", "DejaVu Sans Mono"), size: 9.2pt, it.text)
  )

  // 块级代码
  show raw.where(block: true): it => block(
    width: 100%, above: 0.65em, below: 0.75em, breakable: true,
    fill: rgb("#f5f4ef"), stroke: (left: 1.4pt + rgb("#9fb4c9")),
    inset: (x: 8pt, y: 6pt), radius: 2pt,
    {
      set text(font: ("Consolas", "DejaVu Sans Mono"),
               size: 8.4pt, lang: "en", region: "us", hyphenate: false)
      set par(first-line-indent: 0pt, leading: 0.58em, spacing: 0.45em,
              justify: false)
      it
    }
  )

  body
}

// ---------- 数学宏 ----------
#let EE = math.EE
#let PP = math.PP
#let RR = math.RR
#let NN = math.NN
#let ZZ = math.ZZ
#let Pi = math.Pi
#let dd = math.upright("d")
#let e = math.upright("e")

// ---------- 章与节 ----------
#let chapter(num, title) = {
  pagebreak(weak: true)
  heading(level: 1, outlined: true, bookmarked: true)[第 #num 章　#title]
}

#let section(num, title) = heading(level: 2, outlined: true, bookmarked: true)[#num　#title]

// 原书无编号的粗体小标题（不进入目录与书签）
#let topic(title) = block(
  above: 0.85em, below: 0.3em, width: 100%,
  text(font: ("Noto Sans SC", "Times New Roman"), size: 10.8pt,
       weight: "bold", fill: rgb("#2b5f8a"))[#title]
)

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%, above: 0.5em, below: 0.5em, breakable: false,
  grid(
    columns: (1fr, auto),
    align(center, body),
    align(right + horizon, pad(left: 8pt, text(size: 9pt, fill: ink-soft)[（#num）])),
  ),
)

// 无编号居中公式
#let ceq(body) = block(above: 0.45em, below: 0.45em, align(center, body))

// ---------- 定义 / 结论框 ----------
#let defbox(title, body) = block(
  width: 100%, above: 0.75em, below: 0.75em, breakable: true,
  inset: (left: 10pt, right: 7pt, y: 5pt),
  stroke: (left: 1.5pt + accent),
  fill: rgb("#f4f7fb"),
  {
    set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.55em)
    set text(size: 9.6pt)
    text(weight: "bold", fill: accent)[#title]
    h(0.6em)
    body
  },
)

// ---------- 图 ----------
#let fig(num, img, cap) = block(
  width: 100%, above: 0.8em, below: 0.85em, breakable: false,
  {
    align(center, img)
    v(0.4em)
    align(center, block(width: 88%, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
      set text(size: 9.2pt)
      text(weight: "bold", font: ("Noto Sans SC", "Times New Roman"), fill: luma(35))[图 #num]
      h(0.5em)
      cap
    }))
  },
)

// ---------- 表 ----------
#let tab(num, cap, body) = block(
  width: 100%, above: 0.8em, below: 0.85em, breakable: false,
  {
    align(center, block(width: 88%, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
      set text(size: 9.2pt)
      text(weight: "bold", font: ("Noto Sans SC", "Times New Roman"), fill: luma(35))[表 #num]
      h(0.5em)
      cap
    }))
    v(0.35em)
    align(center, body)
  },
)

// 表注（在表下方）
#let tabnote(body) = block(
  width: 88%, above: 0.3em, below: 0.7em,
  {
    set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
    set text(size: 8.8pt, fill: ink-soft)
    body
  },
)

// ---------- 列表 ----------
#let blist(..items) = {
  let cells = items.pos().map(it => (text(fill: accent)[•], it)).flatten()
  grid(columns: (auto, 1fr), column-gutter: 0.55em, row-gutter: 0.28em,
       align: (left + top, left + top), ..cells)
}

// 带 (a)(b) 标签的分项
#let parts(..items) = {
  let cells = ()
  for it in items.pos() {
    cells += (it.at(0), it.at(1))
  }
  grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.28em,
       align: (left + top, left + top), ..cells)
}

// ---------- 习题 ----------
#let exercise(num, title, body) = block(
  above: 0.75em, below: 0.7em, breakable: true, {
    set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.5em)
    text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10pt, fill: rgb("#1f3d5c"))[习题 #num]
    if title != none {
      h(0.35em)
      text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10pt)[（#title）]
    }
    h(0.5em)
    body
  },
)

// ---------- 参考文献条目 ----------
#let refitem(num, body) = block(
  above: 0.28em, below: 0.28em, breakable: true,
  grid(columns: (2.0em, 1fr), column-gutter: 0.25em,
       align: (right + top, left + top),
       text(size: 9.3pt, fill: luma(60))[#num.],
       {
         set par(first-line-indent: 0pt, leading: 0.74em, justify: true)
         set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.3pt)
         body
       })
)

// ---------- 页眉 ----------
#let running-header() = context {
  let p = counter(page).get().first()
  let all-hs = query(heading.where(level: 1))
  let on-page = all-hs.filter(h => h.location().page() == here().page())
  let before-hs = query(heading.where(level: 1).before(here()))
  if on-page.len() > 0 or before-hs.len() > 0 {
    let name = if on-page.len() > 0 { on-page.first().body } else { before-hs.last().body }
    set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, fill: ink-soft)
    grid(
      columns: (1fr, auto),
      align(left, text(size: 8.2pt, name)),
      align(right, text(size: 8.6pt, counter(page).display("1"))),
    )
    v(-4pt)
    line(length: 100%, stroke: 0.4pt + rule-gray)
  }
}
