// =====================================================================
// 图 6.29 —— 墙面固定桁架：(a) 基准（全主动杆）；(b) 两根灰色作动器替代斜杆
// 原图：figures/fig06-29.png（1022×379）
// 说明：黑杆、圆节点、左墙斜线、灰色力箭头与作动器示意按原图位置绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1022
#let H = 379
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
#let gray-arrow(x, y, dir: 1, len: 34) = {
  draw.line(P(x, y), P(x, y + dir * len), stroke: st(4pt, rgb("#a0a0a0")),
    mark: (end: "stealth", fill: rgb("#a0a0a0"), scale: 0.65))
}
#let frame(ox, actuated: false) = {
  let xL = ox + 56
  let xM = ox + 204
  let xR = ox + 372
  let yt = 54
  let yb = 220
  draw.line(P(ox + 30, 30), P(ox + 30, 250), stroke: st(1pt, black))
  for k in range(22) {
    draw.line(P(ox + 30, 34 + k * 10), P(ox + 16, 40 + k * 10), stroke: st(0.7pt, black))
  }
  let m(a, b, t) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
  let LT = (xL, yt)
  let LB = (xL, yb)
  let MT = (xM, yt)
  let MB = (xM, yb)
  let RT = (xR, yt)
  let RB = (xR, yb)
  // 弦杆与竖杆
  m(LT, MT, 2.4pt)
  m(MT, RT, 2.4pt)
  m(LB, MB, 2.4pt)
  m(MB, RB, 2.4pt)
  m(LT, LB, 1.8pt)
  m(MT, MB, 1.8pt)
  m(RT, RB, 1.8pt)
  // 斜杆：除作动器段外均为细黑线
  m(LT, MB, 1.6pt)
  m(MT, LB, 1.6pt)
  m(MT, RB, 1.6pt)
  m(RT, MB, 1.6pt)
  m(LT, MB, 1.6pt)
  if actuated {
    // 灰色作动器：左交叉斜杆中部与右侧斜杆中部
    draw.line(P(ox + 108, 90), P(ox + 148, 148), stroke: st(11pt, rgb("#b8b8b8")))
    draw.line(P(ox + 214, 188), P(ox + 314, 92), stroke: st(11pt, rgb("#b8b8b8")))
  } else {
    // 基准构型：这些杆为粗黑
    draw.line(P(LT.at(0), LT.at(1)), P(MB.at(0), MB.at(1)), stroke: st(5pt, black))
    draw.line(P(ox + 120, 110), P(ox + 300, 86), stroke: st(5pt, black))
  }
  // 节点
  for p in (LT, LB, MT, MB, RT, RB) { node(p.at(0), p.at(1)) }
  // 灰色反力/力箭头
  gray-arrow(xM, yt + 4, dir: -1, len: 26)
  gray-arrow(xM, yb - 4, dir: 1, len: 26)
  gray-arrow(xR, yt + 4, dir: -1, len: 26)
  gray-arrow(xR - 7, yb - 4, dir: 1, len: 40)
  gray-arrow(xR + 7, yb - 4, dir: 1, len: 40)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  frame(10, actuated: false)
  txt(232, 350, [(a)], size: 15pt)
  frame(512, actuated: true)
  txt(734, 350, [(b)], size: 15pt)
})
