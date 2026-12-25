// ============================================================
//  图：颞叶深部结构（FoN_OER_23-13_Deep-Temporal-Lobe，1281x601）
//  上下两行冠状切面：上行橙色为杏仁核（Amygdala），
//  下行紫色为海马（Hippocampus）；左侧为脑侧面定位小图。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 601 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 左侧定位小脑（简化侧面）
#let mini-brain(cx, cy) = {
  draw.circle(P(cx, cy), radius: (78 * u, 56 * u), fill: rgb("#9a9a9a"), stroke: 1.6pt + black)
  draw.circle(P(cx + 28, cy + 34), radius: 26 * u, fill: rgb("#7a7a7a"), stroke: 1.2pt + black)
  draw.bezier(P(cx - 50, cy - 10), P(cx, cy - 30), P(cx - 20, cy - 22), P(cx + 20, cy - 26), stroke: 1pt + black)
  draw.bezier(P(cx - 55, cy + 6), P(cx - 10, cy + 8), P(cx - 35, cy + 10), P(cx - 15, cy), stroke: 1pt + black)
  draw.bezier(P(cx + 10, cy - 20), P(cx + 50, cy + 6), P(cx + 30, cy - 10), P(cx + 45, cy + 4), stroke: 1pt + black)
  // 虚线切面
  draw.line(P(cx + 6, cy - 80), P(cx + 6, cy + 85), stroke: (paint: black, thickness: 1.6pt, dash: (3pt, 3pt)))
}
// 冠状切面（用 brain-coronal 上半，但需高度压缩到 260px；直接用简化轮廓）
#let coronal-mini(cx, cy, s: 1) = {
  draw.circle(P(cx, cy), radius: (210 * s * u, 125 * s * u), fill: rgb("#d8b98c"), stroke: 2pt + black)
  draw.circle(P(cx, cy), radius: (170 * s * u, 95 * s * u), fill: rgb("#f2e4cc"), stroke: 1.4pt + black)
  // 中央裂与脑室
  draw.line(P(cx, cy - 120 * s), P(cx, cy - 40 * s), stroke: 6pt + rgb("#f2e4cc"))
  draw.bezier(P(cx - 70 * s, cy - 15 * s), P(cx, cy - 35 * s), P(cx - 35 * s, cy - 28 * s), P(cx + 35 * s, cy - 28 * s), stroke: 8pt + white)
  // 脑回沟（白色曲折）
  for i in range(18) {
    let a = i * 20deg
    let x0 = cx + calc.cos(a) * 200 * s
    let y0 = cy + calc.sin(a) * 118 * s
    let x1 = cx + calc.cos(a + 0.25rad) * 155 * s
    let y1 = cy + calc.sin(a + 0.25rad) * 85 * s
    draw.bezier(P(x0, y0), P((x0 + x1) / 2 + 10, (y0 + y1) / 2 - 10), P((x0 + x1) / 2 - 10, (y0 + y1) / 2 + 10), P(x1, y1), stroke: 1.4pt + black)
  }
  // 侧脑室（两白色空腔）
  draw.line(..(P(cx - 60 * s, cy - 10 * s), P(cx - 30 * s, cy - 30 * s), P(cx - 15 * s, cy + 5 * s), P(cx - 45 * s, cy + 20 * s)), close: true, fill: white, stroke: 1.2pt + black)
  draw.line(..(P(cx + 60 * s, cy - 10 * s), P(cx + 30 * s, cy - 30 * s), P(cx + 15 * s, cy + 5 * s), P(cx + 45 * s, cy + 20 * s)), close: true, fill: white, stroke: 1.2pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 601), fill: white, stroke: none)

  // 上行：杏仁核（橙色）
  mini-brain(230, 160)
  coronal-mini(680, 160, s: 0.9)
  draw.circle(P(590, 235), radius: (36 * u, 24 * u), fill: rgb("#f2b23a"), stroke: 1.2pt + black)
  draw.circle(P(770, 235), radius: (36 * u, 24 * u), fill: rgb("#f2b23a"), stroke: 1.2pt + black)
  T(P(680, 285), [杏仁核], size: 11pt)
  ARR(P(640, 270), P(598, 248), stroke: 0.9pt + black, scale: 0.42)
  ARR(P(720, 270), P(762, 248), stroke: 0.9pt + black, scale: 0.42)

  // 行分隔线
  draw.line(P(40, 305), P(1240, 305), stroke: 1pt + black)

  // 下行：海马（紫色）
  mini-brain(230, 450)
  coronal-mini(680, 450, s: 0.9)
  draw.line(..(P(520, 500), P(590, 485), P(660, 505), P(600, 525), P(530, 520)), close: true, fill: rgb("#9a6ab8"), stroke: 1.2pt + black)
  draw.line(..(P(840, 500), P(770, 485), P(700, 505), P(760, 525), P(830, 520)), close: true, fill: rgb("#9a6ab8"), stroke: 1.2pt + black)
  T(P(680, 565), [海马], size: 11pt)
  ARR(P(640, 545), P(590, 518), stroke: 0.9pt + black, scale: 0.42)
  ARR(P(720, 545), P(770, 518), stroke: 0.9pt + black, scale: 0.42)
})
