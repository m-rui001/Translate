// 《高级宏观经济学：简明指南》样式与宏
// 原作者：Filipe Campante, Federico Sturzenegger, Andrés Velasco
// 中文翻译：坟头草

// ---------- 颜色 ----------
#let c-accent = rgb("#1f4e79")
#let c-muted = luma(110)
#let c-rule = luma(170)

// ---------- 常用数学算符 ----------
#let Det = math.upright("Det")
#let Tr = math.upright("Tr")
#let Log = math.upright("log")
#let Exp = math.upright("exp")
#let Var = math.upright("Var")
#let Cov = math.upright("Cov")
#let Corr = math.upright("Corr")
#let Rank = math.upright("rank")
#let diag = math.upright("diag")
#let Pr = math.upright("Pr")
#let Prob = math.upright("Prob")
#let Max = math.upright("max")
#let Min = math.upright("min")
#let sgn = math.upright("sgn")
#let det = math.upright("det")
#let tr = math.upright("tr")
#let log = math.upright("log")
#let exp = math.upright("exp")
#let cov = math.upright("cov")
#let var = math.upright("var")
#let const = math.upright("const")
#let plim = math.op("plim", limits: true)
#let argmin = math.op("argmin", limits: true)
#let argmax = math.op("argmax", limits: true)
#let E = math.upright("E")
#let Var = math.upright("Var")
#let Cov = math.upright("Cov")
#let plim = math.op("plim", limits: true)

#let GDP = math.upright("GDP")
#let GNP = math.upright("GNP")
#let CA = math.upright("CA")
#let NPV = math.upright("NPV")
#let RER = math.upright("RER")
#let WACC = math.upright("WACC")
#let CAPM = math.upright("CAPM")
#let OLS = math.upright("OLS")
#let TFP = math.upright("TFP")
#let FTPL = math.upright("FTPL")
#let ZLB = math.upright("ZLB")
#let RBC = math.upright("RBC")
#let DSGE = math.upright("DSGE")
#let NGM = math.upright("NGM")
#let OLG = math.upright("OLG")
#let BGP = math.upright("BGP")
#let TVC = math.upright("TVC")
#let FOC = math.upright("FOC")
#let FOCs = math.upright("FOCs")
#let IS = math.upright("IS")
#let LM = math.upright("LM")
#let AD = math.upright("AD")
#let AS = math.upright("AS")
#let SS = math.upright("SS")
#let agg = math.upright("agg")
#let debt = math.upright("debt")
#let eps = math.upright("eps")
#let child = math.upright("child")
#let disc = math.upright("disc")
#let flex = math.upright("flex")
#let cong = math.upright("cong")
#let pd = math.upright("pd")
#let ps = math.upright("ps")
#let pb = math.upright("pb")
#let TB = math.upright("TB")
#let nt = $n t$
#let rt = $r t$
#let gt = $g t$
#let mt = $m t$
#let pt = $p t$
#let wt = $w t$
#let yt = $y t$
#let ct = $c t$
#let kt = $k t$

// ---------- 不带编号的章内小标题（注释、参考文献） ----------
#let unnum(body) = heading(level: 2, numbering: none, outlined: false, bookmarked: true, body)

// ---------- 章标题（标题体保持单行，便于目录生成） ----------
#let chapter-heading(num, title) = {
  pagebreak(weak: true)
  heading(
    level: 1,
    numbering: none,
    outlined: true,
    bookmarked: true,
    [第 #num 章　#title],
  )
}

// ---------- 附录标题 ----------
#let appendix-heading(letter, title) = {
  pagebreak(weak: true)
  heading(
    level: 1,
    numbering: none,
    outlined: true,
    bookmarked: true,
    [附录 #letter　#title],
  )
}

// ---------- 部分扉页 ----------
#let part-page(num, title, en) = {
  pagebreak(weak: true)
  page(numbering: none, {
    v(5.2cm)
    align(center, {
      heading(
        level: 1,
        numbering: none,
        outlined: true,
        bookmarked: true,
        [#num　#title],
      )
      v(0.45cm)
      text(size: 10.5pt, fill: c-muted, tracking: 0.12em)[#en]
    })
  })
  pagebreak(weak: true)
}

// ---------- 标题样式（一级标题居中，二级/三级靠左） ----------
#show heading.where(level: 1): it => block(above: 1.4em, below: 1.5em, align(center, text(size: 20pt, weight: "bold", it.body)))
#show heading.where(level: 2): it => block(above: 1.25em, below: 0.62em, text(size: 13.5pt, weight: "bold", it.body))
#show heading.where(level: 3): it => block(above: 1.0em, below: 0.48em, text(size: 11.5pt, weight: "bold", it.body))

// ---------- 带编号的行间公式 ----------
#let eqn(num, body) = block(width: 100%, above: 0.85em, below: 0.85em, breakable: false, grid(
  columns: (1fr, auto),
  align(center, body),
  align(right + horizon, text(size: 9.5pt, fill: luma(60))[(#num)]),
))

// ---------- 图（figures.typ 提供 fig-body） ----------
#let fig(num, caption) = {
  import "figures.typ": fig-body
  block(width: 100%, above: 10pt, below: 11pt, breakable: false, {
    align(center, fig-body(num))
    v(0.4em)
    align(center, text(size: 9pt)[图 #num　#caption])
  })
}

// ---------- 表（tables.typ 提供 tab-body） ----------
#let tab(num, caption) = {
  import "tables.typ": tab-body
  block(width: 100%, above: 10pt, below: 12pt, breakable: false, {
    align(center, text(size: 9pt, weight: "bold")[表 #num　#caption])
    v(0.45em)
    align(center, tab-body(num))
  })
}

// ---------- 章末注释条目 ----------
#let note(num, body) = block(
  width: 100%,
  above: 4pt,
  below: 4pt,
  inset: (left: 1.8em, right: 0pt),
  breakable: true,
  {
    place(top + left, dx: -1.8em, text(weight: "bold", size: 8.8pt)[#num])
    text(size: 9.2pt, body)
  },
)

// ---------- 参考文献条目（悬挂缩进） ----------
#let refitem(s) = block(
  width: 100%,
  above: 2.4pt,
  below: 2.4pt,
  inset: (left: 1.8em, right: 0pt),
  breakable: true,
  {
    text(size: 8.6pt, s)
  },
)

// ---------- 页面内小提示框（可选） ----------
#let boxed(body) = block(width: 100%, above: 8pt, below: 8pt, inset: 9pt, stroke: 0.6pt + c-rule, radius: 2pt, breakable: true, body)
