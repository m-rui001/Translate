// 《四元数代数》中文版样式与数学宏
// 原著：John Voight, Quaternion Algebras (GTM 288, Springer 2021, CC BY 4.0)
// 中文翻译：坟头草
#import "figw.typ": figw

// ---------- 颜色 ----------
#let c-thm = rgb("#1f4e79")
#let c-lem = rgb("#0f6b5c")
#let c-prop = rgb("#5a3e7a")
#let c-cor = rgb("#5a3e7a")
#let c-def = rgb("#7a3e3e")
#let c-ex = rgb("#3e5f8a")
#let c-rem = rgb("#6b5b3e")

// ---------- 常用数学算子 ----------
#let End = math.op("End")
#let Aut = math.op("Aut")
#let Hom = math.op("Hom")
#let Mat = math.op("Mat")
#let tr = math.op("tr")
#let trd = math.op("trd")
#let nrd = math.op("nrd")
#let det = math.op("det")
#let dim = math.op("dim")
#let deg = math.op("deg")
#let ker = math.op("ker")
#let im = math.op("im")
#let coker = math.op("coker")
#let rank = math.op("rank")
#let disc = math.op("disc")
#let rad = math.op("rad")
#let sgn = math.op("sgn")
#let spec = math.op("Spec")
#let Proj = math.op("Proj")
#let Sym = math.op("Sym")
#let Alt = math.op("Alt")
#let Pic = math.op("Pic")
#let Br = math.op("Br")
#let Gal = math.op("Gal")
#let Norm = math.op("Norm")
#let Tr = math.op("Tr")
#let Res = math.op("Res")
#let Ind = math.op("Ind")
#let Cor = math.op("Cor")
#let Frob = math.op("Frob")
#let Cl = math.op("Cl")
#let Cliff = math.op("Cliff")
#let GL = math.op("GL")
#let SL = math.op("SL")
#let PGL = math.op("PGL")
#let PSL = math.op("PSL")
#let SO = math.op("SO")
#let SU = math.op("SU")
#let Sp = math.op("Sp")
#let Spin = math.op("Spin")
#let O = math.op("O")
#let ord = math.op("ord")
#let id = math.op("id")
#let vol = math.op("vol")
#let lcm = math.op("lcm")
#let gcd = math.op("gcd")
#let inv = math.op("inv")
#let pr = math.op("pr")
#let isom = math.op("isom")
#let codim = math.op("codim")
#let ann = math.op("ann")
#let char = math.op("char")
#let spl = math.op("spl")
#let red = math.op("red")
#let N = math.op("N")

// ---------- 常用符号别名（兼容译文中的写法）----------
#let tensor = sym.times.o
#let normal = sym.triangle.stroked.l
#let cdot = sym.dot.op
#let discrd = math.op("discrd")
#let vee = sym.or
#let Stab = math.op("Stab")
#let img = math.op("img")
#let product = math.op("product")
#let Frac = math.op("Frac")
#let PSU = math.op("PSU")
#let pm = sym.plus.minus
#let mp = sym.minus.plus
#let wp = "℘"
#let wedge = sym.and
#let codiff = math.op("codiff")
#let Cls = math.op("Cls")
#let Gen = math.op("Gen")
#let Ram = math.op("Ram")
#let Ver = math.op("Ver")
#let Typ = math.op("Typ")
#let PIdl = math.op("PIdl")
#let Idl = math.op("Idl")
#let backslash = sym.backslash
#let integral = sym.integral
#let al = "al"
#let cdots = sym.dots.h.c
#let to = sym.arrow.r
#let nmid = sym.divides.not
#let diamond = sym.diamond.stroked
#let sect = sym.inter
#let intersection = sym.inter.big
#let Nm = math.op("Nm")
#let Clf = math.op("Cl")
#let Tens = math.op("Tens")
#let notdiv = sym.divides.not
#let varphi = sym.phi.alt
#let varepsilon = sym.epsilon.alt
#let vartheta = sym.theta.alt
#let cong = sym.tilde.eq
#let simeq = sym.tilde.eq
#let neq = sym.eq.not
#let leq = sym.lt.eq
#let geq = sym.gt.eq
#let otimes = sym.times.o
#let oplus = sym.plus.o
#let tensor = sym.times.o
#let setminus = sym.without
#let le = sym.lt.eq
#let ge = sym.gt.eq
#let ne = sym.eq.not
#let notin = sym.in.not
#let subsetneq = sym.subset.neq
#let supsetneq = sym.supset.neq
#let subsetneqq = sym.subset.neq
#let supsetneqq = sym.supset.neq
#let longrightarrow = sym.arrow.r.long
#let longleftarrow = sym.arrow.l.long
#let Longrightarrow = sym.arrow.r.double.long
#let Longleftarrow = sym.arrow.l.double.long
#let iff = sym.equiv
#let implies = sym.arrow.r.double.long
#let land = sym.and
#let lor = sym.or
#let lnot = sym.not

