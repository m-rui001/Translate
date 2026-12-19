// ============================================================
//  《量子算法讲义》中文译本 —— 版式与自定义组件
//  Andrew M. Childs, Lecture Notes on Quantum Algorithms (2025)
//  Typst 0.15.1 + CeTZ 0.5.3
// ============================================================

#let accent = rgb("#1a3c6e")
#let accent-soft = rgb("#eef3f8")
#let ink-soft = luma(95)
#let rule-gray = luma(175)

#let book(body) = {
  set document(title: "量子算法讲义", author: "Andrew M. Childs")
  set page(
    paper: "a4",
    margin: (inside: 2.15cm, outside: 1.85cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
  )
  set text(
    font: ("Times New Roman", "Noto Serif SC", "New Computer Modern"),
    size: 10.2pt,
    lang: "zh",
    region: "cn",
    hyphenate: false,
  )
  set par(
    justify: true,
    leading: 0.8em,
    spacing: 1.0em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Microsoft YaHei"), weight: "bold")
  // 第一部分：分部扉页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, height: 78%, breakable: false)[
      #set par(first-line-indent: 0pt)
      #align(center + horizon)[
        #text(size: 12pt, tracking: 0.25em, fill: rgb("#2f6497"))[#it]
        #v(0.5em)
        #line(length: 42%, stroke: 1pt + accent)
      ]
    ]
  }
  // 章标题
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    block(above: 0.2em, below: 1.25em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 20pt, fill: accent, it)
      #v(0.3em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  // 节标题
  show heading.where(level: 3): it => block(above: 1.25em, below: 0.68em)[
    #set par(first-line-indent: 0pt)
    #text(size: 14pt, fill: accent, it)
  ]
  // 小节标题
  show heading.where(level: 4): it => block(above: 1.0em, below: 0.5em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.5pt, fill: rgb("#24496f"), it)
  ]
  // 页眉：书名 + 当前章名；页脚：页码
  set page(header: context {
    let p = counter(page).get().first()
    if p > 1 {
      let cur = here().page()
      let parts = query(heading.where(level: 1).before(here()))
      let on-part = parts.len() > 0 and parts.last().location().page() == cur
      if not on-part {
        let hs = query(heading.where(level: 2).before(here()))
        let name = if hs.len() > 0 { hs.last().body } else { [量子算法讲义] }
        set text(font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 8.2pt, fill: ink-soft)
        grid(
          columns: (1fr, auto),
          align(left)[量子算法讲义],
          align(right)[#name],
        )
        v(-3pt)
        line(length: 100%, stroke: 0.4pt + rule-gray)
      }
    }
  })
  body
}


// 数学中的多字母算子名（避免被解析为变量乘积）
#let exp = math.upright("exp")
#let log = math.upright("log")
#let ln = math.upright("ln")
#let sin = math.upright("sin")
#let cos = math.upright("cos")
#let tan = math.upright("tan")
#let max = math.upright("max")
#let min = math.upright("min")
#let sup = math.upright("sup")
#let inf = math.upright("inf")
#let lim = math.upright("lim")
#let Tr = math.upright("Tr")
#let tr = math.upright("tr")
#let Re = math.upright("Re")
#let Im = math.upright("Im")
#let Pr = math.upright("Pr")
#let poly = math.upright("poly")
#let rank = math.upright("rank")
#let span = math.upright("span")
#let dim = math.upright("dim")
#let ker = math.upright("ker")
#let det = math.upright("det")
#let gcd = math.upright("gcd")
#let mod = math.upright("mod")
#let sgn = math.upright("sgn")
#let vol = math.upright("vol")
#let diag = math.upright("diag")
#let supp = math.upright("supp")
#let Tof = math.upright("T")
#let SWAP = math.upright("SWAP")
#let CNOT = math.upright("CNOT")
#let SU = math.upright("SU")
#let SO = math.upright("SO")
#let SL = math.upright("SL")
#let GL = math.upright("GL")
#let BQP = math.upright("BQP")
#let BPP = math.upright("BPP")
#let NP = math.upright("NP")
#let QMA = math.upright("QMA")
#let AM = math.upright("AM")
#let PCP = math.upright("PCP")
#let TC = math.upright("TC")
#let NC = math.upright("NC")
#let QFT = math.upright("QFT")
#let HSP = math.upright("HSP")

