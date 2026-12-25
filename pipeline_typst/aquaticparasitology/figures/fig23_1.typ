// ─────────────────────────────────────────────────────────────────────────────
// 图 23.1  养殖系统对疾病控制与处理措施的影响（表格式示意图）
//   行（养殖系统）：Semi-open Sea cage / Semi-closed Flow through pond / Closed Recirculating aquaculture system；
//   列：Control of host movement、Control of water movement、Biosecurity、
//       Disease control for host（Vaccine、Selective breeding）、
//       Disease treatment（Bathing、Oral、In tank）。
//   青绿对勾＝可行/有效，红叉＝不可行，SOME＝部分有效。
//   左列三张照片以彩色矢量示意近似重绘；其余图标（鱼、注射器、水箱、药丸）按原图样式手绘。
// ─────────────────────────────────────────────────────────────────────────────
#set page(width: 13.0cm, height: 8.19cm, margin: 0pt)
#set text(font: "Arial", size: 6.6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1052
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))

#let cTeal = rgb("#1bb8b1")
#let cRed = rgb("#e16968")
#let cDark = rgb("#211f20")
#let cGrey = rgb("#5b6068")
#let cOrange = rgb("#f08a5a")

// 文本
#let lab(x, y, s, size: 6.6pt, fill: black, weight: "regular", anchor: "west") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, s), anchor: anchor)

// ── 图标：对勾圆 ──
#let check(cx, cy) = {
  draw.circle(P(cx, cy), radius: 44 * u, fill: cTeal, stroke: (paint: black, thickness: 2pt))
  draw.line(P(cx - 21, cy + 1), P(cx - 5, cy + 17), P(cx + 23, cy - 19), stroke: (paint: white, thickness: 5.2pt, join: "round", cap: "round"))
}
// 红叉圆
#let cross(cx, cy) = {
  draw.circle(P(cx, cy), radius: 44 * u, fill: cRed, stroke: (paint: black, thickness: 2pt))
  draw.line(P(cx - 18, cy - 18), P(cx + 18, cy + 18), stroke: (paint: white, thickness: 5.2pt, cap: "round"))
  draw.line(P(cx - 18, cy + 18), P(cx + 18, cy - 18), stroke: (paint: white, thickness: 5.2pt, cap: "round"))
}

// ── 图标：鱼（body 椭圆 + 三角尾 + 背鳍，dir=1 向右、-1 向左）──
#let fish(cx, cy, ln, col: cGrey, dir: 1, eye: true) = {
  let hw = ln / 2
  let hh = ln * 0.23
  // 尾鳍
  draw.line(
    P(cx - dir * hw * 0.85, cy), P(cx - dir * hw * 1.35, cy - hh * 0.95), P(cx - dir * hw * 1.35, cy + hh * 0.95),
    close: true, fill: col, stroke: (paint: col, thickness: 0.6pt),
  )
  // 背鳍
  draw.line(
    P(cx - dir * hw * 0.25, cy - hh * 0.85), P(cx - dir * hw * 0.05, cy - hh * 1.55), P(cx + dir * hw * 0.25, cy - hh * 0.85),
    close: true, fill: col, stroke: (paint: col, thickness: 0.6pt),
  )
  // 身体
  draw.circle(P(cx, cy), radius: (hw * u, hh * u), fill: col, stroke: (paint: col, thickness: 0.6pt))
  if eye { draw.circle(P(cx + dir * hw * 0.55, cy - hh * 0.15), radius: 1.6 * u, fill: white, stroke: none) }
}

