// =====================================================================
// 图 5.17 —— 从细胞到 DNA 的多组学层次（细胞、细胞核、染色体、核小体、DNA、染色质）
// 原图：fig_5.17.png（1248×924 px）
// 纯 CeTZ 手绘：细胞/细胞核/染色体/核小体/DNA 双螺旋/染色质示意图，
// 以及 Phenomics、Proteomics、Genomics epigenomics、Transcriptomics 仪器图标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 924
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8.5pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 不规则细胞轮廓（带小波瓣）
#let blob(cx, cy, r, n: 48, amp: 0.08, fill: none, stroke: none) = {
  let pts = ()
  for i in range(n) {
    let a = i / n * 360deg
    let rr = r * (1 + amp * calc.sin(7 * a / 1deg) + amp * 0.6 * calc.cos(11 * a / 1deg))
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 染色体（X 形）
#let chromosome(cx, cy, h, color: rgb("#6f5aa8")) = {
  let w = 17
  // 两条染色单体
  for sx in (-1, 1) {
    let pts = (
      P(cx + sx * 22, cy - h / 2),
      P(cx + sx * 8, cy - h / 4),
      P(cx + sx * 11, cy),
      P(cx + sx * 5, cy + h / 4),
      P(cx + sx * 16, cy + h / 2),
    )
    for i in range(pts.len() - 1) {
      draw.line(pts.at(i), pts.at(i + 1), stroke: (paint: color, thickness: 13pt, cap: "round", join: "round"))
    }
  }
  draw.circle(P(cx, cy - 4), radius: 9 * u, fill: rgb("#b3a4d4"), stroke: color)
  draw.circle(P(cx, cy - 4), radius: 5 * u, fill: rgb("#7b68ae"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左上：细胞核 ----------
  draw.circle(P(128, 145), radius: 112 * u, fill: rgb("#eeeaf6"), stroke: rgb("#333333"))
  // 核膜（虚线感弧段）
  for k in range(18) {
    let a1 = k * 20deg
    let a2 = a1 + 15deg
    draw.line(P(128 + 96 * calc.cos(a1), 145 + 96 * calc.sin(a1)), P(128 + 96 * calc.cos(a2), 145 + 96 * calc.sin(a2)), stroke: (paint: rgb("#6b5aa6"), thickness: 4pt))
  }
  // 核仁与染色质
  draw.circle(P(92, 128), radius: 32 * u, fill: rgb("#5d4a96"), stroke: none)
  for k in range(9) {
    let a = k * 40deg
    let x = 128 + 62 * calc.cos(a)
    let y = 145 + 62 * calc.sin(a)
    draw.circle(P(x, y), radius: 18 * u, fill: none, stroke: (paint: rgb("#8e7fbe"), thickness: 1pt))
  }
  // 小方框
  draw.rect(P(156, 80), P(184, 110), fill: none, stroke: rgb("#333333"))
  T(92, 314, [细胞核], size: 9pt)
  // 放大投影带
  draw.line(P(240, 62), P(420, 5), P(420, 190), P(240, 185), close: true, fill: rgb("#dfe7f3"), stroke: none)

  // 虚线（细胞核 → 细胞）
  for (x1, y1, x2, y2) in ((16, 200, 82, 655), (202, 214, 150, 650)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#444444"), thickness: 1.2pt, dash: (3pt, 2pt)))
  }

  // ---------- 左下：细胞 ----------
  blob(128, 742, 98, amp: 0.09, fill: rgb("#c05a9a"), stroke: rgb("#7a2d5e"))
  draw.circle(P(132, 748), radius: 42 * u, fill: rgb("#8e3a70"), stroke: rgb("#5e2048"))
  for k in range(10) {
    let a = k * 36deg
    draw.circle(P(128 + 68 * calc.cos(a), 742 + 68 * calc.sin(a)), radius: 4 * u, fill: rgb("#8e3a70"), stroke: none)
  }
  T(130, 870, [细胞], size: 9pt)

  // ---------- 上中：染色体框 ----------
  draw.rect(P(420, 5), P(615, 195), fill: white, stroke: rgb("#333333"))
  chromosome(482, 100, 150)
  chromosome(560, 100, 150)
  draw.rect(P(548, 120), P(580, 160), fill: none, stroke: rgb("#333333"))
  T(518, 226, [染色体], size: 9pt)

  // 染色体 → 核小体投影带
  draw.line(P(615, 25), P(995, 45), P(995, 228), P(590, 190), close: true, fill: rgb("#e6ecf5"), stroke: none)

  // ---------- 右上：核小体框 ----------
  draw.rect(P(995, 45), P(1235, 228), fill: white, stroke: rgb("#333333"))
  // DNA 双线
  for j in range(2) {
    let yy = 190 + j * 8
    let pts = (P(1000, yy),)
    for i in range(1, 46) {
      pts.push(P(995 + i * 5.4, yy + 8 * calc.sin(i * 40deg)))
    }
    draw.line(..pts, stroke: (paint: rgb("#8b6aa6"), thickness: 2pt))
  }
  // 八个组蛋白球
  for (dx, dy, c) in ((-26, -18, "#6f5aa8"), (0, -26, "#9b8cc4"), (26, -18, "#6f5aa8"), (-28, 10, "#8e7fbe"), (0, 4, "#6f5aa8"), (28, 10, "#9b8cc4"), (-14, 30, "#6f5aa8"), (14, 30, "#8e7fbe")) {
    draw.circle(P(1115 + dx, 128 + dy), radius: 20 * u, fill: rgb(c), stroke: rgb("#4d3c7a"))
  }
  // DNA 绕核小体
  let pts = ()
  for i in range(60) {
    let t = i / 59
    let x = 1010 + t * 210
    let y = 105 + 16 * calc.sin(t * 540deg)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#7b5aa0"), thickness: 2pt))
  draw.rect(P(1052, 200), P(1078, 228), fill: none, stroke: rgb("#333333"))
  T(1115, 270, [核小体], size: 9pt)
  // 放大投影带
  draw.line(P(1062, 228), P(1038, 350), P(1148, 350), P(1078, 228), close: true, fill: rgb("#e6ecf5"), stroke: none)

  // ---------- 右中：DNA 双螺旋 ----------
  draw.rect(P(1045, 350), P(1155, 515), fill: white, stroke: (paint: rgb("#333333"), thickness: 2pt))
  for k in range(2) {
    let ph = if k == 0 { 0deg } else { 180deg }
    let pts = ()
    for i in range(36) {
      let t = i / 35
      pts.push(P(1100 + 34 * calc.sin(t * 720deg + ph), 360 + t * 145))
    }
    draw.line(..pts, stroke: (paint: rgb("#7a2a6a"), thickness: 2.4pt))
  }
  for i in range(0, 9) {
    let y = 372 + i * 16
    draw.line(P(1080, y), P(1120, y), stroke: (paint: rgb("#b06aa0"), thickness: 1pt))
  }
  T(1158, 540, [DNA], size: 9pt)

  // 染色质曲线（DNA 下方粉紫细线）
  let pts = ()
  for i in range(70) {
    let t = i / 69
    pts.push(P(1010 + t * 130 + 12 * calc.sin(t * 1000deg), 540 + 45 * calc.sin(t * 900deg) + t * 60))
  }
  draw.line(..pts, stroke: (paint: rgb("#a04a8c"), thickness: 1.5pt))
  let pts2 = ()
  for i in range(60) {
    let t = i / 59
    pts2.push(P(1025 + t * 120 + 10 * calc.cos(t * 800deg), 610 + 22 * calc.sin(t * 1000deg)))
  }
  draw.line(..pts2, stroke: (paint: rgb("#a04a8c"), thickness: 1.2pt))
  T(1150, 630, [染色质], size: 9pt)

  // 转录箭头（向右下方）与 RNA
  draw.line(P(1090, 650), P(1090, 748), stroke: 6pt)
  draw.line(P(1090, 748), P(1076, 728), stroke: 6pt)
  draw.line(P(1090, 748), P(1104, 728), stroke: 6pt)
  T(1110, 700, [转录], size: 8pt)
  draw.content(P(1124, 700), text(size: 8pt, rotate(90deg, reflow: true)[转录]), anchor: "center")
  // RNA 波浪
  let rna = ()
  for i in range(40) {
    let t = i / 39
    rna.push(P(1000 + t * 140, 790 + 10 * calc.sin(t * 720deg)))
  }
  draw.line(..rna, stroke: (paint: rgb("#b04a9c"), thickness: 2.4pt))
  T(1068, 830, [RNA], size: 9pt)

  // 向左转录箭头
  draw.line(P(900, 785), P(720, 785), stroke: 6pt)
  draw.line(P(720, 785), P(740, 771), stroke: 6pt)
  draw.line(P(720, 785), P(740, 799), stroke: 6pt)
  T(742, 755, [转录], size: 8pt)

  // ---------- Phenomics 仪器 ----------
  T(885, 290, [表型组学], size: 9pt)
  draw.rect(P(815, 350), P(955, 450), fill: rgb("#d8d8d8"), stroke: rgb("#444444"), radius: 4pt)
  draw.rect(P(825, 360), P(920, 420), fill: rgb("#4a4a4a"), stroke: none)
  draw.circle(P(872, 390), radius: 16 * u, fill: rgb("#8fb4d0"), stroke: rgb("#333333"))
  draw.rect(P(920, 360), P(945, 420), fill: rgb("#ececec"), stroke: none)
  draw.rect(P(815, 425), P(955, 450), fill: rgb("#bfbfbf"), stroke: none)

  // ---------- Proteomics 仪器 ----------
  T(468, 560, [蛋白质组学], size: 9pt)
  draw.rect(P(400, 600), P(520, 750), fill: rgb("#e4e4e4"), stroke: rgb("#333333"), radius: 4pt)
  draw.rect(P(412, 615), P(508, 665), fill: rgb("#f7f7f7"), stroke: rgb("#555555"))
  for i in range(7) {
    draw.rect(P(420 + i * 12, 625), P(428 + i * 12, 645), fill: rgb("#7fb2c8"), stroke: none)
  }
  draw.rect(P(420, 660), P(500, 672), fill: rgb("#e8a0a0"), stroke: none)
  draw.rect(P(420, 676), P(500, 690), fill: rgb("#f0d080"), stroke: none)
  draw.rect(P(405, 705), P(515, 745), fill: rgb("#d4d4d4"), stroke: none)
  // 粉色蛋白缠绕
  for k in range(5) {
    let pts = ()
    for i in range(40) {
      let t = i / 39
      pts.push(P(360 + t * 220, 790 + 30 * calc.sin(t * 900deg + k * 12deg)))
    }
    draw.line(..pts, stroke: (paint: rgb("#b85a9a"), thickness: 2pt))
  }

  // ---------- Genomics epigenomics 仪器（中右） ----------
  T(810, 480, [基因组学/表观基因组学], size: 8.5pt)
  draw.rect(P(745, 510), P(895, 630), fill: rgb("#e8e8e8"), stroke: rgb("#333333"), radius: 6pt)
  draw.rect(P(760, 520), P(870, 560), fill: rgb("#fafafa"), stroke: rgb("#777777"))
  draw.rect(P(760, 568), P(820, 615), fill: rgb("#3a7a99"), stroke: rgb("#333333"))
  draw.rect(P(826, 568), P(870, 615), fill: rgb("#c8c8c8"), stroke: rgb("#333333"))
  draw.circle(P(885, 545), radius: 12 * u, fill: rgb("#555555"), stroke: none)
  T(818, 672, [转录组学], size: 8.5pt)
  // 测序仪底部
  draw.line(P(810, 690), P(1000, 750), P(1000, 810), P(850, 820), P(760, 760), close: true, fill: rgb("#e0e0e0"), stroke: rgb("#555555"))
  draw.line(P(790, 720), P(960, 775), P(960, 805), P(830, 800), P(790, 720), fill: rgb("#3a9ab5"), stroke: rgb("#555555"))
})