// ---------- 编号公式 ----------
#let eqn(num, body) = block(
  width: 100%,
  above: 0.55em,
  below: 0.55em,
  breakable: false,
)[
  #grid(
    columns: (1fr, 3.2em),
    align(center)[#body],
    align(right, text(size: 9pt, fill: ink-soft)[(#num)]),
  )
]

// ---------- 定理类环境 ----------
#let thm(kind, num, body, fill: rgb("#f2f7fc"), bar: rgb("#2f6497")) = {
  block(
    width: 100%,
    fill: fill,
    stroke: (left: 2.2pt + bar),
    inset: (left: 0.85em, right: 0.75em, top: 0.55em, bottom: 0.55em),
    above: 0.85em,
    below: 0.85em,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, leading: 0.8em)
    #text(weight: "bold", fill: accent)[#kind #num]
    #h(0.4em)
    #body
  ]
}

// ---------- 证明 ----------
#let proof(body) = block(
  width: 100%,
  inset: (left: 0.4em, right: 0.4em, top: 0.2em, bottom: 0.2em),
  above: 0.65em,
  below: 0.75em,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(weight: "bold")[证明.] #h(0.3em) #body #h(0.3em) #sym.square
]

// ---------- 插图 ----------
#let fig(num, caption, body, width: 88%) = block(
  width: 100%,
  above: 0.9em,
  below: 0.9em,
  breakable: false,
)[
  #align(center, block(width: width, align(center, body)))
  #v(0.25em)
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, leading: 0.75em)
    #align(center, text(size: 8.8pt, fill: luma(70))[图 #num　#caption])
  ]
]

// ---------- 无编号插图 ----------
#let figplain(body, width: 88%) = block(
  width: 100%,
  above: 0.9em,
  below: 0.9em,
  breakable: false,
)[
  #align(center, block(width: width, align(center, body)))
]

// ---------- 表格容器 ----------
#let table-container(body) = block(
  width: 100%,
  above: 0.8em,
  below: 0.8em,
  align(center, body),
)

// ---------- 引文块 ----------
#let quote-box(body) = block(
  width: 92%,
  inset: (left: 1.0em, right: 0.5em, top: 0.2em, bottom: 0.2em),
  above: 0.65em,
  below: 0.65em,
  stroke: (left: 1.2pt + rule-gray),
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #set text(size: 9.8pt, fill: luma(50))
  #body
]

// ---------- 待替换的图占位 ----------
#let FIGHERE(desc) = figplain[
  #text(fill: rgb("#b04040"), size: 9pt)[［图：] #desc #text(fill: rgb("#b04040"), size: 9pt)[］]
]

#let gH = math.upright("gH")

#let UDV = math.upright("UDV")

#let cols = math.upright("cols")

#let subseteq = math.upright("subseteq")

#let Aut = math.upright("Aut")

#let gh = math.upright("gh")

#let xy = math.upright("xy")

#let Id = math.upright("Id")

#let yx = math.upright("yx")

#let Res = math.upright("Res")

#let rtimes = math.upright("rtimes")

#let bc = math.upright("bc")

#let xa = math.upright("xa")

#let xb = math.upright("xb")


#let SH = math.upright("SH")

#let HT = math.upright("HT")

#let SHT = math.upright("SHT")

#let array = math.upright("array")


#let jN = math.upright("jN")

#let jr = math.upright("jr")


#let dt = math.upright("dt")

#let col = math.upright("col")

#let entrance = math.upright("entrance")

#let dp = math.upright("dp")

#let exit = math.upright("exit")

#let SPiS = math.upright("SPiS")

#let ST = math.upright("ST")

#let STD = math.upright("STD")

#let setminus = math.upright("setminus")

#let ll = math.upright("ll")

#let parity = math.upright("parity")

#let ΓV = math.upright("ΓV")

#let Adv = math.upright("Adv")

#let wt = math.upright("wt")

#let select = math.upright("select")

#let xz = math.upright("xz")

#let ds = math.upright("ds")

#let iT = math.upright("iT")

#let HR = math.upright("HR")

#let ER = math.upright("ER")

#let PH = math.upright("PH")

#let EP = math.upright("EP")

#let Rddot = math.upright("Rddot")

#let Rdot = math.upright("Rdot")

#let Pdot = math.upright("Pdot")

#let Pddot = math.upright("Pddot")

#let ddot = math.upright("ddot")

#let collision = math.upright("collision")

#let rx = math.upright("rx")

#let inom = math.upright("inom")

#let 算法输出 = math.upright("算法输出")

#let Ac = math.upright("Ac")

#let hbar = math.upright("hbar")

#let iHt = math.upright("iHt")

#let cH = math.upright("cH")

#let dx = math.upright("dx")

#let idx = math.upright("idx")
