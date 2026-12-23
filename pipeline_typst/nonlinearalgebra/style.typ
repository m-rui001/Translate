// 《非线性代数导引》版式与公共组件
// 原书：Mateusz Michałek & Bernd Sturmfels, Invitation to Nonlinear Algebra
// AMS Graduate Studies in Mathematics 211, 2021
// 中文翻译：坟头草

#let c-thm = rgb("#1f4e79")
#let c-def = rgb("#7a3e3e")
#let c-ex = rgb("#3e5f8a")
#let c-rem = rgb("#5a5a5a")
#let c-exer = rgb("#0f6b5c")

// 全局版式封装：必须由 main.typ 的 #show: book 调用
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  set heading(numbering: "1.1")
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show heading: set block(sticky: true)
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.8em)
  show heading: set block(above: 1.1em, below: 0.6em)

  // 章标题：视觉上两行（“第 N 章”与标题），标题本体保持单行
  show heading.where(level: 1): it => context {
    let n = counter(heading).get().first()
    block(above: 1.5em, below: 1.35em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false)
      #align(center, text(size: 10pt, fill: luma(110), tracking: 0.22em)[第 #n 章])
      #v(0.32em)
      #align(center, text(size: 18.5pt, weight: "bold", it.body))
    ]
  }
  show heading.where(level: 1, numbering: none): it => block(above: 1.4em, below: 1.1em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, text(size: 17pt, weight: "bold", it.body))
  ]
  show heading.where(level: 2): it => block(above: 1.05em, below: 0.55em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 13pt, weight: "bold")[#context counter(heading).display(it.numbering)　#it.body]
  ]
  show heading.where(level: 2, numbering: none): it => block(above: 1.05em, below: 0.55em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 13pt, weight: "bold")[#it.body]
  ]
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.45em)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 11.4pt, weight: "bold")[#context counter(heading).display(it.numbering)　#it.body]
  ]

  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show table: set par(first-line-indent: 0pt, justify: false)
  show math.equation.where(block: true): it => layout(size => {
    let w = measure(box(it)).width
    if w > size.width { scale(x: size.width / w * 100%, reflow: true, it) } else { it }
  })
  set math.equation(numbering: none)
  body
}

// ---------- 数学简写 ----------
#let inprec = math.op("in", limits: false)
#let supp = math.op("supp", limits: false)

// ---------- 编号环境（同一章内统一连续编号） ----------
#let _envc = counter("env")
#let _env(kind, color, body) = {
  _envc.step()
  context {
    let n = _envc.get().first()
    let ch = counter(heading).get().first()
    block(width: 100%, above: 0.7em, below: 0.75em,
          inset: (left: 8pt, right: 4pt, y: 3pt), stroke: (left: 1.3pt + color),
          breakable: true)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.65em)
      #text(weight: "bold", fill: color)[#kind #ch.#n]#h(0.42em)#body
    ]
  }
}
#let defn(body) = _env("定义", c-def, body)
#let thm(body) = _env("定理", c-thm, body)
#let prop(body) = _env("命题", c-thm, body)
#let lem(body) = _env("引理", c-thm, body)
#let cor(body) = _env("推论", c-thm, body)
#let example(body) = _env("例", c-ex, body)
#let remark(body) = _env("注记", c-rem, body)
#let exer(body) = _env("习题", c-exer, body)
#let question(body) = _env("问题", c-thm, body)
#let conj(body) = _env("猜想", c-thm, body)

// 证明环境
#let proof(body) = block(width: 100%, above: 0.55em, below: 0.75em, breakable: true)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.84em, spacing: 0.6em)
  #text(weight: "bold", style: "italic")[证明。]#h(0.3em)#body#h(0.25em)#h(1fr)#text[□]
]

// 无编号小标题
#let subhead(body) = block(above: 0.85em, below: 0.3em)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(weight: "bold", size: 10.6pt, fill: rgb("#2d4a63"))[#body]
]

// ---------- 列表 ----------
#let items(..b) = {
  let xs = b.pos()
  set text(size: 10.2pt)
  grid(columns: (auto, 1fr), column-gutter: 0.55em, row-gutter: 0.3em,
    ..xs.map(x => (text(fill: c-thm)[•], { set par(first-line-indent: 0pt, justify: true, leading: 0.84em); x })).flatten())
}

#let numitems(..b) = {
  let xs = b.pos()
  set text(size: 10.2pt)
  grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.32em,
    ..xs.enumerate().map(p => {
      let i = p.at(0); let x = p.at(1)
      (text(fill: c-thm)[(#(i + 1))], { set par(first-line-indent: 0pt, justify: true, leading: 0.84em); x })
    }).flatten())
}

// 习题：grid 两列，编号 (1)…
#let exercises(..b) = {
  let xs = b.pos()
  set text(size: 10.1pt)
  grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.45em,
    ..xs.enumerate().map(p => {
      let i = p.at(0); let x = p.at(1)
      (text(fill: c-thm)[(#(i + 1))], { set par(first-line-indent: 0pt, justify: true, leading: 0.82em); x })
    }).flatten())
}

// ---------- 图注/表注：88% 宽块内两端对齐，行距 0.72em ----------
#let caption-block(kind, num, cap) = align(center, block(width: 88%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.4em)
  #set align(left)
  #set text(size: 9.2pt)
  #text(weight: "bold", fill: c-thm)[#kind #num]#h(0.55em)#cap
])

// 无编号行间公式
#let dm(body) = block(width: 100%, above: 0.65em, below: 0.65em, align(center, body))

// 带编号的行间公式
#let eqn(num, body) = block(width: 100%, above: 0.75em, below: 0.75em)[
  #set par(first-line-indent: 0pt)
  #grid(columns: (1fr, 3.0em), align(center, body), align(right, text(size: 9.3pt, fill: luma(70))[#("(" + num + ")")]))
]

// 位图插图（紧边界裁切）
#let figimg(num, cap, path, width: 76%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image(path, width: width))
  #v(0.3em)
  #caption-block("图", num, cap)
]

// CeTZ 重绘示意图
#let figcetz(num, cap, body, width: 74%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.3em)
  #caption-block("图", num, cap)
]

// 双联图（左右两幅图，共用一条中文图注）
#let figtwo(num, cap, path1, path2, width: 46%) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 0.6em,
    align(center, image(path1, width: width)),
    align(center, image(path2, width: width))))
  #v(0.3em)
  #caption-block("图", num, cap)
]

// 表：题注在上
#let tbl(num, cap, body, size: 9.2pt) = block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #caption-block("表", num, cap)
  #v(0.35em)
  #align(center, text(size: size, body))
]

#let th(body) = text(weight: "bold", body)
#let td(body) = body

// 参考文献：grid 悬挂缩进
#let refs(..b) = {
  let xs = b.pos()
  set text(size: 9.3pt)
  grid(columns: (auto, 1fr), column-gutter: 0.45em, row-gutter: 0.28em,
    ..xs.enumerate().map(p => {
      let i = p.at(0); let x = p.at(1)
      (text(size: 9.3pt)[[#(i + 1)]], { set par(first-line-indent: 0pt, justify: true, leading: 0.72em); x })
    }).flatten())
}
