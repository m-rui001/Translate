// =====================================================================
// 图 6.24 —— 放射免疫治疗（Radioimmunotherapy）的靶向载体与肿瘤靶点
// 原图：fig_6.24.png（1248×811 px）
// 纯 CeTZ 手绘：中央肿瘤团与肿瘤血管树；左上 Targeting vectors
// （抗体/纳米抗体/双体/亲和体/微型抗体）；右上 Tumour cell 放大框
// （PSMA、CEA、B7-H3、CAIX、CD45）；右侧成纤维细胞（FAPα）与 T 细胞
// （CD4/CD8）；右下 B-cell 与 AML 靶点框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 811
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8.5pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// Y 形抗体（紫蓝）
#let antibody(cx, cy, color: rgb("#6a6aa8"), s: 1) = {
  draw.line(P(cx, cy + 22 * s), P(cx, cy), stroke: (paint: color, thickness: 5pt * s))
  draw.line(P(cx, cy), P(cx - 18 * s, cy - 20 * s), stroke: (paint: color, thickness: 5pt * s))
  draw.line(P(cx, cy), P(cx + 18 * s, cy - 20 * s), stroke: (paint: color, thickness: 5pt * s))
  draw.line(P(cx, cy + 4 * s), P(cx - 26 * s, cy - 14 * s), stroke: (paint: color.lighten(15%), thickness: 3.5pt * s))
  draw.line(P(cx, cy + 4 * s), P(cx + 26 * s, cy - 14 * s), stroke: (paint: color.lighten(15%), thickness: 3.5pt * s))
}

