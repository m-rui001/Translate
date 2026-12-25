// =====================================================================
// 图 3.18 —— 裂纹尖端晶界位错发射（第 1、5、9 条）与向错模型
// 原图：figures/fig_3_18.png（1016×282）
// (a)(b)(c) 原子尺度裂纹尖端形貌（灰阶示意），标出第 1/5/9 条发射位错；
// (d) 向错偶极 ω_1、ω_2、ω_3=ω_1-ω_2 与晶界转角模型。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1016
#let H = 282
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

// 原子密排点阵（倾斜小点）
#let lattice-bg(x0, y0, x1, y1, dx: 7.6, dy: 6.4) = {
  let rows = int((y1 - y0) / dy)
  for j in range(0, rows) {
    let y = y0 + j * dy
    let off = if calc.rem(j, 2) == 1 { dx / 2 } else { 0 }
    let cols = int((x1 - x0) / dx)
    for i in range(0, cols) {
      let x = x0 + i * dx + off
      if x < x1 {
        circ(x, y, 2.7, fill: rgb("#b8b8b8"), stroke: rgb("#9a9a9a") + 0.4pt)
      }
    }
  }
}

// 微裂纹尖端（白色楔形开口）
#let crack(x0, y, depth: 22) = {
  ln(((x0, y - depth), (x0 + 44, y - 4), (x0 + 44, y + 4), (x0, y + depth)), close: true,
     fill: white, stroke: black + 1.2pt)
}

// 位错 ⊥ 符号（黑粗）
#let perp(x, y, rot: 0deg, s: 7) = {
  draw.line(P(x, y), P(x + s * calc.sin(rot), y + s * calc.cos(rot)), stroke: black + 2.0pt)
  draw.line(P(x - s * 0.75 * calc.cos(rot), y + s * 0.75 * calc.sin(rot)),
            P(x + s * 0.75 * calc.cos(rot), y - s * 0.75 * calc.sin(rot)), stroke: black + 2.0pt)
}

// 原子尺度面板：(a)(b)(c)
#let atom-panel(x0, x1, label, emitted, text-val, text-x, text-y, extra: 0) = {
  rect(x0, 10, x1, 272, fill: rgb("#e2e2e2"), stroke: black + 1.0pt)
  lattice-bg(x0 + 4, 16, x1 - 4, 268)
  // 晶界暗带（水平，带暗色结构单元）
  rect(x0 + 2, 120, x1 - 2, 132, fill: rgb("#8e8e8e"), stroke: none)
  for k in range(0, int((x1 - x0 - 12) / 9)) {
    ln(((x0 + 8 + k * 9, 126), (x0 + 13 + k * 9, 121), (x0 + 17 + k * 9, 126),
        (x0 + 13 + k * 9, 131)), close: true, fill: rgb("#3e3e3e"), stroke: none)
  }
  // 裂纹开口（自左侧沿晶界）
  let crack-len = 30 + extra * 28
  ln(((x0 + 4, 120), (x0 + 8 + crack-len, 122), (x0 + 16 + crack-len, 132), (x0 + 4, 134)),
     close: true, fill: white, stroke: black + 1.2pt)
  // 裂纹下侧弯曲晶界
  ln(((x0 + 8 + crack-len, 132), (x0 + 30 + crack-len, 156), (x0 + 52 + crack-len, 168), (x0 + 120 + crack-len, 168)),
     stroke: rgb("#444444") + 2.6pt)
  // 晶界上的位错（小菱形）
  for k in range(0, 5) {
    let bx = x0 + 120 + crack-len + k * 38
    if bx < x1 - 20 {
      ln(((bx, 118), (bx + 6, 126), (bx, 134), (bx - 6, 126)), close: true, fill: rgb("#bdbdbd"), stroke: black + 1.0pt)
      perp(bx + 8, 100, rot: 0deg, s: 4.6)
    }
  }
  // 发射出的位错线段（暗粗短线）
  for k in range(0, emitted) {
    let bx = x0 + 58 + crack-len * 0.5 + k * 24
    let by = 180 + k * 6
    draw.line(P(bx - 10, by - 26), P(bx + 10, by + 26), stroke: rgb("#333333") + 3.2pt)
    perp(bx - 20, by + 20, rot: -60deg, s: 5.0)
  }
  // 标签
  rect(x0 + 8, 20, x0 + 42, 44, fill: rgb("#f0f0f0"), stroke: rgb("#aaaaaa") + 0.8pt)
  txt(x0 + 25, 32, label, size: 6.1pt)
  rect(text-x - 20, text-y - 11, text-x + 20, text-y + 11, fill: white, stroke: rgb("#cccccc") + 0.6pt)
  txt(text-x, text-y, text-val, size: 5.8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- (a)(b)(c) ----------
  atom-panel(10, 258, "(a)", 1, "1st", 152, 218, extra: 0)
  atom-panel(266, 506, "(b)", 3, "5th", 402, 222, extra: 1)
  atom-panel(514, 742, "(c)", 4, "9th", 648, 226, extra: 2)

  // ---------- (d) 向错模型 ----------
  rect(752, 10, 1010, 272, fill: rgb("#ebebeb"), stroke: black + 1.0pt)
  txt(760, 22, [(d)], size: 6.6pt)
  // 顶部圆角框：ω3 = ω1 - ω2
  draw.rect(P(800, 26), P(1002, 82), radius: 4pt, fill: rgb("#f4f4f4"), stroke: black + 1.6pt)
  // 实心灰箭头（上）与空心箭头（下）
  draw.line(P(812, 48), P(898, 48), stroke: black + 2.4pt)
  ln(((908, 48), (896, 40), (896, 56)), fill: black, stroke: none)
  draw.line(P(812, 68), P(884, 68), stroke: rgb("#555555") + 2.4pt)
  ln(((894, 68), (882, 59), (882, 77)), fill: white, stroke: black + 1.2pt)
  txt(908, 46, [$omega_3 = omega_1 - omega_2$], size: 6.1pt, anchor: "west")
  // 向下箭头
  arrow((902, 84), (902, 118), stroke: black + 2.0pt, fill: black, head: 11, wing: 4.5)
  // 左右角度文字
  txt(836, 118, [$Sigma$11], size: 4.7pt)
  txt(836, 132, [$theta_11$ = 62.96°], size: 4.7pt)
  txt(960, 116, [$Sigma$73], size: 4.7pt)
  txt(956, 130, [$theta_73$ = 69.97°], size: 4.7pt)
  // 晶界折线（左低右高，在 x=902 处转 3°）
  draw.line(P(752, 164), P(902, 164), stroke: black + 1.8pt)
  draw.line(P(902, 164), P(1010, 156), stroke: black + 1.8pt)
  // ω 文本
  txt(808, 152, [$|omega_1|$ = 7°], size: 5.8pt)
  txt(928, 152, [$omega_2$ = −3°], size: 5.8pt)
  txt(940, 182, [小角度晶界], size: 4.7pt)
  txt(940, 196, [$theta_("L")$ = 10.04°], size: 4.7pt)
  // ω1 向错：灰色小楔形
  ln(((902, 162), (890, 178), (918, 170)), close: true, fill: rgb("#8e8e8e"), stroke: rgb("#555555") + 1.0pt)
  // 下方 |ω2| = 10° 的位错偶极
  txt(830, 224, [$|omega_2|$ = 10°], size: 5.8pt)
  perp(892, 232, rot: 15deg, s: 5.2)
  perp(916, 244, rot: 15deg, s: 5.2)
  arrow((900, 238), (886, 260), stroke: black + 1.6pt, fill: black, head: 9, wing: 3.8)
})
