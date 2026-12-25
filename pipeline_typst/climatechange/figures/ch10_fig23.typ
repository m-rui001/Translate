// =====================================================================
// 图 10-23 —— 2040–2070 年美国中西部 1/5/10/15/20/25 年一遇极端降水变化
// 原图：figures/ch10_fig23.png（1200×1600）
// 六幅地图（2 列 × 3 行）：青色→蓝→紫→洋红表示极端降水增幅增大；
// 右下角图例给出 13 级色标（-5% 至 50%）。州轮廓为矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_midwest.typ": mw-states

#let W = 1200
#let H = 1600
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, ellipse, dot) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse, kit.dot)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.0pt, lang: "zh", region: "cn")

#let c1 = rgb("#4fc3e8")
#let c2 = rgb("#5fb0e0")
#let c3 = rgb("#4f7fc0")
#let c4 = rgb("#3f5fa8")
#let c5 = rgb("#3f6fa8")
#let c6 = rgb("#4a5fa0")
#let c7 = rgb("#5a4a98")
#let c8 = rgb("#6a3f8a")
#let c9 = rgb("#7a3a80")
#let c10 = rgb("#8a3a70")
#let c11 = rgb("#9a3a68")
#let c12 = rgb("#b03a6a")

// 单幅地图：ox,oy 为左上原点，seed 控制等值斑块分布
#let panel(ox, oy, title, seed) = {
  let sx = 0.82
  let sy = 0.82
  let M(p) = (ox + p.at(0) * sx, oy + 38 + p.at(1) * sy)
  // 州底色：青色
  for s in mw-states {
    pl(s.at(1).map(M), fill: c1, stroke: st(ink, 1.1pt), close: true)
  }
  // 确定性斑块：随 seed 增大，紫色/洋红色斑块增多、增强
  let n = 26
  for k in range(n) {
    let a = k * 2.399 + seed * 0.77
    let rx = 250 + 170 * calc.sin(a * 1.3 + seed)
    let ry = 260 + 190 * calc.cos(a * 0.9 + seed * 0.6)
    let rr = 26 + 22 * calc.abs(calc.sin(a * 2.7))
    // 颜色：以 seed 控制紫/红比例
    let pick = calc.sin(a * 3.1 + seed * 1.4)
    let col = c1
    if pick > 0.75 { col = c12 } else if pick > 0.55 { col = c10 } else if pick > 0.35 { col = c8 } else if pick > 0.15 { col = c6 } else if pick > -0.05 { col = c4 } else if pick > -0.35 { col = c3 } else { col = c2 }
    // 越高重现期（seed 大）越多紫/洋红
    if seed > 3 and pick > 0.2 { col = if pick > 0.6 { c12 } else { c10 } }
    ellipse(ox + rx * sx, oy + 38 + ry * sy, rr * sx, rr * 0.75 * sy, fill: col.transparentize(18%), stroke: none)
  }
  // 少量深色/紫色强化斑块（中西部北部）
  let n2 = 5 + int(seed)
  for k in range(n2) {
    let a = k * 1.7 + seed * 2.3
    let px = 180 + 200 * calc.abs(calc.sin(a))
    let py = 90 + 170 * calc.abs(calc.cos(a * 1.4))
    ellipse(ox + px * sx, oy + 38 + py * sy, 40 * sx, 30 * sy, fill: (if seed > 2.5 { c11 } else { c8 }).transparentize(30%), stroke: none)
  }
  // 州界重描
  for s in mw-states {
    pl(s.at(1).map(M), fill: none, stroke: st(ink, 1.0pt), close: true)
  }
  // 两字母州名
  let labs = (("MN", 75, 105), ("WI", 210, 140), ("MI", 345, 96), ("MI", 430, 205), ("IA", 82, 245), ("IL", 222, 300), ("IN", 326, 298), ("OH", 432, 295), ("MO", 105, 395), ("KY", 335, 428))
  for l in labs {
    txt(ox + l.at(1) * sx, oy + 38 + l.at(2) * sy, l.at(0), size: 10pt, fill: rgb("#0a2a44"))
  }
  // 标题
  txt(ox + 250, oy + 14, title, size: 14pt, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  panel(10, 12, [1 年一遇暴雨], 0.4)
  panel(600, 12, [5 年一遇暴雨], 1.1)
  panel(10, 532, [10 年一遇暴雨], 1.8)
  panel(600, 532, [15 年一遇暴雨], 2.5)
  panel(10, 1052, [20 年一遇暴雨], 3.2)
  panel(600, 1052, [25 年一遇暴雨], 4.0)

  // 右下角图例
  txt(1012, 1136, [极端事件变化], size: 8.0pt, anchor: "west")
  txt(1012, 1154, [降水], size: 8.0pt, anchor: "west")
  txt(1012, 1172, [2040-2070 (%)], size: 8.0pt, anchor: "west")
  let colors = (rgb("#f0d48a"), c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12)
  let labs = ("-5 - 0", "1 - 14", "15 - 18", "19 - 20", "21 - 22", "23 - 24", "24 - 25", "25 - 26", "27 - 29", "30 - 37", "38 - 50", "", "")
  for i in range(11) {
    let y = 1192 + i * 31
    rect(1012, y, 1060, y + 26, fill: colors.at(i), stroke: st(luma(80), 0.6pt))
    txt(1070, y + 13, labs.at(i), size: 7.6pt, anchor: "west")
  }
})
