// =====================================================================
// 图 5.8 —— 细胞周期各时相的放射敏感性（Cell cycle & phases sensitivity）
// 原图：fig_5.8.png（934×682 px）
// 纯 CeTZ 手绘：左上辐射与培养皿；左下时相敏感性说明框（图例 +
// 存活分数-剂量半对数图）；右侧细胞周期轮盘（G1/S/G2/M、G0、
// 四个检查点蓝棒、癌细胞中心与辐射分次图标）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 682
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 辐射三叶草图标
#let rad-icon(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f2d64b"), stroke: (paint: black, thickness: 1.4pt))
  for k in range(3) {
    let a0 = (-90 + k * 120 - 26) * 1deg
    let a1 = (-90 + k * 120 + 26) * 1deg
    let pts = (P(cx, cy), P(cx + r * 0.65 * calc.cos(a0), cy + r * 0.65 * calc.sin(a0)))
    for j in range(1, 7) {
      let a = a0 + (a1 - a0) * j / 6
      pts.push(P(cx + r * 0.65 * calc.cos(a), cy + r * 0.65 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: black, stroke: none)
  }
  draw.circle(P(cx, cy), radius: r * 0.18 * u, fill: black, stroke: none)
}

// 环扇形
#let sector(cx, cy, outer, inner, start, stop, color) = {
  let n = 40
  let pts = ()
  for i in range(n + 1) {
    let a = (start + (stop - start) * i / n) * 1deg
    pts.push(P(cx + outer * calc.cos(a), cy + outer * calc.sin(a)))
  }
  for i in range(n + 1) {
    let a = (stop - (stop - start) * i / n) * 1deg
    pts.push(P(cx + inner * calc.cos(a), cy + inner * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: color, stroke: none)
}

// 箭头（黑色）
#let arr(x1, y1, x2, y2, thick: 1.6pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: thick))
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  let ux = dx / len
  let uy = dy / len
  draw.line(P(x2, y2), P(x2 - ux * 10 + nx * 5, y2 - uy * 10 + ny * 5), stroke: (paint: black, thickness: thick))
  draw.line(P(x2, y2), P(x2 - ux * 10 - nx * 5, y2 - uy * 10 - ny * 5), stroke: (paint: black, thickness: thick))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：辐射 + 培养皿 =================
  rad-icon(60, 48, 36)
  // 黄色波浪线
  for k in range(4) {
    let pts = ()
    for i in range(14) {
      let t = i / 13
      pts.push(P(96 + t * 88 - k * 6, 34 + k * 14 + t * 44 + 7 * calc.sin(t * 720deg)))
    }
    draw.line(..pts, stroke: (paint: rgb("#d9b02a"), thickness: 2pt))
    draw.line(P(184 - k * 6, 78 + k * 14), P(176 - k * 6, 94 + k * 14), stroke: (paint: rgb("#d9b02a"), thickness: 2pt))
    draw.line(P(184 - k * 6, 78 + k * 14), P(192 - k * 6, 92 + k * 14), stroke: (paint: rgb("#d9b02a"), thickness: 2pt))
  }
  // 培养皿（椭圆）
  let dish(cx, cy, rx, ry, yoff) = {
    let pts = ()
    for i in range(48) {
      let a = i / 48 * 360deg
      pts.push(P(cx + rx * calc.cos(a), cy + yoff + ry * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#e8dcef"), stroke: (paint: rgb("#8a6a9a"), thickness: 1.4pt))
  }
  dish(240, 244, 100, 28, 0)
  // 侧壁
  draw.line(P(140, 186), P(140, 244), stroke: (paint: rgb("#8a6a9a"), thickness: 1.4pt))
  draw.line(P(340, 186), P(340, 244), stroke: (paint: rgb("#8a6a9a"), thickness: 1.4pt))
  dish(240, 186, 100, 28, 0)
  // 细胞（紫色圆点）
  for (dx, dy, r) in ((-58, -10, 8), (-34, 4, 7), (-12, -16, 8), (12, -4, 9), (34, -14, 7), (54, 2, 8), (-44, -24, 7), (-2, -26, 8), (28, -28, 7), (-22, 14, 8), (8, 12, 7), (42, 16, 8), (68, -20, 7), (-66, 6, 6)) {
    draw.circle(P(240 + dx, 200 + dy), radius: r * u, fill: rgb("#6a4a8e"), stroke: none)
  }
  T(240, 280, [细胞培养], size: 9pt)
  arr(250, 292, 250, 342, thick: 6pt)

  // ================= 左下：说明框 =================
  draw.rect(P(8, 350), P(332, 672), fill: white, stroke: (paint: rgb("#9aa8c8"), thickness: 1.4pt))
  draw.rect(P(8, 350), P(332, 398), fill: rgb("#e8edf7"), stroke: none)
  draw.line(P(8, 398), P(332, 398), stroke: rgb("#9aa8c8"))
  T(170, 366, [细胞周期各时相], size: 9pt)
  T(170, 386, [对辐射的敏感性], size: 9pt)
  // 图例
  for (x, y, c, lab) in ((90, 424, rgb("#2a4a9a"), "M 期和 G2 期"), (90, 452, rgb("#2a2a2a"), "G1"), (230, 424, rgb("#8ecbe8"), "S 期早期"), (230, 452, rgb("#b06aa8"), "S 期晚期")) {
    draw.circle(P(x, y), radius: 7 * u, fill: c, stroke: none)
    T(x + 14, y, lab, size: 8pt, anchor: "west")
  }
  // 小坐标图
  let gx0 = 128
  let gx1 = 292
  let gy0 = 514
  let gy1 = 646
  draw.line(P(gx0, gy1), P(gx0, gy0), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(gx0, gy0), P(gx0 - 6, gy0 + 10), stroke: 1.6pt)
  draw.line(P(gx0, gy0), P(gx0 + 6, gy0 + 10), stroke: 1.6pt)
  draw.line(P(gx0, gy1), P(gx1, gy1), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(gx1, gy1), P(gx1 - 10, gy1 - 6), stroke: 1.6pt)
  draw.line(P(gx1, gy1), P(gx1 - 10, gy1 + 6), stroke: 1.6pt)
  draw.content(P(104, 580), text(size: 8pt, rotate(-90deg, reflow: true)[存活分数]), anchor: "center")
  T(226, 660, [剂量 (Gy)], size: 8pt)
  // 四条曲线（不同斜率/肩区）
  let curves = (
    (rgb("#2a4a9a"), ((140, 540), (190, 568), (250, 610), (290, 640))),
    (rgb("#2a2a2a"), ((140, 552), (190, 580), (240, 610), (270, 624))),
    (rgb("#8ecbe8"), ((140, 524), (200, 552), (260, 590), (292, 616))),
    (rgb("#b06aa8"), ((140, 520), (210, 536), (260, 552), (292, 560))),
  )
  for (c, pts) in curves {
    for i in range(pts.len() - 1) {
      let (x1, y1) = pts.at(i)
      let (x2, y2) = pts.at(i + 1)
      // 曲线用二次插值点近似光滑
      for j in range(8) {
        let t0 = j / 8
        let t1 = (j + 1) / 8
        let px0 = x1 + (x2 - x1) * t0
        let py0 = y1 + (y2 - y1) * t0
        let px1 = x1 + (x2 - x1) * t1
        let py1 = y1 + (y2 - y1) * t1
        draw.line(P(px0, py0), P(px1, py1), stroke: (paint: c, thickness: 1.6pt))
      }
    }
    for (x, y) in pts {
      draw.circle(P(x, y), radius: 3.4 * u, fill: c, stroke: none)
    }
  }

  // ================= 右侧：细胞周期轮盘 =================
  let cx = 635
  let cy = 344
  // 图例：Radiation fraction
  rad-icon(680, 52, 14)
  T(708, 54, [分次照射], size: 9pt, anchor: "west")

  // 环背景各扇区
  sector(cx, cy, 246, 178, -150, -30, rgb("#b9d9d6"))   // G1 浅青（上）
  sector(cx, cy, 246, 178, -28, 40, rgb("#c94a9a"))      // S 品红（右下）
  sector(cx, cy, 246, 178, 42, 112, rgb("#8ecbe8"))      // G2 浅蓝（下）
  sector(cx, cy, 246, 178, 114, 208, rgb("#b08ac0"))     // M 紫（左）
  // 中央白圆与癌细胞
  draw.circle(P(cx, cy), radius: 172 * u, fill: white, stroke: none)
  // 癌细胞（不规则团块）
  let pts = ()
  for i in range(48) {
    let a = i / 48 * 360deg
    let rr = 126 * (1 + 0.07 * calc.sin(7 * a + 12deg))
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: rgb("#c9a6d6"), stroke: (paint: rgb("#8e6aaa"), thickness: 1.4pt))
  draw.circle(P(cx, cy), radius: 82 * u, fill: rgb("#8e5a9e"), stroke: rgb("#6a3a7e"))
  for k in range(16) {
    let a = k * 22.5deg
    draw.circle(P(cx + 104 * calc.cos(a), cy + 104 * calc.sin(a)), radius: 15 * u, fill: rgb("#b48cc8"), stroke: none)
  }
  T(cx, cy, [癌细胞], size: 9pt, fill: white)

  // 扇区标签
  T(cx + 8, cy - 228, [G], size: 10pt, weight: "bold")
  T(cx + 22, cy - 216, [1], size: 7pt)
  T(cx + 118, cy + 120, [S], size: 11pt, weight: "bold")
  T(cx - 70, cy + 190, [G], size: 10pt, weight: "bold")
  T(cx - 54, cy + 202, [2], size: 7pt)
  T(cx - 204, cy - 22, [M], size: 11pt, weight: "bold")

  // 检查点（蓝色粗棒）
  let bar(a, len: 56, w: 12) = {
    let r0 = 206
    let x1 = cx + r0 * calc.cos(a * 1deg)
    let y1 = cy + r0 * calc.sin(a * 1deg)
    let x2 = cx + (r0 + len) * calc.cos(a * 1deg)
    let y2 = cy + (r0 + len) * calc.sin(a * 1deg)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#2a7ab5"), thickness: w * 1pt))
  }
  bar(212)
  bar(48)
  bar(100)
  bar(142)

  // 检查点标签
  T(398, 240, [M/G], size: 7.5pt, weight: "bold")
  T(420, 254, [1], size: 6pt)
  T(310, 280, [检查点], size: 7pt)
  T(472, 470, [G], size: 7.5pt, weight: "bold")
  T(486, 482, [2], size: 6pt)
  T(486, 496, [/M], size: 7pt)
  T(338, 548, [检查点], size: 7pt)
  T(840, 348, [G], size: 7.5pt, weight: "bold")
  T(854, 360, [2], size: 6pt)
  T(864, 360, [/S], size: 7pt)
  T(830, 400, [检查点], size: 7pt)

  // G0 虚线圆与黑色弧箭头
  for k in range(24) {
    let a1 = k * 15deg
    let a2 = a1 + 9deg
    draw.line(P(850 + 44 * calc.cos(a1), 196 + 44 * calc.sin(a1)), P(850 + 44 * calc.cos(a2), 196 + 44 * calc.sin(a2)), stroke: (paint: black, thickness: 1.4pt))
  }
  T(850, 196, [G], size: 9pt, weight: "bold")
  T(862, 204, [0], size: 6pt)
  draw.line(P(812, 186), P(804, 216), P(812, 244), stroke: (paint: black, thickness: 5pt))
  draw.line(P(812, 244), P(800, 230), stroke: 5pt)
  draw.line(P(812, 244), P(826, 234), stroke: 5pt)

  // 环上辐射图标
  rad-icon(608, 104, 26)
  rad-icon(462, 334, 24)
  rad-icon(562, 576, 24)
  rad-icon(744, 560, 25)
  T(640, 632, [细胞周期], size: 10pt)
})
