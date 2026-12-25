// ============================================================
//  图：感光细胞的感受器电位（FoN_OER_22-6_Photoreceptor-Receptor-Potentials，1281x501）
//  面板 A：暗时去极化（高电位），光照射后超极化（电位下降）；
//  面板 B：与 A 相反的记录（基线低，暗时上升到高电位）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 501 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 坐标轴 + 曲线（kind: "down"/"up"）
#let trace(x0, y0, w: 250, h: 220, kind: "down") = {
  draw.line(P(x0, y0 + h), P(x0, y0), P(x0 + w, y0), stroke: 1.6pt + black)
  if kind == "down" {
    draw.line(P(x0 + 10, y0 + h * 0.22), P(x0 + w * 0.34, y0 + h * 0.22), P(x0 + w * 0.48, y0 + h * 0.68), P(x0 + w * 0.94, y0 + h * 0.68), stroke: 1.6pt + black)
  } else {
    draw.line(P(x0 + 10, y0 + h * 0.68), P(x0 + w * 0.34, y0 + h * 0.68), P(x0 + w * 0.48, y0 + h * 0.22), P(x0 + w * 0.94, y0 + h * 0.22), stroke: 1.6pt + black)
  }
  draw.content(P(x0 - 22, y0 + h * 0.5), text(size: 7.5pt, rotate(-90deg, reflow: true)[膜电位（mV）]))
  T(P(x0 + w * 0.55, y0 + h + 22), [时间（msec）], size: 7.5pt)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 501), fill: white, stroke: none)

  // 面板 A
  T(P(320, 40), [A], size: 12pt)
  // 视杆细胞（紫色）
  draw.rect(P(300, 70), P(330, 250), fill: rgb("#9a5aa8"), stroke: 2pt + rgb("#4a2a56"), radius: 0.08)
  for i in range(10) { draw.line(P(302, 86 + i * 14), P(328, 86 + i * 14), stroke: 0.9pt + rgb("#4a2a56")) }
  draw.rect(P(305, 252), P(325, 330), fill: rgb("#c9a8d8"), stroke: 2pt + rgb("#4a2a56"), radius: 0.08)
  draw.circle(P(315, 380), radius: (14 * u, 32 * u), fill: rgb("#9a5aa8"), stroke: 2pt + rgb("#4a2a56"))
  draw.line(P(315, 412), P(315, 470), stroke: 2.4pt + rgb("#4a2a56"))
  draw.circle(P(315, 485), radius: 0.12, fill: rgb("#9a5aa8"), stroke: 1.6pt + rgb("#4a2a56"))
  // 向下箭头（光/超极化）
  ARR(P(370, 130), P(370, 260), stroke: 3pt + DRED, scale: 0.5)
  trace(450, 80, w: 200, h: 220, kind: "down")
  DOT(P(510, 105), 0.14, fill: black)
  T(P(510, 78), [暗], size: 10pt)
  draw.circle(P(600, 265), radius: 0.14, fill: white, stroke: 1.4pt + black)
  T(P(600, 238), [光], size: 10pt)

  // 分隔竖线
  draw.line(P(710, 20), P(710, 480), stroke: 1.4pt + black)

  // 面板 B
  T(P(790, 40), [B], size: 12pt)
  draw.rect(P(760, 70), P(790, 250), fill: rgb("#9a5aa8"), stroke: 2pt + rgb("#4a2a56"), radius: 0.08)
  for i in range(10) { draw.line(P(762, 86 + i * 14), P(788, 86 + i * 14), stroke: 0.9pt + rgb("#4a2a56")) }
  draw.rect(P(765, 252), P(785, 330), fill: rgb("#c9a8d8"), stroke: 2pt + rgb("#4a2a56"), radius: 0.08)
  draw.circle(P(775, 380), radius: (14 * u, 32 * u), fill: rgb("#9a5aa8"), stroke: 2pt + rgb("#4a2a56"))
  draw.line(P(775, 412), P(775, 470), stroke: 2.4pt + rgb("#4a2a56"))
  // 突触小泡（黑色小点）
  for (dx, dy) in ((-14, 478), (14, 486), (-4, 495), (22, 472), (-22, 492)) {
    draw.circle(P(775 + dx, 478 + dy - 478 + 490 + dy * 0.2), radius: 0.055, fill: black, stroke: none)
  }
  trace(900, 80, w: 200, h: 220, kind: "up")
  draw.circle(P(1000, 260), radius: 0.14, fill: white, stroke: 1.4pt + black)
  T(P(1000, 235), [光], size: 10pt)
  DOT(P(1120, 105), 0.14, fill: black)
  T(P(1120, 78), [暗], size: 10pt)
})
