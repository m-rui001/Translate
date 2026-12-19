// 样式与定理环境定义（《应用密码学研究生教程》）
#let c-thm = rgb("#1f4e79")
#let c-lem = rgb("#0f6b5c")
#let c-rem = rgb("#6b5b3e")
#let c-exe = rgb("#3e5f8a")
#let c-fact = rgb("#5a3e7a")
#let c-def = rgb("#7a3e3e")
#let c-game = rgb("#3a4e7a")
#let c-note = rgb("#5a5a5a")

#let _env(kind, num, title, color, body) = block(
  width: 100%,
  above: 8pt,
  below: 8pt,
  inset: (left: 9pt, right: 6pt, y: 5pt),
  stroke: (left: 1.4pt + color),
  breakable: true,
  {
    text(weight: "bold", fill: color)[#kind#if num != none [ #num]#(if title != none and title != "" [（#title）])]
    [。#h(0.35em)]
    body
  },
)

#let thm(num, title: none, body) = _env("定理", num, title, c-thm, body)
#let lem(num, title: none, body) = _env("引理", num, title, c-lem, body)
#let cor(num, title: none, body) = _env("推论", num, title, c-thm, body)
#let rem(num, title: none, body) = _env("注记", num, title, c-rem, body)
#let defn(num, title: none, body) = _env("定义", num, title, c-def, body)
#let exm(num, title: none, body) = _env("例", num, title, c-def, body)
#let fact(num, title: none, body) = _env("事实", num, title, c-fact, body)
#let claim(body) = _env("断言", none, none, c-fact, body)
#let game(num, title: none, body) = _env("攻击游戏", num, title, c-game, body)
#let prot(num, title: none, body) = _env("协议", num, title, c-game, body)
#let exer(num, title: none, body) = _env("练习", num, title, c-exe, body)

#let proposition(body, numbering: none) = block(
  width: 100%,
  above: 8pt,
  below: 8pt,
  inset: (left: 9pt, right: 6pt, y: 5pt),
  stroke: (left: 1.4pt + c-game),
  breakable: true,
  body,
)

#let proof(title: none, idea: none, body) = block(
  above: 4pt,
  below: 8pt,
  inset: (left: 9pt, right: 0pt),
  breakable: true,
)[
  #text(weight: "bold")[证明#(if title != none and title != "" [（#title）])。]#h(0.35em)#body#h(0.5em)#box[∎]
]

#let note(body) = block(
  width: 100%,
  above: 8pt,
  below: 8pt,
  inset: (x: 8pt, y: 6pt),
  stroke: 0.6pt + luma(170),
  radius: 2pt,
  fill: luma(249),
  breakable: true,
  body,
)

#let boxed(body) = block(
  width: 100%,
  above: 8pt,
  below: 8pt,
  inset: 8pt,
  stroke: 0.8pt + luma(120),
  breakable: true,
  body,
)

// 行间公式与右侧编号
#let eqn(num, body) = block(
  width: 100%,
  above: 6pt,
  below: 6pt,
  breakable: false,
  grid(
    columns: (1fr, auto),
    column-gutter: 8pt,
    align: (center + horizon, right + horizon),
    body,
    text(size: 9pt)[(#num)],
  ),
)

// 图形数据结构：由 figures.typ 提供
#import "figures.typ": fig-map as _fig-map-base
#import "figures_ref.typ": fig-map-ref
#import "figures_extra.typ": fig-map-extra
#let fig-map = _fig-map-base + fig-map-ref + fig-map-extra

#let _fig-number(id) = {
  let s = if id.contains(":") { id.split(":").at(1) } else { id }
  s.replace("-", ".")
}

#let _fig-fallback(id) = block(
  width: 70%,
  height: 42pt,
  stroke: (paint: luma(160), dash: "dashed", thickness: 0.6pt),
  radius: 2pt,
  align(center + horizon, text(size: 8.5pt, fill: luma(120))[图 #_fig-number(id) 示意]),
)

#let fig(id, caption) = {
  let body = if id in fig-map { fig-map.at(id) } else { _fig-fallback(id) }
  figure(
    body,
    caption: [图 #_fig-number(id)　#caption],
    numbering: none,
    gap: 5pt,
  )
}

// 常用数学简写
#let hn(x) = $angle.l #x angle.r$


#let definition(body) = strong(body)
#let theorem(body) = strong(body)
#let lemma(body) = strong(body)
#let attackgame(body) = block(width: 100%, above: 8pt, below: 8pt, inset: (left: 9pt, right: 6pt, y: 5pt), stroke: (left: 1.4pt + c-game), breakable: true, body)
#let quotation(body) = block(width: 100%, above: 8pt, below: 8pt, inset: (left: 9pt, right: 6pt, y: 5pt), stroke: (left: 1.4pt + luma(160)), breakable: true, body)

// 常用正体记号（供各章数学公式直接使用）
#let pk = $upright("pk")$
#let sk = $upright("sk")$
#let Sets = $upright("Sets")$
#let Phors = $upright("Phors")$
#let LeafCalc = $upright("LeafCalc")$
#let Merkle = $upright("Merkle")$
#let IH = $upright("IH")$
#let riOWadv = $upright("riOWadv")$
#let iOWadv = $upright("iOWadv")$
#let accept = $upright("accept")$
#let reject = $upright("reject")$