// ── 图标：注射器（斜向右上）──
#let syringe(cx, cy) = {
  let ang = -40deg
  let dx = calc.cos(ang)
  let dy = calc.sin(ang)
  let nx = -dy
  let ny = dx
  let pt(t, off) = P(cx + dx * t + nx * off, cy + dy * t + ny * off)
  // 推杆
  draw.line(pt(-62, 0), pt(-32, 0), stroke: (paint: black, thickness: 2.2pt))
  draw.line(pt(-62, -12), pt(-62, 12), stroke: (paint: black, thickness: 3pt, cap: "round"))
  // 针筒：黑边 + 青绿药液
  draw.line(pt(-34, 0), pt(28, 0), stroke: (paint: black, thickness: 13pt, cap: "round"))
  draw.line(pt(-22, 0), pt(26, 0), stroke: (paint: cTeal, thickness: 9pt, cap: "butt"))
  // 刻度
  for k in range(0, 4) {
    let tt = -18 + k * 11
    draw.line(pt(tt, -6), pt(tt, 6), stroke: (paint: white, thickness: 1pt))
  }
  // 针头
  draw.line(pt(34, 0), pt(72, 0), stroke: (paint: black, thickness: 1.8pt))
  draw.circle(pt(74, 0), radius: 2.2 * u, fill: cTeal, stroke: (paint: black, thickness: 0.8pt))
}

// ── 图标：选择性育种（两条深色鱼 + 支架 + 橙色鱼 + 红色标记）──
#let breeding(cx, cy) = {
  fish(cx - 48, cy - 32, 62, col: cGrey, dir: 1)
  fish(cx + 48, cy - 32, 62, col: cGrey, dir: 1)
  // 支架（横向托架）
  draw.line(P(cx - 62, cy - 14), P(cx + 62, cy - 14), stroke: (paint: cGrey, thickness: 2pt))
  draw.line(P(cx - 62, cy - 14), P(cx - 62, cy - 26), stroke: (paint: cGrey, thickness: 2pt))
  draw.line(P(cx + 62, cy - 14), P(cx + 62, cy - 26), stroke: (paint: cGrey, thickness: 2pt))
  draw.line(P(cx, cy - 14), P(cx, cy - 4), stroke: (paint: cGrey, thickness: 2pt))
  // 橙色鱼（方向向右）
  fish(cx, cy + 28, 70, col: cOrange, dir: 1)
  // 红色“压力/选择”短射线
  for a in (-55deg, -35deg, 35deg, 55deg) {
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    draw.line(P(cx - 48 + dx * 22, cy + 24 + dy * 22), P(cx - 48 + dx * 34, cy + 24 + dy * 34), stroke: (paint: cRed, thickness: 1.6pt, cap: "round"))
    draw.line(P(cx + 40 + dx * 22, cy + 24 + dy * 22), P(cx + 40 + dx * 34, cy + 24 + dy * 34), stroke: (paint: cRed, thickness: 1.6pt, cap: "round"))
  }
}

// ── 图标：药浴水槽 ──
#let bathTank(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#d7ecea"), stroke: (paint: rgb("#9fb9b6"), thickness: 1pt))
  // 顶部网格带
  for k in range(0, 7) {
    let xx = x0 + 6 + k * ((x1 - x0 - 12) / 6)
    draw.line(P(xx, y0 + 4), P(xx, y0 + 22), stroke: (paint: rgb("#7f9a98"), thickness: 0.8pt))
  }
  draw.line(P(x0 + 4, y0 + 12), P(x1 - 4, y0 + 12), stroke: (paint: rgb("#7f9a98"), thickness: 0.8pt))
  // 波浪水线
  for k in range(0, 4) {
    let yy = y0 + 36 + k * 24
    draw.line(P(x0 + 4, yy), P(x0 + 24, yy - 6), P(x0 + 44, yy), P(x0 + 64, yy - 6), P(x0 + 84, yy), P(x1 - 6, yy + 2), stroke: (paint: cTeal, thickness: 1.8pt, join: "round"))
  }
  // 鱼
  let cxm = (x0 + x1) / 2
  fish(cxm - 22, y0 + 42, 40, col: cDark, dir: 1, eye: false)
  fish(cxm + 16, y0 + 68, 38, col: cDark, dir: -1, eye: false)
  fish(cxm - 14, y0 + 96, 42, col: cDark, dir: 1, eye: false)
}

