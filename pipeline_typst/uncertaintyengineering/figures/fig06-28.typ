// =====================================================================
// 图 6.28 —— 固定于墙面的桁架：(a) 基准构型；(b) 采用半主动/作动器
//             （灰色胶囊覆盖交叉斜杆）后的构型
// 原图：figures/fig06-28.png（1022×382）
// 说明：圆节点、黑杆、左墙斜线、灰色力箭头与作动器示意按原图位置绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1022
#let H = 382
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let node(x, y) = draw.circle(P(x, y), radius: 5.5 * u, fill: white, stroke: st(1.2pt, black))
#let gray-arrow(x, y, dir: 1, len: 34, double: false) = {
  draw.line(P(x, y), P(x, y + dir * len), stroke: st(3.6pt, rgb("#a0a0a0")),
    mark: (start: if double { "stealth" } else { none }, end: "stealth", fill: rgb("#a0a0a0"), scale: 0.65))
}
// 单幅桁架
#let frame(ox, actuated: false) = {
  let xL = ox + 56
  let xM = ox + 204
  let xR = ox + 372
  let yt = 54
  let yb = 220
  // 左侧墙面
  draw.line(P(ox + 30, 30), P(ox + 30, 250), stroke: st(1pt, black))
  for k in range(int(220 / 10)) {
    draw.line(P(ox + 30, 34 + k * 10), P(ox + 16, 40 + k * 10), stroke: st(0.7pt, black))
  }
  // 杆件
  let m(a, b, t) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
  let LT = (xL, yt)
  let LB = (xL, yb)
  let MT = (xM, yt)
  let MB = (xM, yb)
  let RT = (xR, yt)
  let RB = (xR, yb)
  // 弦杆与竖杆
  m(LT, MT, 2.6pt)
  m(MT, RT, 2.6pt)
  m(LB, MB, 2.6pt)
  m(MB, RB, 2.6pt)
  m(LT, LB, 2.0pt)
  m(MT, MB, 2.0pt)
  m(RT, RB, 2.0pt)
  // 斜杆
  m(LT, MB, 2.6pt)
  m(MT, LB, 2.6pt)
  m(MT, RB, 2.6pt)
  m(RT, MB, 2.6pt)
  // 作动器（灰色胶囊覆盖左侧交叉斜杆中部）
  if actuated {
    draw.line(P(xL + 34, yt + 22), P(xM - 10, yb - 16), stroke: st(10pt, rgb("#b0b0b0")))
    draw.line(P(xL + 48, yb - 8), P(xM - 6, yt + 30), stroke: st(10pt, rgb("#b0b0b0")))
  }
  // 节点
  for p in (LT, LB, MT, MB, RT, RB) { node(p.at(0), p.at(1)) }
  // 灰色力/反力箭头
  gray-arrow(xM, yt + 4, dir: -1, len: 26)
  gray-arrow(xM, yb - 4, dir: 1, len: 26)
  gray-arrow(xR, yt + 4, dir: -1, len: 26)
  gray-arrow(xR - 6, yb - 4, dir: 1, len: 40)
  gray-arrow(xR + 6, yb - 4, dir: 1, len: 40)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  frame(10, actuated: false)
  txt(232, 350, [(a)], size: 15pt)
  frame(512, actuated: true)
  txt(734, 350, [(b)], size: 15pt)
})