// 靶点小图标（菱形 + 柄）
#let receptor(cx, cy, color, label, lx: 0, ly: -30) = {
  draw.line(P(cx, cy + 32), P(cx, cy + 12), stroke: (paint: color.darken(20%), thickness: 4pt))
  draw.line(P(cx - 11, cy), P(cx, cy - 12), P(cx + 12, cy), P(cx, cy + 14), close: true, fill: color, stroke: color.darken(20%))
  T(lx + cx, cy + ly, label, size: 8.5pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：Targeting vectors =================
  draw.rect(P(14, 10), P(452, 350), fill: rgb("#f2f2f2"), stroke: (paint: rgb("#7a8ab0"), thickness: 1.6pt))
  T(232, 40, [靶向载体], size: 12pt)
  antibody(120, 110, s: 1.0)
  T(120, 166, [抗体], size: 10pt)
  // Nanobodies（小椭圆）
  for k in range(2) {
    let pts = ()
    for i in range(16) {
      let a = i / 16 * 360deg
      pts.push(P(300 + k * 18 + 30 * calc.cos(a), 104 + k * 12 + 12 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#6a6aa8"), stroke: none)
  }
  T(316, 150, [纳米抗体], size: 10pt)
  // Diabodies（双椭圆）
  for (dx, dy) in ((0, -12), (20, 14)) {
    let pts = ()
    for i in range(16) {
      let a = i / 16 * 360deg
      pts.push(P(424 + dx + 26 * calc.cos(a), 96 + dy + 12 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#6a6aa8"), stroke: none)
  }
  T(438, 150, [双体], size: 10pt)
  // Affibodies（三螺旋束）
  for k in range(3) {
    let pts = ()
    for i in range(20) {
      let t = i / 19
      pts.push(P(86 + t * 120, 250 + k * 14 + 7 * calc.sin(t * 900deg)))
    }
    draw.line(..pts, stroke: (paint: rgb("#7a6ab0").lighten(k * 15%), thickness: 6pt))
  }
  T(140, 320, [亲和体], size: 10pt)
  // Minibodies
  for (dx, dy) in ((-18, -16), (14, -6), (-12, 16), (16, 10)) {
    let pts = ()
    for i in range(16) {
      let a = i / 16 * 360deg
      pts.push(P(326 + dx + 26 * calc.cos(a), 260 + dy + 14 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#6a6aa8"), stroke: rgb("#4a4a88"))
  }
  draw.line(P(322, 282), P(334, 310), stroke: (paint: rgb("#6a6aa8"), thickness: 4pt))
  T(326, 334, [微型抗体], size: 10pt)
  // 弧形箭头从框到肿瘤
  let apts = ()
  for i in range(20) {
    let t = i / 19
    apts.push((150 + t * 240, 360 + 100 * t + 40 * calc.sin(t * 180deg)))
  }
  for i in range(apts.len() - 1) {
    draw.line(P(apts.at(i).at(0), apts.at(i).at(1)), P(apts.at(i + 1).at(0), apts.at(i + 1).at(1)), stroke: (paint: rgb("#8a9aa8"), thickness: 1.6pt))
  }
  draw.line(P(390, 486), P(374, 478), stroke: 1.6pt)
  draw.line(P(390, 486), P(388, 468), stroke: 1.6pt)
  T(300, 424, [放射免疫治疗], size: 11.5pt, weight: "bold")
  T(300, 448, [靶点], size: 11.5pt, weight: "bold")

  // ================= 中央：肿瘤团与血管 =================
  // 肿瘤团（粉橙色不规则）
  let tp = ()
  for i in range(44) {
    let a = i / 44 * 360deg
    let rr = 152 * (1 + 0.07 * calc.sin(5 * a) + 0.04 * calc.cos(9 * a))
    tp.push(P(650 + rr * calc.cos(a), 352 + rr * 0.92 * calc.sin(a)))
  }
  draw.line(..tp, close: true, fill: rgb("#f2b0a8"), stroke: rgb("#d98a8a"))
  // 内部细胞纹理
  for k in range(12) {
    let a = k * 30deg
    draw.circle(P(650 + 92 * calc.cos(a), 352 + 86 * calc.sin(a)), radius: 28 * u, fill: rgb("#ee9a94").transparentize(45%), stroke: rgb("#e08a84"))
  }
  // 中心核心
  draw.circle(P(650, 352), radius: 68 * u, fill: rgb("#7a5a6a"), stroke: rgb("#5a3a4a"))
  draw.circle(P(636, 340), radius: 38 * u, fill: rgb("#8f6a78"), stroke: none)
  // 肿瘤血管（暗红色分支）
  let vpts = ((300, 700), (330, 640), (300, 570), (360, 510), (420, 540), (470, 500), (500, 440), (470, 390), (520, 400), (560, 460), (540, 520), (600, 540), (660, 520))
  for i in range(vpts.len() - 1) {
    let (x1, y1) = vpts.at(i)
    let (x2, y2) = vpts.at(i + 1)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#a8343a"), thickness: 11pt, cap: "round", join: "round"))
  }
  // 肿瘤表面血管网
  for k in range(10) {
    let a = k * 36deg
    let pts = ()
    for i in range(8) {
      let t = i / 7
      let rr = 156 + 8 * calc.sin(t * 500deg)
      pts.push(P(650 + rr * calc.cos(a + t * 0.3rad), 352 + rr * 0.92 * calc.sin(a + t * 0.3rad)))
    }
    draw.line(..pts, stroke: (paint: rgb("#a8343a"), thickness: 3.5pt))
  }
  // 底部主血管
  draw.rect(P(300, 680), P(800, 740), fill: rgb("#b83a42"), stroke: rgb("#8a2a32"), radius: 8pt)
  draw.circle(P(798, 710), radius: 30 * u, fill: rgb("#7a2228"), stroke: rgb("#4a1218"))
  // 主干连接
  draw.line(P(540, 680), P(540, 620), P(500, 560), stroke: (paint: rgb("#a8343a"), thickness: 11pt))

  // ================= 右上：Tumour cell 放大框 =================
  draw.rect(P(856, 10), P(1236, 280), fill: rgb("#f2f2f2"), stroke: (paint: rgb("#7a8ab0"), thickness: 1.6pt))
  T(1046, 36, [肿瘤细胞], size: 12pt)
  // 细胞膜大块（粉红）与核
  draw.rect(P(870, 190), P(1222, 266), fill: rgb("#f2b8b8"), stroke: rgb("#d08a8a"), radius: 20pt)
  draw.circle(P(1092, 284), radius: 38 * u, fill: rgb("#e09a9a"), stroke: rgb("#c07a7a"))
  // 五个受体
  receptor(910, 152, rgb("#6a9ac8"), [PSMA])
  receptor(1000, 126, rgb("#7ab85a"), [CEA])
  receptor(1078, 122, rgb("#e09a3a"), [B7-H3])
  receptor(1156, 140, rgb("#9a7ac8"), [CAIX])
  receptor(1208, 162, rgb("#e06a6a"), [CD45], lx: -26)
  // 虚线放大线（肿瘤→框）
  for i in range(8) {
    draw.line(P(720 + i * 14, 220 + i * 4), P(742 + i * 14, 204 + i * 4), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
    draw.line(P(720 + i * 14, 486 + i * 4), P(742 + i * 14, 506 + i * 4), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  }
  draw.line(P(800, 230), P(856, 170), stroke: (paint: rgb("#555555"), thickness: 1.4pt, dash: (3pt, 3pt)))
  draw.line(P(800, 460), P(856, 500), stroke: (paint: rgb("#555555"), thickness: 1.4pt, dash: (3pt, 3pt)))

  // ================= 右侧：Fibroblast 与 T 细胞 =================
  // 成纤维细胞（绿色梭形）
  let fb = (P(860, 360), P(906, 332), P(940, 344), P(906, 364), P(880, 386))
  draw.line(..fb, close: true, fill: rgb("#8ac86a"), stroke: rgb("#4a8a3a"))
  draw.circle(P(898, 354), radius: 7 * u, fill: rgb("#3a6a2a"), stroke: none)
  T(950, 332, [成纤维细胞], size: 11pt)
  // FAPα 小方块
  draw.rect(P(886, 392), P(904, 408), fill: rgb("#d97a4a"), stroke: rgb("#a85a2a"))
  T(918, 400, [FAPα], size: 9.5pt, anchor: "west")
  // T 细胞（两个黄色圆）
  for (cy, lab) in ((470, "CD4"), (580, "CD8")) {
    draw.circle(P(888, cy), radius: 48 * u, fill: rgb("#f2d68a"), stroke: rgb("#c09a3a"))
    draw.circle(P(886, cy), radius: 26 * u, fill: rgb("#e2b85a"), stroke: rgb("#b88a2a"))
    draw.circle(P(952, cy - 6), radius: 10 * u, fill: (if lab == "CD4" { rgb("#c84a9a") } else { rgb("#e07a4a") }), stroke: none)
    T(972, cy - 6, [lab], size: 10pt, anchor: "west")
  }
  T(988, 520, [T 细胞], size: 12pt)

  // ================= 右下：B-cell / AML 框 =================
  draw.rect(P(856, 612), P(1236, 802), fill: rgb("#f2f2f2"), stroke: (paint: rgb("#7a8ab0"), thickness: 1.6pt))
  // 虚线放大线（血管→框）
  draw.line(P(798, 690), P(856, 660), stroke: (paint: rgb("#555555"), thickness: 1.4pt, dash: (3pt, 3pt)))
  draw.line(P(798, 735), P(856, 770), stroke: (paint: rgb("#555555"), thickness: 1.4pt, dash: (3pt, 3pt)))
  T(940, 638, [B 细胞], size: 12pt)
  T(1130, 638, [AML], size: 12pt)
  // B 细胞（蓝色圆，带核）
  draw.circle(P(962, 708), radius: 46 * u, fill: rgb("#9fc8e0"), stroke: rgb("#5a8ab0"))
  draw.circle(P(962, 708), radius: 25 * u, fill: rgb("#6a9ac0"), stroke: none)
  // 靶点：CD22 蓝、CD37 绿、CD19 紫、CD45 红
  draw.circle(P(1024, 686), radius: 9 * u, fill: rgb("#2a6ab5"), stroke: none)
  T(1042, 686, [CD22], size: 9pt, anchor: "west")
  draw.circle(P(1024, 730), radius: 9 * u, fill: rgb("#3a9a4a"), stroke: none)
  T(1042, 730, [CD37], size: 9pt, anchor: "west")
  draw.circle(P(962, 770), radius: 9 * u, fill: rgb("#7a4a9a"), stroke: none)
  T(962, 790, [CD19], size: 9pt)
  draw.circle(P(920, 742), radius: 9 * u, fill: rgb("#d94a4a"), stroke: none)
  T(920, 724, [CD45], size: 9pt)
  // AML 细胞（紫色不规则圆）
  draw.circle(P(1130, 708), radius: 44 * u, fill: rgb("#c0b4e0"), stroke: rgb("#7a6ab0"))
  draw.circle(P(1130, 708), radius: 26 * u, fill: rgb("#8a7ac0"), stroke: rgb("#5a4a9a"))
  draw.circle(P(1104, 740), radius: 9 * u, fill: rgb("#d94a4a"), stroke: none)
  T(1104, 760, [CD45], size: 9pt)
  draw.circle(P(1158, 740), radius: 9 * u, fill: rgb("#e0b43a"), stroke: none)
  T(1158, 760, [CD33], size: 9pt)
})