// ── 图标：口服药（胶囊 + 带十字的圆片）──
#let oralPills(cx, cy) = {
  // 胶囊
  draw.line(P(cx - 22, cy + 2), P(cx + 2, cy - 22), stroke: (paint: black, thickness: 15pt))
  draw.line(P(cx - 22, cy + 2), P(cx + 2, cy - 22), stroke: (paint: cTeal, thickness: 11pt))
  draw.circle(P(cx - 17, cy + 7), radius: 10 * u, fill: white, stroke: (paint: black, thickness: 1.6pt))
  // 圆片
  draw.circle(P(cx + 14, cy + 12), radius: 17 * u, fill: rgb("#f2b26a"), stroke: (paint: black, thickness: 2pt))
  draw.line(P(cx + 14, cy + 4), P(cx + 14, cy + 20), stroke: (paint: black, thickness: 2pt))
  draw.line(P(cx + 6, cy + 12), P(cx + 22, cy + 12), stroke: (paint: black, thickness: 2pt))
}

// ── 图标：池内处理（黑框水槽）──
#let inTank(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e3efef"), stroke: (paint: black, thickness: 2.2pt))
  draw.rect(P(x0 + 8, y0 + 8), P(x1 - 8, y1 - 14), fill: rgb("#cfe6e4"), stroke: none)
  for k in range(0, 4) {
    let yy = y0 + 34 + k * 24
    draw.line(P(x0 + 12, yy), P(x0 + 30, yy - 5), P(x0 + 48, yy), P(x0 + 66, yy - 5), P(x1 - 12, yy + 2), stroke: (paint: cTeal, thickness: 1.6pt, join: "round"))
  }
  let cxm = (x0 + x1) / 2
  fish(cxm - 10, y0 + 36, 36, col: cDark, dir: 1, eye: false)
  fish(cxm + 18, y0 + 62, 36, col: cDark, dir: -1, eye: false)
  fish(cxm - 8, y0 + 88, 38, col: cDark, dir: 1, eye: false)
}

// ── 照片示意：海水网箱 ──
#let photoSeaCage(x0, y0, x1, y1) = {
  let w = x1 - x0
  let h = y1 - y0
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#bfd6e0"), stroke: none)
  // 海面
  draw.rect(P(x0, y0 + h * 0.42), P(x1, y1), fill: rgb("#7fb4c2"), stroke: none)
  // 云
  for (cx, cy) in ((x0 + w * 0.2, y0 + h * 0.18), (x0 + w * 0.6, y0 + h * 0.14), (x0 + w * 0.85, y0 + h * 0.24)) {
    draw.circle(P(cx, cy), radius: (w * 0.09 * u, h * 0.05 * u), fill: rgb("#eef4f6"), stroke: none)
    draw.circle(P(cx + w * 0.06, cy + h * 0.01), radius: (w * 0.07 * u, h * 0.04 * u), fill: rgb("#eef4f6"), stroke: none)
  }
  // 网箱浮环（椭圆环）
  let cx = (x0 + x1) / 2
  let cy = y0 + h * 0.62
  draw.circle(P(cx, cy), radius: (w * 0.36 * u, h * 0.11 * u), fill: none, stroke: (paint: rgb("#2f3a3f"), thickness: 4pt))
  draw.circle(P(cx, cy + h * 0.015), radius: (w * 0.33 * u, h * 0.10 * u), fill: none, stroke: (paint: rgb("#2f3a3f"), thickness: 2pt))
  // 浮球
  for k in range(0, 12) {
    let a = k * 30deg
    draw.circle(P(cx + w * 0.36 * calc.cos(a), cy + h * 0.11 * calc.sin(a)), radius: 3.2 * u, fill: rgb("#e9eef0"), stroke: (paint: black, thickness: 0.8pt))
  }
  // 网衣
  for k in range(0, 7) {
    let tv = (k - 3) / 3.2
    draw.line(P(cx + tv * w * 0.33, cy + h * 0.02), P(cx + tv * w * 0.22, cy + h * 0.27), stroke: (paint: rgb("#5d7c86"), thickness: 0.8pt))
  }
}