// ---------- 标题与段落 ----------
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.2pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.84em, spacing: 0.78em,
          first-line-indent: (amount: 2em, all: true))
  set page(paper: "a4", margin: (x: 2.1cm, top: 2.3cm, bottom: 2.15cm),
           numbering: "1")
  set heading(outlined: true, bookmarked: true)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.35em)

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.9em, below: 1.2em, sticky: true,
      align(center, text(size: 17pt, weight: "bold", it.body)))
  }
  show heading.where(level: 2): it => block(above: 0.95em, below: 0.55em, sticky: true,
    text(size: 12.5pt, weight: "bold", fill: rgb("#1f3a5f"), it.body))
  show heading.where(level: 3): it => block(above: 0.8em, below: 0.4em, sticky: true,
    text(size: 10.9pt, weight: "bold", it.body))

  show link: set text(fill: rgb("#1f4e79"))
  show math.equation.where(block: true): it => context {
    let w = measure(it).width
    let avail = 476pt
    if w > avail {
      box(width: avail, align(center, scale(x: (avail / w) * 100%, it)))
    } else { it }
  }
  body
}

// ---------- 正文块级公式 ----------
#let eqn(num, body) = math.equation(block: true,
  numbering: _ => "(" + num + ")", body)
#let dmath(body) = math.equation(block: true, numbering: none, body)

// ---------- 定理环境 ----------
#let _env(kind, num, title, color, body) = {
  let t = if title == none { none } else if type(title) == str { eval(title, mode: "markup") } else { title }
  block(
    width: 100%, above: 7pt, below: 7pt,
    inset: (left: 8pt, right: 4pt, y: 4pt),
    stroke: (left: 1.4pt + color),
    breakable: true,
    {
      set par(first-line-indent: 0pt, justify: true, leading: 0.84em)
      [#text(weight: "bold", fill: color)[#kind #num#if t != none [　#t]]
      #if t == none [#h(0.25em)]#h(0.35em)#body]
    },
  )
}

#let thm(num, title: none, body) = _env("定理", num, title, c-thm, body)
#let lem(num, title: none, body) = _env("引理", num, title, c-lem, body)
#let prop(num, title: none, body) = _env("命题", num, title, c-prop, body)
#let cor(num, title: none, body) = _env("推论", num, title, c-cor, body)
#let defn(num, title: none, body) = _env("定义", num, title, c-def, body)
#let ex(num, title: none, body) = _env("例", num, title, c-ex, body)
#let rem(num, title: none, body) = _env("注", num, title, c-rem, body)
#let crit(num, title: none, body) = _env("判别准则", num, title, c-thm, body)

#let proof(body) = block(
  above: 4pt, below: 8pt, inset: (left: 8pt, right: 0pt), breakable: true,
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.84em)
    [#text(weight: "bold")[证明。]#h(0.35em)#body#h(0.45em)#box[∎]]
  },
)

