// =====================================================================
// 图 11.48 —— Jayran Tepe：早期铁器时代的圆形泥砖结构和陶器
//            （Vahdati 2016：图 3-5，第 4 页）
// 原图：figures/fig_11.48.jpg（779×757）
// 说明：上为圆形泥砖结构照片（灰阶矢量示意：环状土墙、中央浅坑、石块与人物）；
//       左下为发掘区平面：标题 "Jayran Tepe / Plan of Excavation Area /
//       1st campaign-2012"，等高线标注 1091.000、1092.000、1091.00，
//       紫红虚线发掘边界，圆形遗迹（F1/F2 等）、探方、指北针与 0–5 m 比例尺；
//       右下为陶器线描两格：a–h 与 a–o（器形含罐、杯、碗、钵及残片）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 779
#let H = 757
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let mag = rgb("#c0398a")
#let cont = rgb("#8a8a8a")
#let soil = rgb("#b8ad98")
#let soild = rgb("#8d8370")
#let soill = rgb("#d2c9b8")

#let pl(pts, th: 0.7pt, col: ink, close: false, dash: none, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if dash == none { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill) }
  else { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th, dash: dash), fill: fill) }
}
#let poly(pts, fill, col: none, th: 0.7pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if col == none { draw.line(close: true, ..arr, fill: fill, stroke: none) }
  else { draw.line(close: true, ..arr, fill: fill, stroke: (paint: col, thickness: th)) }
}
#let ell(x, y, rx, ry, th: 0.7pt, fill: white, col: ink) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: fill, stroke: (paint: col, thickness: th))
}
#let blob(cx, cy, rx, ry, k: 24, seed: 0) = {
  let pts = ()
  for i in range(k) {
    let a = 2 * calc.pi * i / k
    let r = 1 + 0.07 * calc.sin(3 * a + seed) + 0.04 * calc.sin(5 * a + 2 * seed)
    pts.push((cx + rx * r * calc.cos(a), cy + ry * r * calc.sin(a)))
  }
  pts
}
// 陶器：罐/杯轮廓（cx 中心，top 口沿 y，h 高，r 最大半宽）
#let pot(cx, top, h: 90, r: 30, kind: "罐") = {
  let pts = ()
  let n = 16
  for i in range(n + 1) {
    let t = i / n
    let f = if kind == "碗" { (0.6 + 0.5 * calc.sin(calc.pi * (t * 0.7 + 0.3))) } else if kind == "杯" { 0.6 + 0.4 * t } else { 0.55 + 0.45 * calc.sin(calc.pi * (0.15 + t * 0.72)) }
    pts.push((cx - r * f, top + t * h))
  }
  for i in range(0, n + 1) {
    let t = 1 - i / n
    let f = if kind == "碗" { (0.6 + 0.5 * calc.sin(calc.pi * (t * 0.7 + 0.3))) } else if kind == "杯" { 0.6 + 0.4 * t } else { 0.55 + 0.45 * calc.sin(calc.pi * (0.15 + t * 0.72)) }
    pts.push((cx + r * f, top + t * h))
  }
  pl(pts, th: 0.8pt, close: true, fill: white)
  // 口沿双线
  draw.line(P(cx - r * 0.56, top + 3), P(cx + r * 0.56, top + 3), stroke: (paint: ink, thickness: 0.5pt))
  // 底
  draw.line(P(cx - r * 0.5, top + h), P(cx + r * 0.5, top + h), stroke: (paint: ink, thickness: 0.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 上：圆形泥砖结构照片（灰阶示意） ====================
  // 背景（土色天空/地面）
  draw.rect(P(0, 0), P(W, 340), fill: rgb("#c9c3b4"), stroke: none)
  draw.rect(P(0, 0), P(W, 60), fill: rgb("#d8d2c4"), stroke: none)
  // 远处背景（缓坡与土丘）
  poly(((0, 90), (120, 70), (260, 62), (420, 56), (600, 66), (779, 84), (779, 180), (0, 180)), rgb("#b4ac98"))
  // 前景地面
  poly(((0, 200), (779, 180), (779, 340), (0, 340)), rgb("#b0a48e"))
  // 圆形结构（透视椭圆环墙，中央凹陷）
  // 外环（土黄色墙顶）
  draw.circle(P(388, 232), radius: (330 * L, 100 * L), fill: soil, stroke: (paint: soild, thickness: 1.4pt))
  // 环内凹陷（更暗）
  draw.circle(P(388, 228), radius: (250 * L, 68 * L), fill: soild, stroke: (paint: rgb("#5e5646"), thickness: 1.2pt))
  draw.circle(P(388, 236), radius: (180 * L, 46 * L), fill: rgb("#7a705c"), stroke: (paint: rgb("#5e5646"), thickness: 1.0pt))
  // 内壁砖层线（同心弧）
  for i in range(4) {
    draw.circle(P(388, 230), radius: ((250 - i * 16) * L, (68 - i * 4) * L), fill: none, stroke: (paint: rgb("#a89c84"), thickness: 0.7pt))
  }
  // 环墙上的石块（灰白椭圆，按环分布）
  for i in range(26) {
    let a = 2 * calc.pi * i / 26
    let xx = 388 + 300 * calc.cos(a)
    let yy = 232 + 86 * calc.sin(a)
    draw.circle(P(xx, yy), radius: (11 + calc.rem(i, 3) * 3) * L, fill: rgb("#d6d2c6"), stroke: (paint: rgb("#6e6a5e"), thickness: 0.7pt))
  }
  // 中央探沟/土台（小矩形）
  draw.rect(P(360, 222), P(416, 250), fill: rgb("#d2c9b8"), stroke: (paint: rgb("#5e5646"), thickness: 0.8pt))
  // 人物（3 名，站立在环上，深色小剪影）
  for (px, py, ph) in ((180, 220, 44), (560, 236, 46), (646, 200, 40)) {
    draw.line(P(px, py), P(px, py - ph * 0.5), stroke: (paint: rgb("#2a2a2a"), thickness: 4pt))
    draw.line(P(px, py), P(px, py - ph * 0.9), stroke: (paint: rgb("#2a2a2a"), thickness: 4pt))
    draw.circle(P(px, py - ph), radius: 5 * L, fill: rgb("#2a2a2a"), stroke: none)
  }
  // 照片分界线
  draw.line(P(0, 342), P(W, 342), stroke: (paint: ink, thickness: 0.9pt))

  // ==================== 左下：发掘区平面 ====================
  draw.rect(P(0, 342), P(470, 757), fill: rgb("#f4f2ec"), stroke: none)
  // 等高线（灰细线）
  for (cx, cy, rx, ry, sd) in ((240, 520, 180, 120, 0.3), (240, 520, 150, 96, 1.2), (240, 520, 118, 74, 2.1), (300, 640, 140, 70, 3.0), (120, 640, 90, 60, 4.1), (380, 420, 80, 50, 5.2)) {
    pl(blob(cx, cy, rx, ry, k: 24, seed: sd), th: 0.6pt, col: cont, close: true)
  }
  // 紫红虚线发掘边界（不规则）
  let bnd = ((60, 480), (120, 420), (220, 396), (330, 404), (410, 440), (440, 500), (430, 570), (380, 610), (280, 620), (170, 610), (90, 574), (56, 520))
  pl(bnd, th: 1.6pt, col: mag, dash: (6pt, 3pt), close: true)
  // 探方网格（淡灰线，3×3）
  for i in range(4) {
    draw.line(P(100 + i * 90, 420), P(100 + i * 90, 600), stroke: (paint: rgb("#c9c4b8"), thickness: 0.5pt))
  }
  for j in range(3) {
    draw.line(P(100, 440 + j * 70), P(370, 440 + j * 70), stroke: (paint: rgb("#c9c4b8"), thickness: 0.5pt))
  }
  // 圆形遗迹（F1：环墙，粗灰线；F2：内侧）
  draw.circle(P(236, 520), radius: 66 * L, stroke: (paint: ink, thickness: 5pt))
  draw.circle(P(236, 520), radius: 50 * L, stroke: (paint: ink, thickness: 2.5pt))
  // 内小圆/方形（灶/坑）
  draw.circle(P(236, 520), radius: 16 * L, stroke: (paint: ink, thickness: 1.2pt))
  // 墙基（黑色短块，环上）
  for i in range(10) {
    let a = 2 * calc.pi * i / 10
    let xx = 236 + 58 * calc.cos(a)
    let yy = 520 + 58 * calc.sin(a)
    draw.rect(P(xx - 6, yy - 6), P(xx + 6, yy + 6), fill: ink, stroke: ink)
  }
  // 零散石块（小圆）
  for i in range(18) {
    let xx = 110 + calc.rem(i * 31 + 5, 290)
    let yy = 430 + calc.rem(i * 23 + 7, 170)
    draw.circle(P(xx, yy), radius: 3.5 * L, stroke: (paint: ink, thickness: 0.7pt))
  }
  // 标题
  draw.content(P(110, 366), text(size: 8pt, weight: "bold")[Jayran Tepe], anchor: "center")
  draw.content(P(128, 384), text(size: 6pt)[发掘区平面图], anchor: "center")
  draw.content(P(120, 400), text(size: 6pt)[2012 年第一期], anchor: "center")
  // 等高线标注
  draw.content(P(86, 468), text(size: 6pt)[1091.000], anchor: "center")
  draw.content(P(336, 414), text(size: 6pt)[1092.000], anchor: "center")
  draw.content(P(392, 618), text(size: 6pt)[1091.00], anchor: "center")
  // 指北针（左上）
  draw.line(P(38, 440), P(38, 400), stroke: (paint: ink, thickness: 0.9pt))
  pl(((38, 400), (33, 414), (38, 410), (43, 414)), th: 0.7pt, close: true, fill: ink)
  draw.content(P(38, 390), text(size: 7pt, weight: "bold")[N], anchor: "center")
  // 比例尺 0–5 m
  draw.line(P(100, 646), P(300, 646), stroke: (paint: ink, thickness: 1.0pt))
  for i in range(6) { draw.line(P(100 + i * 40, 642), P(100 + i * 40, 650), stroke: (paint: ink, thickness: 0.6pt)) }
  draw.content(P(100, 660), text(size: 6pt)[0], anchor: "center")
  draw.content(P(300, 660), text(size: 6pt)[5m], anchor: "center")
  // 比例尺下小注
  draw.content(P(200, 676), text(size: 5.4pt)[比例尺 1:50], anchor: "center")

  // ==================== 右下：陶器线描两格 ====================
  draw.rect(P(470, 342), P(779, 757), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 上格（a–h）
  draw.rect(P(470, 342), P(779, 548), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 器形与字母
  let pots1 = (
    ("a", 512, 450, 46, 18, "杯"),
    ("b", 572, 440, 52, 22, "罐"),
    ("c", 634, 436, 54, 24, "罐"),
    ("d", 694, 446, 50, 20, "碗"),
    ("e", 752, 452, 46, 18, "杯"),
    ("f", 540, 510, 34, 12, "碗"),
    ("g", 610, 506, 40, 14, "碗"),
    ("h", 700, 506, 44, 16, "罐"),
  )
  for p in pots1 {
    pot(p.at(1), p.at(2), h: p.at(3), r: p.at(4), kind: p.at(5))
    draw.content(P(p.at(1) + (p.at(4)) + 12, p.at(2) + p.at(3) / 2), text(size: 6pt)[#p.at(0)], anchor: "center")
  }
  // 下格（a–o）
  draw.rect(P(470, 548), P(779, 757), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 两排小器形
  let chars = ("a", "b", "c", "d", "e", "f", "g", "h")
  for i in range(8) {
    let cx = 494 + i * 35
    pot(cx, 580, h: 36 + calc.rem(i * 5, 12), r: 12 + calc.rem(i * 3, 5), kind: (if calc.rem(i, 3) == 0 { "杯" } else { "碗" }))
    draw.content(P(cx, 630), text(size: 5.4pt)[#chars.at(i)], anchor: "center")
  }
  let chars2 = ("i", "j", "k", "l", "m", "n", "o")
  for i in range(7) {
    let cx = 500 + i * 39
    pot(cx, 668, h: 38 + calc.rem(i * 7, 14), r: 13 + calc.rem(i * 2, 5), kind: (if calc.rem(i, 2) == 0 { "罐" } else { "碗" }))
    draw.content(P(cx, 720), text(size: 5.4pt)[#chars2.at(i)], anchor: "center")
  }
})
