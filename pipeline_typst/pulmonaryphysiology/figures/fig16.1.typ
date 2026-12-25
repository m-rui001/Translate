// =====================================================================
// 图 16.1 —— 血红蛋白的基本结构（CeTZ 手绘矢量重绘）
// 原图：figures/fig16.1.png（1500×753 px）
// (a) 血红蛋白四聚体：两条 α 链（棕、鲑红）与两条 β 链（红、橙）多肽链折叠，
//     每条链各含一个血红素（黄橙色圆盘），共 4 个 Fe²⁺。
// (b) 血红素（Heme）的化学结构：原卟啉 IX 骨架 + 中央 Fe。
//     卟啉大环用 typed-smiles（原卟啉 IX 的 SMILES）生成骨架式，Fe 及配位键用 CeTZ 叠加。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1500
#let H = 753
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#ffffff")
#let INK = rgb("#111111")

#let t(x, y, body, size: 9pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}

// 闭合 Catmull-Rom 样条
#let cr-closed(pts, n: 10) = {
  let m = pts.len()
  let out = ()
  for i in range(m) {
    let p0 = pts.at(calc.rem(i + m - 1, m))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, m))
    let p3 = pts.at(calc.rem(i + 2, m))
    for k in range(n) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * s + (2 * a0 - 5 * a1 + 4 * a2 - a3) * s2 + (-a0 + 3 * a1 - 3 * a2 + a3) * s3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out
}
// 一条粗“缎带”多肽链（深色底 + 浅色高光）
#let ribbon(ctrl, col, hi, th: 16pt) = {
  let pts = cr-closed(ctrl, n: 10).map(p => P(p.at(0), p.at(1)))
  draw.line(..pts, stroke: (paint: col, thickness: th, cap: "round", join: "round"), close: true)
  draw.line(..pts, stroke: (paint: hi, thickness: th * 0.28, cap: "round", join: "round"), close: true)
}
// 血红素圆盘（倾斜小椭圆，黄橙盘 + 中央红点）
#let heme-disc(cx, cy, rx: 46, ry: 30, deg: -18) = {
  let th = deg * calc.pi / 180
  let ell(a, b, fill, stroke) = {
    let out = ()
    for i in range(37) {
      let s = 2 * calc.pi * i / 36
      let ex = a * calc.cos(s)
      let ey = b * calc.sin(s)
      out.push(P(cx + ex * calc.cos(th) - ey * calc.sin(th), cy + ex * calc.sin(th) + ey * calc.cos(th)))
    }
    draw.line(..out, fill: fill, stroke: stroke)
  }
  ell(rx, ry, rgb("#f7d572"), 1.5pt + rgb("#c88a2e"))
  ell(rx * 0.55, ry * 0.55, rgb("#f0a04a"), none)
  draw.circle(P(cx + 2, cy), radius: 9 * u, fill: rgb("#c0392b"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ================= (a) 血红蛋白四聚体 =================
  // ---- 四条多肽链（缎带式折叠）----
  // β 链 1（红色，左上）
  ribbon(((335, 320), (365, 210), (470, 175), (560, 230), (500, 320), (420, 280), (470, 420), (590, 400), (620, 300), (690, 360), (600, 470), (380, 450), (300, 380)), rgb("#e8502a"), rgb("#f58a68"))
  // β 链 2（橙色，右上）
  ribbon(((690, 320), (720, 220), (830, 200), (910, 270), (850, 360), (770, 310), (860, 440), (960, 400), (950, 300), (840, 470), (660, 450), (630, 360)), rgb("#e8985a"), rgb("#f5c090"))
  // α 链 1（棕褐色，左下）
  ribbon(((360, 600), (390, 500), (520, 460), (610, 520), (560, 620), (460, 560), (520, 690), (640, 670), (700, 560), (660, 700), (430, 710), (320, 660)), rgb("#7d4a50"), rgb("#a56e74"))
  // α 链 2（鲑红色，右下）
  ribbon(((600, 620), (640, 520), (740, 480), (830, 540), (800, 650), (700, 600), (760, 710), (880, 680), (930, 560), (880, 700), (680, 720), (590, 660)), rgb("#ef8a8a"), rgb("#f7b6b6"))

  // ---- 四个血红素圆盘 ----
  heme-disc(462, 330)
  heme-disc(752, 315)
  heme-disc(470, 560)
  heme-disc(735, 550)

  // ---- (a) 的引线与标注 ----
  t(52, 318, [β 链 1], size: 9pt, anchor: "west")
  draw.line(P(120, 315), P(295, 315), stroke: (paint: INK, thickness: 1.4pt))
  t(958, 300, [β 链 2], size: 9pt, anchor: "west")
  draw.line(P(950, 300), P(815, 300), stroke: (paint: INK, thickness: 1.4pt))
  t(958, 410, [多肽], size: 9pt, anchor: "west")
  t(958, 448, [chain], size: 9pt, anchor: "west")
  draw.line(P(950, 425), P(855, 425), stroke: (paint: INK, thickness: 1.4pt))
  t(958, 548, [Fe#super[2+]], size: 9pt, anchor: "west")
  draw.line(P(950, 548), P(778, 555), stroke: (paint: INK, thickness: 1.4pt))
  t(958, 605, [血红素], size: 9pt, anchor: "west")
  draw.line(P(950, 602), P(782, 580), stroke: (paint: INK, thickness: 1.4pt))
  t(52, 655, [α 链 1], size: 9pt, anchor: "west")
  draw.line(P(128, 652), P(285, 652), stroke: (paint: INK, thickness: 1.4pt))
  t(958, 660, [α 链 2], size: 9pt, anchor: "west")
  draw.line(P(950, 660), P(880, 660), stroke: (paint: INK, thickness: 1.4pt))
  t(625, 742, [(一个)], size: 9pt)


  t(1380, 640, [血红素], size: 9pt, anchor: "west")
  t(1290, 742, [(b)], size: 9pt)
})

// ================= (b) 血红素化学结构（独立 0.6 cm 键长画布，叠加在主画布之上）=================
// 原卟啉 IX（去 Fe 卟啉大环）的 SMILES：
// 四个吡咯环经次甲基桥连成大环，带 4 甲基、2 乙烯基、2 丙酸侧链
#let heme-smiles = "CC1=C(C=C)C2=CC3=NC(=CC4=NC(=CC5=NC(=CC1=N2)C(C)=C5CCC(=O)O)C(C)=C4C=C)C(CCC(=O)O)=C3C"
#place(top + left, context canvas(length: 0.35cm, {
  // 透明满页底板，使画布包围盒与整页一致（保证坐标与本色板对齐）
  draw.rect((0, -20.1), (40, 0), fill: none, stroke: none)
  // 键长单位 0.6 cm；origin 使大环落在右半版面 (px 880–1450, y 10–700)
  smiles-cetz(
    heme-smiles,
    origin: (32.76, -13.26),
    color: false, font: "Arial", font-size: 8.5pt, bond-stroke: 1.1pt,
  )
  // 大环空腔中心（画布单位）：origin + (4.4, 4.1)
  let fx = 33.7
  let fy = -9.4
  // 配位键：左上、右下为实线；左下、右上为虚线（示意 Fe 与四个 N 的配位）
  draw.line((fx - 0.85, fy - 1.0), (fx - 1.4, fy - 1.7), stroke: (paint: INK, thickness: 1.1pt))
  draw.line((fx + 0.85, fy + 1.0), (fx + 1.4, fy + 1.7), stroke: (paint: INK, thickness: 1.1pt))
  draw.line((fx - 0.85, fy + 1.0), (fx - 1.4, fy + 1.7), stroke: (paint: INK, thickness: 1.1pt, dash: (2.5pt, 2.5pt)))
  draw.line((fx + 0.85, fy - 1.0), (fx + 1.4, fy - 1.7), stroke: (paint: INK, thickness: 1.1pt, dash: (2.5pt, 2.5pt)))
  draw.content((fx, fy), anchor: "center", text(font: "Arial", size: 8.5pt, fill: INK)[Fe])
}))