// ── 照片示意：半封闭流水池塘 ──
#let photoPond(x0, y0, x1, y1) = {
  let w = x1 - x0
  let h = y1 - y0
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#7aa05a"), stroke: none)
  // 远处草地/灌木
  draw.rect(P(x0, y0), P(x1, y0 + h * 0.22), fill: rgb("#4f7a3f"), stroke: none)
  // 池水（梯形）
  draw.line(P(x0 + w * 0.08, y0 + h * 0.32), P(x1 - w * 0.02, y0 + h * 0.28), P(x1, y1 - h * 0.06), P(x0 + w * 0.10, y1 - h * 0.08), close: true, fill: rgb("#7b4a3c"), stroke: none)
  // 白色护坡/衬膜边
  draw.line(P(x0 + w * 0.34, y0 + h * 0.3), P(x0 + w * 0.28, y1 - h * 0.1), stroke: (paint: rgb("#e8ebe8"), thickness: 8pt))
  draw.line(P(x0 + w * 0.68, y0 + h * 0.28), P(x0 + w * 0.9, y1 - h * 0.05), stroke: (paint: rgb("#e8ebe8"), thickness: 9pt))
  draw.line(P(x0 + w * 0.34, y0 + h * 0.5), P(x0 + w * 0.66, y0 + h * 0.42), stroke: (paint: rgb("#e8ebe8"), thickness: 6pt))
  // 水面颗粒（饲料/藻）
  for k in range(0, 14) {
    draw.circle(P(x0 + w * (0.12 + 0.035 * calc.rem(k, 6)), y0 + h * (0.62 + 0.09 * calc.rem(k, 3))), radius: 1.6 * u, fill: rgb("#c88a6a"), stroke: none)
  }
}

