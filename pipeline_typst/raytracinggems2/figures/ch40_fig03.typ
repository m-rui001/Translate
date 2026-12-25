// ============================================================
// 图 40-3：两球 S0/S1 与两块膜区域的相交关系（849×333 像素）
// 灰色为两球交叠区域（重叠处更深），绿色虚线框为膜 M0/M1/M2，
// 黑色箭头表示光线穿过 M2 与 M1 的路径。
// ============================================================
#set page(width: 849pt, height: 333pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *
#let gray = rgb(217, 217, 217)
#let green = rgb(148, 193, 30)

// 旋转方块（膜区域），中心 (cx,cy)、边长 w、角度 ang（弧度）
#let rot-square(cx, cy, w, ang, label) = {
  let pts = ()
  for (dx, dy) in ((-w / 2, -w / 2), (w / 2, -w / 2), (w / 2, w / 2), (-w / 2, w / 2)) {
    pts.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..pts, close: true, fill: green, stroke: (paint: black, thickness: 1.2pt, dash: (4pt, 3pt)))
  draw.content(P(cx, cy), anchor: "center", text(size: 14pt, style: "italic")[#label])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 333), fill: white, stroke: none)
  // 两球 S0、S1 与交叠区
  draw.circle(P(352, 155), radius: 115, fill: gray, stroke: 1.3pt + black)
  draw.circle(P(480, 152), radius: 116, fill: gray, stroke: 1.3pt + black)
  draw.line(..lens-path(352, 155, 115, 480, 152, 116), close: true, fill: rgb(177, 177, 177), stroke: none)
  draw.line(..lens-path(352, 155, 115, 480, 152, 116), close: true, fill: none, stroke: 1.3pt + black)
  // 球标签
  draw.content(P(300, 30), anchor: "center", text(size: 15pt, style: "italic")[$S_0$])
  draw.content(P(538, 76), anchor: "center", text(size: 15pt, style: "italic")[$S_1$])
  // 三块膜
  rot-square(478, 49, 43, -0.41, $M_0$)
  rot-square(310, 156, 43, -0.41, $M_2$)
  rot-square(425, 170, 43, -0.41, $M_1$)
  // 光线箭头
  draw.line(P(230, 170), P(286, 178), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  draw.line(P(336, 178), P(398, 185), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  // 底部绿色分隔线
  draw.line(P(14, 319), P(836, 319), stroke: 5pt + rgb(0, 71, 49))
})
