// =====================================================================
// 图 3.2 —— 临界分切应力 τ 与位错源特征长度 S 的关系（位错形核/开动机制）
// 原图：figures/fig_3_2.png（825×583）
// 灰带：均质形核（理想强度）；方块 τ_IS；三角 τ_GB；圆点 τ_FR；
// 实线为 τ_c = (μb/2πL)[log(L/r0)+1.64]。三个插图依次为均质环、晶界源、
// Frank–Read 源（对应源尺寸 S=b、h、L）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 825
#let H = 583
#let wcm = 13.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

#let X(e) = 70 + calc.log(e / 0.1) / calc.log(10) / 3 * 725
#let Y(s) = 512 - s / 4 * 490

#let c-gray = rgb("#8a8a8a")
#let c-ink = rgb("#222222")

// 位错环（小点组成的环）
#let dot-ring(cx, cy, rx, ry, tilt: 0deg, col: rgb("#4a4a4a"), n: 42, r: 2.0, thick: 3) = {
  for k in range(0, thick) {
    let a = rx - k * 3
    let b = ry - k * 2
    for i in range(0, n) {
      let ang = 2 * 3.1416 * i / n
      let px = a * calc.cos(ang)
      let py = b * calc.sin(ang)
      let x = cx + px * calc.cos(tilt) - py * calc.sin(tilt)
      let y = cy + px * calc.sin(tilt) + py * calc.cos(tilt)
      circ(x, y, r, fill: col, stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 均质形核灰色带 ----------
  rect(70, 22, 795, 78, fill: rgb("#d0d0d0"), stroke: none)
  txt(260, 48, [均匀形核（理想强度）], size: 6.6pt, weight: "bold")
  // 坐标框
  rect(70, 22, 795, 512, fill: none, stroke: black + 1.3pt)

  // 纵轴刻度
  for (k, lab) in ((0, "0.0"), (1, "0.5"), (2, "1.0"), (3, "1.5"), (4, "2.0"), (5, "2.5"),
                   (6, "3.0"), (7, "3.5"), (8, "4.0")) {
    let yy = Y(k * 0.5)
    draw.line(P(70, yy), P(78, yy), stroke: black + 1.0pt)
    draw.line(P(795, yy), P(787, yy), stroke: black + 1.0pt)
    txt(64, yy, lab, size: 5.8pt, anchor: "east")
  }
  // 横轴对数刻度
  for (k, lab) in ((0, "0.1"), (1, "1"), (2, "10"), (3, "100")) {
    let xx = X(calc.pow(10, k - 1))
    draw.line(P(xx, 512), P(xx, 503), stroke: black + 1.0pt)
    draw.line(P(xx, 22), P(xx, 30), stroke: black + 1.0pt)
    txt(xx, 531, lab, size: 5.8pt)
  }
  for k in range(0, 3) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let xx = X(m * calc.pow(10, k - 1))
      draw.line(P(xx, 512), P(xx, 507), stroke: black + 0.8pt)
    }
  }
  // 轴标题
  txt(432, 566, [位错源特征长度，$S$ / nm], size: 6.6pt)
  txt(32, 267, [临界切应力，$tau$ / GPa], size: 6.6pt, rot: -90deg)

  // ---------- 理论曲线（τ_c 公式） ----------
  let fit = ((1.05, 2.55), (1.2, 2.2), (1.4, 1.93), (1.7, 1.70), (2.1, 1.50), (2.6, 1.33),
             (3.2, 1.18), (4.0, 1.03), (5.0, 0.91), (6.5, 0.80), (8.0, 0.72), (10.0, 0.65),
             (14.0, 0.57), (20.0, 0.50), (30.0, 0.448), (50.0, 0.396), (100.0, 0.345))
  draw.line(..fit.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: black + 1.5pt)

  // ---------- 数据点 ----------
  // τ_IS：方块
  rect(X(0.16) - 7, Y(3.72) - 7, X(0.16) + 7, Y(3.72) + 7, fill: rgb("#4a4a4a"), stroke: none)
  // τ_GB：三角
  for p in ((0.42, 2.25), (0.42, 1.95), (0.60, 2.25), (0.95, 1.75), (1.15, 1.35), (1.30, 1.42),
            (1.60, 1.18), (2.10, 1.05), (2.10, 1.35)) {
    let cx = X(p.at(0))
    let cy = Y(p.at(1))
    ln(((cx, cy - 8), (cx - 8, cy + 7), (cx + 8, cy + 7)), close: true, fill: rgb("#8f8f8f"), stroke: none)
  }
  // τ_FR：圆点
  for p in ((4.2, 1.35), (4.5, 1.30), (4.8, 1.25), (5.2, 1.18), (5.6, 1.10), (6.0, 1.05),
            (6.4, 0.98), (7.2, 0.88), (8.5, 0.82), (9.5, 0.78), (10.5, 0.74), (11.5, 0.72),
            (13.0, 0.70), (14.0, 0.68)) {
    circ(X(p.at(0)), Y(p.at(1)), 6.2, fill: rgb("#8f8f8f"), stroke: none)
  }

  // ---------- 图例 ----------
  rect(105, 405, 362, 492, fill: white, stroke: black + 1.0pt)
  rect(160, 416, 170, 426, fill: rgb("#4a4a4a"), stroke: none)
  txt(178, 421, [$tau^"IS"$], size: 5.8pt, anchor: "west")
  ln(((165, 434), (158, 447), (172, 447)), close: true, fill: rgb("#8f8f8f"), stroke: none)
  txt(178, 444, [$tau^"GB"$], size: 5.8pt, anchor: "west")
  circ(165, 463, 6.0, fill: rgb("#8f8f8f"), stroke: none)
  txt(178, 464, [$tau^"FR"$], size: 5.8pt, anchor: "west")
  draw.line(P(158, 483), P(176, 483), stroke: black + 1.5pt)
  txt(180, 484, [$tau_c = (mu b)/(2 pi L)[log(L\/r_0)+1.64]$], size: 5.2pt, anchor: "west")

  // ---------- 插图 1：均质形核环 S(=b) ----------
  dot-ring(185, 140, 42, 20, tilt: -12deg, n: 56, r: 2.1, thick: 4)
  dot-ring(190, 140, 16, 8, tilt: -12deg, n: 26, r: 1.8, thick: 2)
  arrow((176, 185), (160, 158), stroke: black + 1.4pt, fill: black, head: 9, wing: 4)
  arrow((192, 185), (205, 160), stroke: black + 1.4pt, fill: black, head: 9, wing: 4)
  txt(184, 199, [$S$ (=b)], size: 5.8pt)

  // ---------- 插图 2：晶界源 S(=h) ----------
  draw.rect(P(330, 118), P(616, 292), radius: 2pt, fill: none, stroke: (paint: c-gray, thickness: 1.3pt, dash: "dashed"))
  txt(462, 96, [晶界], size: 6.6pt)
  // 晶界带
  draw.line(P(340, 192), P(606, 186), stroke: rgb("#8a8a8a") + 5pt)
  draw.line(P(342, 196), P(604, 190), stroke: rgb("#c8c8c8") + 1.2pt)
  // 沿晶界的 6 个位错源/弓出段（深色梭形）
  for (cx, cy, rx, ry, tilt) in (
    (362, 176, 20, 8, -58deg), (390, 172, 18, 8, 55deg), (430, 182, 22, 9, -55deg),
    (468, 180, 22, 9, 58deg), (508, 188, 22, 9, -55deg), (552, 186, 22, 9, 55deg),
    (590, 196, 18, 8, -55deg),
  ) {
    dot-ring(cx, cy, rx, ry, tilt: tilt, col: rgb("#333333"), n: 26, r: 1.6, thick: 2)
  }
  // S(=h) 双箭头
  draw.line(P(435, 248), P(482, 248), stroke: black + 1.5pt)
  ln(((435, 248), (445, 243), (445, 253)), fill: black, stroke: none)
  ln(((482, 248), (472, 243), (472, 253)), fill: black, stroke: none)
  draw.line(P(435, 238), P(435, 258), stroke: black + 1.0pt)
  draw.line(P(482, 238), P(482, 258), stroke: black + 1.0pt)
  txt(460, 270, [$S$ (=h)], size: 5.8pt)

  // ---------- 插图 3：Frank–Read 源 S(=L) ----------
  txt(668, 318, [Frank–Read 位错源], size: 6.6pt)
  dot-ring(600, 392, 108, 48, tilt: -10deg, col: rgb("#444444"), n: 110, r: 2.1, thick: 4)
  // 缩放/捏合的内部小环
  dot-ring(590, 386, 34, 15, tilt: -18deg, col: rgb("#333333"), n: 36, r: 1.9, thick: 2)
  // S(=L) 尺寸线
  draw.line(P(660, 360), P(660, 430), stroke: black + 1.5pt)
  ln(((660, 360), (655, 370), (665, 370)), fill: black, stroke: none)
  ln(((660, 430), (655, 420), (665, 420)), fill: black, stroke: none)
  draw.line(P(650, 360), P(670, 360), stroke: black + 1.0pt)
  draw.line(P(650, 430), P(670, 430), stroke: black + 1.0pt)
  txt(686, 396, [$S$ (=L)], size: 5.8pt)
})