// ── 照片示意：循环水养殖系统（成排圆形养殖桶）──
#let photoRAS(x0, y0, x1, y1) = {
  let w = x1 - x0
  let h = y1 - y0
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#3a4f60"), stroke: none)
  // 背景管道与横梁
  draw.rect(P(x0, y0 + h * 0.10), P(x1, y0 + h * 0.20), fill: rgb("#2d3d4a"), stroke: none)
  // 三排圆桶（近大远小）
  for (ry, rr, col) in ((0.58, 0.26, rgb("#8ab4cc")), (0.42, 0.20, rgb("#6f9cb8")), (0.28, 0.15, rgb("#5f8aa6"))) {
    for k in range(0, 3) {
      let cx = x0 + w * (0.18 + k * 0.32)
      let cy = y0 + h * ry
      let rx = w * rr
      let ry2 = h * rr * 0.42
      draw.circle(P(cx, cy), radius: (rx * u, ry2 * u), fill: rgb("#1f4a6a"), stroke: (paint: col, thickness: 5pt))
      // 桶内水面
      draw.circle(P(cx, cy + ry2 * 0.15), radius: (rx * 0.62 * u, ry2 * 0.5 * u), fill: rgb("#2c6f8f"), stroke: none)
      // 绿色桶盖（斜置矩形块）
      draw.line(P(cx - rx * 0.9, cy - ry2 * 0.75), P(cx - rx * 0.15, cy - ry2 * 1.35), P(cx + rx * 0.55, cy - ry2 * 0.9), P(cx - rx * 0.2, cy - ry2 * 0.25), close: true, fill: rgb("#7fb89a"), stroke: (paint: rgb("#4a7a62"), thickness: 1pt))
    }
  }
  // 白色进排水管
  draw.line(P(x0 + w * 0.1, y1 - h * 0.16), P(x0 + w * 0.42, y0 + h * 0.72), stroke: (paint: rgb("#e8e4d8"), thickness: 7pt, cap: "round"))
  draw.line(P(x0 + w * 0.62, y0 + h * 0.72), P(x0 + w * 0.9, y1 - h * 0.12), stroke: (paint: rgb("#e8e4d8"), thickness: 7pt, cap: "round"))
}

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -8.19cm), fill: white, stroke: none)

  // ── 左列深色底 ──
  draw.rect(P(5, 96), P(308, 1046), fill: cDark, stroke: none)

  // ── 表头文字 ──
  lab(429, 39, [控制宿主], size: 6.4pt, weight: "bold", anchor: "center")
  lab(429, 75, [移动], size: 6.4pt, weight: "bold", anchor: "center")
  lab(668, 39, [控制水体], size: 6.4pt, weight: "bold", anchor: "center")
  lab(668, 75, [流动], size: 6.4pt, weight: "bold", anchor: "center")
  lab(928, 58, [生物安全], size: 6.4pt, weight: "bold", anchor: "center")
  lab(1190, 38, [宿主疾病], size: 6.4pt, weight: "bold", anchor: "center")
  lab(1190, 74, [控制], size: 6.4pt, weight: "bold", anchor: "center")
  lab(1460, 38, [疾病], size: 6.4pt, weight: "bold", anchor: "center")
  lab(1460, 74, [治疗], size: 6.4pt, weight: "bold", anchor: "center")

  // ── 行标题与照片 ──
  lab(22, 128, [半开放海网箱], size: 6.2pt, fill: white, weight: "bold")
  photoSeaCage(55, 150, 255, 320)
  lab(22, 416, [半封闭], size: 6.2pt, fill: white, weight: "bold")
  lab(22, 450, [流水池塘], size: 6.2pt, fill: white, weight: "bold")
  photoPond(55, 475, 255, 632)
  lab(22, 698, [封闭循环水], size: 6.2pt, fill: white, weight: "bold")
  lab(22, 734, [养殖系统], size: 6.2pt, fill: white, weight: "bold")
  photoRAS(55, 765, 255, 928)

  // ── 第 1 列：Control of host movement ──
  check(426, 247.5)
  check(426, 538.5)
  check(426, 853.5)

  // ── 第 2 列：Control of water movement ──
  cross(697.5, 252)
  lab(697.5, 543, [部分], size: 7pt, anchor: "center")
  check(697.5, 853.5)

  // ── 第 3 列：Biosecurity ──
  cross(930, 252)
  lab(925, 543, [部分], size: 7pt, anchor: "center")
  check(930, 853.5)

  // ── 第 4 列：Disease control for host（三行相同：Vaccine + Selective breeding）──
  for (yy, cy, by) in ((173, 200, 341), (485, 492, 631), (764, 752, 940)) {
    lab(1050, yy, [疫苗], size: 6.8pt)
    syringe(1248, cy)
    lab(1050, by - 42, [选择性], size: 6.8pt)
    lab(1050, by - 8, [育种], size: 6.8pt)
    breeding(1276, by + 10)
  }

  // ── 第 5 列：Disease treatment ──
  // 第 1 行
  lab(1380, 177.5, [药浴], size: 6.8pt)
  bathTank(1520, 130, 1640, 258)
  lab(1380, 317, [口服], size: 6.8pt)
  oralPills(1566, 318)
  // 第 2 行
  lab(1380, 491.5, [药浴], size: 6.8pt)
  bathTank(1520, 418, 1640, 532)
  lab(1380, 609.5, [口服], size: 6.8pt)
  oralPills(1566, 610)
  // 第 3 行
  lab(1380, 781.5, [药浴], size: 6.8pt)
  bathTank(1520, 700, 1640, 820)
  lab(1380, 884, [口服], size: 6.8pt)
  oralPills(1566, 872)
  lab(1380, 1013, [池内], size: 6.8pt)
  inTank(1520, 904, 1635, 1042)

  // ── 表格线（粗黑）──
  let th = 2.6pt
  draw.rect(P(5, 5), P(1664, 1046), fill: none, stroke: (paint: black, thickness: th))
  for y in (95.5, 399.5, 686.5) { draw.line(P(5, y), P(1664, y), stroke: (paint: black, thickness: th)) }
  for x in (308, 570.5, 833.5, 1037.5, 1355) { draw.line(P(x, 5), P(x, 1046), stroke: (paint: black, thickness: th)) }
})
