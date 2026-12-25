// 《配置、分配与政策：微观经济学笔记、习题与解答》样式与宏
// 原作者：Samuel Bowles, Weikai Chen（Open Book Publishers, 2025, CC BY-NC 4.0）
// 中文翻译：坟头草

#let c-accent = rgb("#1f4e79")
#let c-muted = luma(108)
#let c-rule = luma(168)
#let c-note-bg = rgb("#f4f6f8")

// ---------- 常用数学算符 ----------
#let EE = math.upright("E")
#let Var = math.upright("Var")
#let Cov = math.upright("Cov")

#let MRS = math.upright("MRS")
#let MRT = math.upright("MRT")
#let MC = math.upright("MC")
#let MB = math.upright("MB")
#let MP = math.upright("MP")
#let MRP = math.upright("MRP")
#let MPC = math.upright("MPC")
#let NSC = math.upright("NSC")
#let ICC = math.upright("ICC")
#let PC = math.upright("PC")
#let TIOLI = math.upright("TIOLI")
#let PD = math.upright("PD")
#let ESS = math.upright("ESS")
#let BIG = math.upright("BIG")
#let NAFTA = math.upright("NAFTA")
#let AI = math.upright("AI")
#let GDP = math.upright("GDP")
#let U = math.upright("U")
#let OLS = math.upright("OLS")
#let CARA = math.upright("CARA")

#let DE = math.upright("DE")
#let BA = math.upright("BA")
#let AB = math.upright("AB")
#let BC = math.upright("BC")
#let CD = math.upright("CD")
#let AC = math.upright("AC")
#let AD = math.upright("AD")
#let BD = math.upright("BD")
#let CE = math.upright("CE")
#let CF = math.upright("CF")
#let EF = math.upright("EF")
#let FG = math.upright("FG")
#let GH = math.upright("GH")
#let HI = math.upright("HI")
#let IJ = math.upright("IJ")
#let JK = math.upright("JK")
#let KL = math.upright("KL")
#let LM = math.upright("LM")
#let MN = math.upright("MN")
#let NO = math.upright("NO")
#let OP = math.upright("OP")
#let PQ = math.upright("PQ")
#let QR = math.upright("QR")
#let ST = math.upright("ST")
#let TU = math.upright("TU")
#let mrp = math.upright("mrp")
#let mc = math.upright("mc")
#let ac = math.upright("ac")
#let mp = math.upright("mp")
#let mrs = math.upright("mrs")
#let mrt = math.upright("mrt")
#let rhs = math.upright("rhs")
#let lhs = math.upright("lhs")
#let pi_C = math.upright("pi_C")
#let pi_D = math.upright("pi_D")
#let b_C = math.upright("b_C")
#let b_D = math.upright("b_D")
#let b_H = math.upright("b_H")
#let b_D = math.upright("b_D")
#let u_m = math.upright("u_m")
#let u_n = math.upright("u_n")
#let EB = math.upright("EB")
#let DS = math.upright("DS")
#let GB = math.upright("GB")
#let Pr = math.upright("Pr")
#let Max = math.upright("max")
#let Min = math.upright("min")
#let argmax = math.op("argmax", limits: true)
#let argmin = math.op("argmin", limits: true)

// ---------- 统一版式入口：必须在 main.typ 中 #show: book ----------
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  show link: set text(fill: c-accent)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em, justify: true)
  show footnote.entry: set text(size: 8.6pt)
  body
}

// ---------- 标题 ----------
#let chead(num, title) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true,
    [第 #num 章　#title])
}

#let fronthead(title) = {
  heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
}

#let sec(num, title) = {
  heading(level: 2, numbering: none, outlined: true, bookmarked: true,
    [#num　#title])
}

#let subhead(title) = {
  heading(level: 3, numbering: none, outlined: false, bookmarked: true, title)
}

// ---------- 章首/标题样式 ----------
#show heading.where(level: 1): it => block(above: 1.15em, below: 1.2em, align(center,
  text(size: 19pt, weight: "bold", it.body)))
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.55em,
  text(size: 13pt, weight: "bold", it.body))
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.42em,
  text(size: 11.2pt, weight: "bold", it.body))

// ---------- 带编号的行间公式 ----------
#let eqn(num, body) = block(width: 100%, above: 0.82em, below: 0.82em, breakable: false,
  grid(columns: (1fr, auto), align(center, body),
       align(right + horizon, text(size: 9.4pt, fill: luma(60))[(#num)])))

// ---------- 图 ----------
#let fig(num, cap, body) = block(width: 100%, above: 10pt, below: 11pt, breakable: false, {
  align(center, body)
  v(0.42em)
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9pt)
    [图 #num　#cap]
  })
})

// ---------- 表 ----------
#let tab(num, cap, body, brk: false) = block(width: 100%, above: 10pt, below: 12pt, breakable: brk, {
  block(width: 88%, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9pt, weight: "bold")
    [表 #num　#cap]
  })
  v(0.45em)
  align(center, body)
})

// ---------- 边栏定义/注释框 ----------
#let aside(title, body) = block(width: 94%, above: 0.65em, below: 0.7em,
  breakable: true, inset: (x: 9pt, y: 7pt), radius: 2pt,
  fill: c-note-bg, stroke: 0.5pt + luma(205),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.45em)
    set text(size: 8.9pt)
    if title != none { block(below: 0.25em, text(weight: "bold", fill: c-accent, title)) }
    body
  })

// ---------- 习题与解答 ----------
#let prob(n, body) = block(above: 0.5em, below: 0.5em, breakable: true,
  grid(columns: (auto, 1fr), column-gutter: 0.5em,
       align: (left + top, left + top), [#n.], body))

#let ans-title = block(above: 0.8em, below: 0.35em, text(weight: "bold")[解答.])

// ---------- 参考文献条目 ----------
#let refitem(n, body) = block(width: 100%, above: 2.6pt, below: 2.6pt, breakable: true,
  grid(columns: (auto, 1fr), column-gutter: 0.45em,
       align: (left + top, left + top),
       text(size: 9pt, weight: "bold")[[#n]],
       { set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
         set text(size: 9pt)
         body }))

// ---------- 索引条目 ----------
#let idxterm(term, pages) = block(width: 240pt, above: 4pt, below: 4pt, breakable: false,
  { set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
    set text(size: 8.8pt)
    [#term #h(0.35em) #text(fill: luma(80))[#pages]] })

// ---------- 术语表条目 ----------
#let glossterm(term, body) = block(width: 100%, above: 3pt, below: 3pt, breakable: true,
  { set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    set text(size: 9.2pt)
    [*#term*　#body] })
