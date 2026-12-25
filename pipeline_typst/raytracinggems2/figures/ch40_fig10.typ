// ============================================================
// 图 40-10：膜区域与球体、阴影投影矩形的相交（849×343 像素）
// S0/S1 两球，红色 M1 在左侧、绿色 M0 在交叠区上沿，
// 紫色 M3 内嵌深绿 M2；虚线框为各膜投影，竖直虚线上有四个交点标记，
// 右下方为从同一点发出的扇形箭头。
// ============================================================
#set page(width: 849pt, height: 343pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *
#let g217 = rgb(217, 217, 217)
#let g177 = rgb(177, 177, 177)
#let purple = rgb(200, 185, 219)
#let dgreen = rgb(33, 95, 76)
#let red = rgb(226, 148, 136)
#let lgreen = rgb(148, 193, 30)

#let rot-rect(cx, cy, w, h, ang, fill, label, fs: 15pt) = {
  let pts = ()
  for (dx, dy) in ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2)) {
    pts.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: 1.2pt + black)
  draw.content(P(cx, cy), anchor: "center", text(size: fs, style: "italic")[#label])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 343), fill: white, stroke: none)
  draw.rect(P(222, 15), P(628, 292), fill: none, stroke: 1.2pt + black)

  // ---------- 两球 ----------
  draw.circle(P(372, 167), radius: 105, fill: g217, stroke: 1.4pt + black)
  draw.circle(P(497, 165), radius: 105, fill: g217, stroke: 1.4pt + black)
  draw.line(..lens-path(372, 167, 105, 497, 165, 105), close: true, fill: g177, stroke: none)
  draw.line(..lens-path(372, 167, 105, 497, 165, 105), close: true, fill: none, stroke: 1.4pt + black)
  draw.content(P(328, 55), anchor: "center", text(size: 15pt, style: "italic")[$S_0$])
  draw.content(P(562, 66), anchor: "center", text(size: 15pt, style: "italic")[$S_1$])

  // ---------- 紫色 M3 区域与深绿 M2 ----------
  draw.rect(P(477, 109), P(547, 225), fill: purple, stroke: 1.2pt + black)
  draw.rect(P(490, 141), P(524, 190), fill: dgreen, stroke: 1.2pt + black)
  draw.content(P(507, 165), anchor: "center", text(size: 15pt, style: "italic")[$M_2$])
  draw.content(P(510, 211), anchor: "center", text(size: 15pt, style: "italic")[$M_3$])

  // ---------- 虚线投影框 ----------
  let dash = (paint: black, thickness: 1.4pt, dash: (5pt, 4pt))
  // 左侧大框
  draw.rect(P(318, 107), P(455, 225), fill: none, stroke: dash)
  // 右侧框
  draw.rect(P(437, 138), P(553, 227), fill: none, stroke: dash)
  // M1 的倾斜投影平行四边形
  draw.line(..(P(275, 162), P(357, 187), P(352, 212), P(275, 192)), close: true, fill: none, stroke: dash)
  // 竖直虚线（从面板顶部到 M0 下方）
  draw.line(P(408, 15), P(408, 150), stroke: dash)
  // 竖线上的四个方形交点标记
  for y in (95, 107, 137, 146) {
    draw.rect(P(401, y - 5), P(415, y + 6), fill: black, stroke: none)
  }

  // ---------- 三块膜区域 ----------
  rot-rect(261, 172, 28, 28, -0.41, red, $M_1$)        // 左侧红色 M1
  rot-rect(392, 138, 28, 28, -0.41, lgreen, $M_0$)

  // ---------- 扇形箭头 ----------
  let ox = 410
  let oy = 185
  for (tx, ty) in ((465, 148), (482, 158), (532, 174), (478, 195), (472, 210)) {
    draw.line(P(ox, oy), P(tx, ty), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  }
  draw.rect(P(ox - 3, oy - 3), P(ox + 3, oy + 3), fill: black, stroke: none)

  // 底部绿色分隔线
  draw.line(P(16, 328), P(832, 328), stroke: 5pt + rgb(0, 71, 49))
})
