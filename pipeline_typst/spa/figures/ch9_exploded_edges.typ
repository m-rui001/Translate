// =====================================================================
// 图 9.x —— 赋值传递函数在展开 CFG 中产生的边（原图 ch9_exploded_edges.png，645×204 px）
// 上排为 ⟨v', •⟩、⟨v', x⟩、⟨v', y⟩、⟨v', z⟩，下排为 ⟨v, •⟩、⟨v, x⟩、⟨v, y⟩、⟨v, z⟩。
// 边：•→•、y→x、y→y、z→x、z→z（x 节点本身没有出边）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13.0
#let PW = 645
#let PH = 204
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 节点标签：⟨v', •⟩ / ⟨v, •⟩ 等
#let label-top(x, sym) = draw.content(P(x, 30), text(size: 15.5pt)[$⟨v', #sym⟩$], anchor: "center")
#let label-bot(x, sym) = draw.content(P(x, 173), text(size: 15.5pt)[$⟨v, #sym⟩$], anchor: "center")

// 箭头线
#let arr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.2pt,
  mark: (end: "stealth", fill: black, scale: 1.5))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 上排标签 ----
  label-top(181, $bullet$)
  label-top(263, $bold(upright(x))$)
  label-top(348, $bold(upright(y))$)
  label-top(433, $bold(upright(z))$)

  // ---- 下排标签 ----
  label-bot(180, $bullet$)
  label-bot(263, $bold(upright(x))$)
  label-bot(348, $bold(upright(y))$)
  label-bot(432, $bold(upright(z))$)

  // ---- 竖直边：•→•、y→y、z→z ----
  arr((179, 52), (179, 150))
  arr((349, 52), (349, 150))
  arr((435, 52), (435, 150))

  // ---- 斜边：y→x、z→x ----
  arr((343, 53), (270, 150))
  arr((429, 53), (280, 150))
})
