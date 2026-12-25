// =====================================================================
// 图 12.7 —— 200℃ 时效硬化曲线与四种镁合金的显微组织
// 原图:figures/fig_12_7.png(961×590)
// (a) 维氏硬度随时效时间(0.0001～1000 h,对数轴)的变化:
//     Al-Mg-Si、Mg-6.2Zn、Mg-10Sn、Mg-0.5Ca、Mg-6.0Gd;
// (b) Mg-6.2Zn、Mg-10Sn、Mg-0.5Ca、Mg-6.0Gd 的 TEM/SEM 像(矢量近似)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 961
#let H = 590
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

#let blue = rgb("#3b45a8")

// 小标记：菱形、三角、方块
#let dia(x, y, s: 4.2, fill: black, stroke: none) = ln(((x, y - s), (x + s, y), (x, y + s), (x - s, y)), close: true, fill: fill, stroke: stroke)
#let tri(x, y, s: 4.4, fill: black) = ln(((x, y - s), (x + s * 0.9, y + s * 0.8), (x - s * 0.9, y + s * 0.8)), close: true, fill: fill, stroke: none)

// 折线 + 点标记
#let curve(pts, mark: "circle", fill: black, stroke: black + 1.3pt, osize: 3.6) = {
  for i in range(0, pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke)
  }
  for p in pts {
    let (px, py) = (p.at(0), p.at(1))
    if mark == "circle" {
      circ(px, py, osize, fill: fill, stroke: stroke)
    } else if mark == "square" {
      rect(px - osize, py - osize, px + osize, py + osize, fill: fill, stroke: stroke)
    } else if mark == "diamond" {
      dia(px, py, s: osize + 1.0, fill: fill, stroke: stroke)
    } else if mark == "tri" {
      tri(px, py, s: osize + 1.2, fill: fill)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== (a) 时效硬化曲线 =====================
  txt(10, 18, [(a)], size: 8.2pt)
  let x0 = 95
  let x1 = 350
  let y0 = 37
  let y1 = 514
  let X(t) = x0 + (calc.log(t, base: 10) + 4) / 7 * (x1 - x0)
  let Y(v) = y1 - (v - 40) / 70 * (y1 - y0)

  rect(x0, y0, x1, y1, fill: none, stroke: black + 1.4pt)
  // x 轴对数刻度
  for (t, lab) in ((1e-4, "0.0001"), (1e-2, "0.01"), (1.0, "1"), (100.0, "100")) {
    let xx = X(t)
    draw.line(P(xx, y1), P(xx, y1 - 8), stroke: black + 1.2pt)
    draw.line(P(xx, y0), P(xx, y0 + 8), stroke: black + 1.2pt)
    txt(xx, y1 + 22, lab, size: 6.3pt)
  }
  // 次刻度
  for k in range(0, 8) {
    let base = calc.pow(10, k - 4)
    for d in range(2, 10) {
      let t = d * base
      if t <= 1000 {
        draw.line(P(X(t), y1), P(X(t), y1 - 5), stroke: black + 0.9pt)
        draw.line(P(X(t), y0), P(X(t), y0 + 5), stroke: black + 0.9pt)
      }
    }
  }
  // y 轴 40..110
  for k in range(0, 15) {
    let v = 40 + k * 5
    let yy = Y(v)
    draw.line(P(x0, yy), P(x0 + 8, yy), stroke: black + 1.1pt)
    draw.line(P(x1, yy), P(x1 - 8, yy), stroke: black + 1.1pt)
    if calc.rem(k, 2) == 0 {
      txt(x0 - 8, yy, str(v), size: 6.3pt, anchor: "east")
    }
  }
  txt((x0 + x1) / 2, y1 + 56, [时效时间（h）], size: 7.2pt)
  txt(30, (y0 + y1) / 2, [维氏硬度（VHN）], size: 7.2pt, rot: -90deg)
  txt(116, 62, [200°C], size: 6.3pt)

  // Al-Mg-Si（蓝色空心圆）
  let al = ((3e-4, 48), (4e-3, 49), (2e-2, 51), (3e-2, 54), (5e-2, 57.5), (6e-2, 58.5),
            (8e-2, 59), (1e-1, 59.3), (1.5e-1, 59.8), (3e-1, 63), (8e-1, 63.5), (1.2, 76.5),
            (2, 87), (10, 95), (20, 98), (40, 102), (50, 103.5), (65, 104.5), (80, 104.5),
            (100, 100), (115, 97), (130, 88), (150, 74.5), (175, 67), (200, 63))
  curve(al.map(p => (X(p.at(0)), Y(p.at(1)))), mark: "circle", fill: white,
        stroke: blue + 1.3pt, osize: 3.6)
  txt(355, 72, [Al-Mg-Si], size: 6.1pt, anchor: "west", fill: blue)

  // Mg-6.2Zn（黑实心方块）
  let z6 = ((3e-4, 46.5), (0.5, 49), (1, 50), (2, 51.5), (5, 53), (10, 55), (16, 60),
            (20, 62), (30, 64), (40, 65.5), (50, 66), (60, 66.5), (70, 67.5), (80, 67),
            (90, 66.5), (100, 66), (120, 65), (150, 64), (180, 63), (200, 62), (220, 62.5))
  curve(z6.map(p => (X(p.at(0)), Y(p.at(1)))), mark: "square", fill: black, stroke: black + 1.3pt, osize: 3.4)
  txt(355, 344, [Mg-6.2Zn], size: 6.1pt, anchor: "west")

  // Mg-10Sn（黑实心小方块）
  let sn = ((3e-4, 44), (0.5, 45.5), (1, 46), (5, 47), (8, 48.5), (16, 50), (20, 52),
            (30, 55), (35, 56.5), (40, 60), (45, 62), (50, 61.5), (55, 59.5), (60, 57),
            (70, 55), (80, 50.5))
  curve(sn.map(p => (X(p.at(0)), Y(p.at(1)))), mark: "square", fill: black, stroke: black + 1.2pt, osize: 2.8)
  txt(355, 393, [Mg-10Sn], size: 6.1pt, anchor: "west")

  // Mg-0.5Ca（黑实心菱形）
  let ca = ((3e-4, 47.5), (0.1, 47), (0.5, 47.5), (1, 48), (3, 49.5), (10, 50), (20, 51),
            (30, 51.5), (40, 54), (45, 54.5), (50, 52.5), (60, 49), (70, 47.5), (80, 46.5),
            (90, 47.5), (100, 48.5), (120, 49.5), (150, 51), (180, 52.5), (210, 53), (230, 53.5))
  curve(ca.map(p => (X(p.at(0)), Y(p.at(1)))), mark: "diamond", fill: black, stroke: black + 1.2pt, osize: 3.2)
  txt(355, 457, [Mg-0.5Ca], size: 6.1pt, anchor: "west")

  // Mg-6.0Gd（黑实心上三角）
  let gd = ((3e-4, 43.5), (1, 44), (5, 44), (10, 43.5), (20, 43.5), (30, 43.5), (40, 43),
            (50, 43), (60, 43.5), (70, 44), (80, 44.5), (90, 45), (100, 45.5), (120, 46),
            (150, 46.5), (200, 47))
  curve(gd.map(p => (X(p.at(0)), Y(p.at(1)))), mark: "tri", fill: black, stroke: black + 1.2pt, osize: 3.4)
  txt(355, 510, [Mg-6.0Gd], size: 6.1pt, anchor: "west")

  // ===================== (b) 显微组织 =====================
  txt(444, 16, [(b)], size: 8.2pt)

  // ---- Mg-6.2Zn (wt.%) : 斜向板条 + 选区衍射 ----
  txt(510, 26, [Mg-6.2Zn (wt.%)], size: 7.7pt)
  rect(450, 34, 676, 292, fill: rgb("#b8b8b8"), stroke: rgb("#888888") + 0.8pt)
  for k in range(0, 22) {
    let xa = 448 + k * 13
    let gv = if calc.rem(k, 2) == 0 { 90 } else { 150 }
    draw.line(P(xa, 292), P(xa + 95, 34), stroke: rgb(gv, gv, gv) + 2.2pt)
  }
  for k in range(0, 10) {
    let xa = 470 + k * 22
    draw.line(P(xa, 292), P(xa + 95, 34), stroke: rgb("#dddddd") + 1.1pt)
  }
  // 析出相黑色短棒（两组取向）
  for (x, y) in ((498, 196), (520, 172), (542, 146), (566, 120), (588, 96)) {
    draw.line(P(x, y), P(x + 24, y + 20), stroke: black + 3.0pt)
  }
  for (x, y) in ((556, 190), (580, 166), (604, 142), (628, 118)) {
    draw.line(P(x, y), P(x + 26, y - 14), stroke: black + 2.8pt)
  }
  for (x, y) in ((560, 190), (584, 166), (608, 142), (632, 118)) {
    draw.line(P(x, y), P(x + 26, y - 14), stroke: black + 2.2pt)
  }
  // 衍射斑点插图
  rect(610, 38, 672, 96, fill: rgb("#0c0c0c"), stroke: white + 1.0pt)
  for j in range(0, 5) {
    for i in range(0, 5) {
      let px = 624 + i * 10
      let py = 50 + j * 10
      let b = if calc.rem(i + j, 2) == 0 { 255 } else { 130 }
      circ(px, py, 1.9, fill: rgb(b, b, b), stroke: none)
    }
  }
  draw.line(P(618, 62), P(662, 40), stroke: white + 0.7pt, dash: (2pt, 1.5pt))
  draw.line(P(626, 50), P(664, 86), stroke: white + 0.7pt, dash: (2pt, 1.5pt))
  txt(652, 282, [300nm], size: 4.7pt, weight: "bold")
  draw.line(P(616, 276), P(670, 276), stroke: black + 1.2pt)

  // ---- Mg-10Sn : 水平分段板条组织 ----
  txt(710, 26, [Mg-10Sn], size: 7.7pt)
  rect(710, 34, 955, 292, fill: rgb("#c2c2c2"), stroke: rgb("#888888") + 0.8pt)
  for k in range(0, 18) {
    let y = 42 + k * 14
    let xa = 714 + (calc.rem(k, 3)) * 14
    let xb = 950 - (calc.rem(k, 4)) * 22
    draw.line(P(xa, y), P(xb, y), stroke: rgb("#6e6e6e") + 2.6pt)
    draw.line(P(xa + 10, y + 2), P(xb - 20, y + 2), stroke: rgb("#e4e4e4") + 1.0pt)
    // 短小黑色析出线段
    for m in range(0, 4) {
      let px = xa + 30 + m * 52 + (calc.rem(k, 5)) * 6
      if px < xb - 20 {
        draw.line(P(px, y - 1), P(px + 22, y - 4), stroke: black + 2.0pt)
      }
    }
  }
  // 衍射插图（暗背景亮点阵）
  rect(714, 38, 774, 92, fill: rgb("#161616"), stroke: white + 1.0pt)
  for j in range(0, 5) {
    for i in range(0, 5) {
      circ(722 + i * 10, 50 + j * 9, 1.7, fill: rgb("#dddddd"), stroke: none)
    }
  }
  txt(930, 280, [1μm], size: 5.5pt)
  draw.line(P(892, 270), P(952, 270), stroke: black + 1.4pt)
  draw.line(P(892, 266), P(892, 274), stroke: black + 1.4pt)
  draw.line(P(952, 266), P(952, 274), stroke: black + 1.4pt)

  // ---- Mg-0.5Ca : 弥散暗色颗粒 + 衍射 ----
  txt(470, 322, [Mg-0.5Ca], size: 7.7pt)
  rect(450, 334, 676, 578, fill: rgb("#a8a8a8"), stroke: rgb("#888888") + 0.8pt)
  for (x, y, rx, ry) in ((486, 380, 14, 10), (520, 410, 12, 9), (556, 372, 15, 11), (592, 420, 13, 10),
                         (628, 388, 12, 9), (476, 452, 13, 9), (514, 486, 15, 11), (552, 456, 12, 10),
                         (588, 500, 14, 10), (628, 468, 13, 9), (492, 532, 12, 9), (540, 540, 14, 10),
                         (600, 548, 12, 8), (652, 530, 11, 8), (636, 434, 15, 10), (470, 408, 10, 8)) {
    ell(x, y, rx, ry, fill: rgb("#3a3a3a"), stroke: rgb("#222222") + 0.8pt)
    ell(x - rx * 0.25, y - ry * 0.25, rx * 0.45, ry * 0.45, fill: rgb("#6a6a6a"), stroke: none)
  }
  // 衍射插图
  rect(560, 342, 668, 432, fill: rgb("#121212"), stroke: white + 1.0pt)
  for j in range(0, 7) {
    for i in range(0, 7) {
      let px = 588 + i * 9
      let py = 356 + j * 10
      let b = if calc.rem(i + j, 2) == 0 { 255 } else { 170 }
      circ(px, py, 1.7, fill: rgb(b, b, b), stroke: none)
    }
  }
  txt(640, 440, [0 2 1], size: 4.4pt)
  txt(586, 458, [0 2 2], size: 4.4pt)
  draw.line(P(608, 468), P(640, 448), stroke: white + 0.8pt)
  draw.line(P(652, 430), P(668, 400), stroke: white + 0.8pt)
  txt(640, 566, [500nm], size: 5.5pt)
  draw.line(P(556, 560), P(672, 560), stroke: black + 1.4pt)

  // ---- Mg-6.0Gd : 细密暗色组织 ----
  txt(712, 322, [Mg-6.0Gd], size: 7.7pt)
  rect(710, 334, 955, 578, fill: rgb("#b0b0b0"), stroke: rgb("#888888") + 0.8pt)
  // 上部较亮基体、下部细密暗色团簇
  rect(710, 334, 955, 385, fill: rgb("#bebebe"), stroke: none)
  for k in range(0, 90) {
    let px = 718 + calc.rem(k * 37, 228)
    let py = 390 + calc.rem(k * 53, 180)
    let r = 6 + calc.rem(k * 7, 9)
    let fv = if calc.rem(k, 3) == 0 { 60 } else { 92 }
    ell(px, py, r, r * 0.8, fill: rgb(fv, fv, fv), stroke: none)
  }
  for k in range(0, 30) {
    let px = 716 + calc.rem(k * 29, 220)
    let py = 340 + calc.rem(k * 17, 45)
    ell(px, py, 5, 3.5, fill: rgb("#8a8a8a"), stroke: none)
  }
  txt(730, 568, [200nm], size: 5.5pt, fill: white)
})