// ---------- 图与表 ----------
#let fig(num, caption, body: none) = block(
  width: 100%, above: 10pt, below: 10pt, breakable: false, {
    let fn = "/figures/fig_" + num.replace(".", "_") + ".png"
    let w = if num in figw { figw.at(num) } else { 80 }
    align(center, if body == none { image(fn, width: w * 1%) } else { body })
    v(0.42em)
    block(width: 88%, breakable: false, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      text(size: 9.1pt)[#text(weight: "bold")[图 #num]　#caption]
    })
  },
)

#let tabcap(num, caption) = block(
  width: 88%, above: 9pt, below: 5pt, breakable: false, {
    set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    text(size: 9.1pt)[#text(weight: "bold")[表 #num]　#caption]
  },
)

#let tab(num, caption, body) = block(
  width: 100%, above: 10pt, below: 10pt, breakable: false, {
    block(width: 88%, breakable: false, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      text(size: 9.1pt)[#text(weight: "bold")[表 #num]　#caption]
    })
    v(0.4em)
    align(center, body)
  },
)

// ---------- 列表与习题 ----------
#let _to-arr(items) = if type(items) == array { items } else { items.children }

#let numlist(items) = {
  let arr = _to-arr(items)
  grid(
    columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.36em,
    align: (left + top, left + top),
    ..arr.enumerate().map(((i, it)) => (
      text[#(i + 1).], block(par(first-line-indent: 0pt, it))
    )).flatten()
  )
}

#let bullist(items) = {
  let arr = _to-arr(items)
  grid(
    columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.36em,
    align: (left + top, left + top),
    ..arr.map(it => (text[•], block(par(first-line-indent: 0pt, it)))).flatten()
  )
}

#let exer(num, body) = block(
  above: 4pt, below: 4pt, breakable: true,
  grid(columns: (auto, 1fr), column-gutter: 0.55em,
    align: (left + top, left + top),
    text(size: 9.5pt, weight: "bold")[#num],
    block({
      set par(first-line-indent: 0pt, justify: true, leading: 0.82em)
      body
    })),
)

// ---------- 参考文献 / 索引 ----------
#let bibentry(body) = block(
  above: 2pt, below: 2pt, breakable: true,
  inset: (left: 1.6em, right: 0pt),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
    set text(size: 9.3pt)
    body
  },
)

#let idxentry(..args) = block(
  above: 2.6pt, below: 2.6pt, breakable: true,
  {
    set par(first-line-indent: 0pt, justify: false, leading: 0.95em)
    set text(size: 9.4pt)
    let a = args.pos()
    if a.len() >= 1 { a.at(0) }
    if a.len() >= 2 { h(0.4em); text(fill: luma(100))[#a.at(1)] }
    if a.len() >= 3 { h(0.3em); a.at(2) }
  },
)

// ---------- 结构页 ----------
#let partpage(title) = {
  pagebreak(weak: false)
  show heading.where(level: 1): it => block(
    width: 100%, above: 0pt, below: 0pt,
    align(center, text(size: 17pt, weight: "bold", it.body)),
  )
  v(7.2cm)
  align(center, text(size: 9.5pt, fill: luma(110), tracking: 0.2em)[PART])
  v(0.55cm)
  align(center, heading(level: 1, numbering: none, outlined: true, bookmarked: true, title))
  v(1fr)
}

#let chapter(title) = heading(level: 1, numbering: none, outlined: true, bookmarked: true, title)
#let section(title) = heading(level: 2, numbering: none, outlined: true, bookmarked: true, title)
#let subsection(title) = heading(level: 3, numbering: none, outlined: true, bookmarked: true, title)

// ---------- 补充数学宏 ----------
#let quotient(a, b) = $a slash b$
#let ideal(body) = $⟨#body⟩$
#let abs(x) = $|#x|$
#let norm(x) = $‖#x‖$
