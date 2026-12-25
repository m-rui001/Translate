// =====================================================================
// 图 5.40 —— Tol-e Bashi 遗址具有典型纹样的彩陶
// 原图：figures/fig_5.40.jpg（570×758）
// 说明：16 件陶器线图（编号 5.65–5.80）。每件包括口沿横线、中心线、
//       陶片轮廓（白底黑线）、粗黑器壁条，以及由几何纹带构成的典型纹样：
//       人字/折线纹（herring）、六角网纹（mesh）、菱形纹（lozenge）、
//       黑彩带（stripe）与短划纹（dash）。底部中央有 0–3 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 570
#let H = 758
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#let ink = rgb("#141414")

// 平行四边形区域内的参数点：u∈[0,1] 横向，v∈[0,1] 纵向，shear 为底边偏移系数
#let Q(x0, x1, y0, y1, shear, uu, vv) = {
  let dy = y1 - y0
  P(x0 + (x1 - x0) * uu + shear * dy * vv, y0 + dy * vv)
}

// 平行四边形填色 + 轮廓
#let fill-quad(x0, x1, y0, y1, shear, fill: white, stroke: ink) = {
  draw.line(
    Q(x0, x1, y0, y1, shear, 0, 0), Q(x0, x1, y0, y1, shear, 1, 0),
    Q(x0, x1, y0, y1, shear, 1, 1), Q(x0, x1, y0, y1, shear, 0, 1),
    close: true, fill: fill, stroke: (paint: stroke, thickness: 0.5pt),
  )
}

// 纹样带：在平行四边形内画指定几何纹样
#let band(x0, x1, y0, y1, shear: 0, kind: "网格", nc: 0, nr: 0) = {
  fill-quad(x0, x1, y0, y1, shear, fill: white, stroke: ink)
  let w = x1 - x0
  let h = y1 - y0
  if kind == "条纹" {
    // 黑彩横带（2–3 条），带间留白
    let n = 2
    for k in range(n) {
      let v0 = 0.18 + 0.38 * k
      let v1 = v0 + 0.24
      draw.line(
        Q(x0, x1, y0, y1, shear, 0, v0), Q(x0, x1, y0, y1, shear, 1, v0),
        Q(x0, x1, y0, y1, shear, 1, v1), Q(x0, x1, y0, y1, shear, 0, v1),
        close: true, fill: ink, stroke: none,
      )
    }
  } else if kind == "dash" {
    // 短划纹：两排短横条
    let nn = if nc > 0 { nc } else { int(calc.max(3, w / 7)) }
    for r in range(2) {
      let v0 = 0.18 + r * 0.44
      let v1 = v0 + 0.22
      for c in range(nn) {
        let u0 = (c + 0.18) / nn
        let u1 = (c + 0.82) / nn
        draw.line(
          Q(x0, x1, y0, y1, shear, u0, v0), Q(x0, x1, y0, y1, shear, u1, v0),
          Q(x0, x1, y0, y1, shear, u1, v1), Q(x0, x1, y0, y1, shear, u0, v1),
          close: true, fill: ink, stroke: none,
        )
      }
    }
  } else {
    let cn = if nc > 0 { nc } else { int(calc.max(2, w / 13)) }
    let rn = if nr > 0 { nr } else { int(calc.max(1, h / 13)) }
    if kind == "网格" {
      // 六角网纹：错缝矩形网（每行半格错位）
      for r in range(rn) {
        let v0 = r / rn
        let v1 = (r + 1) / rn
        let off = if calc.rem(r, 2) == 0 { 0.0 } else { 0.5 }
        for c in range(cn + 1) {
          let ua = (c + off) / cn
          let ub = (c + 1 + off) / cn
          let u0 = calc.max(0.0, ua)
          let u1 = calc.min(1.0, ub)
          if u1 > u0 + 0.02 {
            // 上下横线
            draw.line(Q(x0, x1, y0, y1, shear, u0, v0), Q(x0, x1, y0, y1, shear, u1, v0), stroke: (paint: ink, thickness: 0.42pt))
            draw.line(Q(x0, x1, y0, y1, shear, u0, v1), Q(x0, x1, y0, y1, shear, u1, v1), stroke: (paint: ink, thickness: 0.42pt))
            // 两侧竖线
            if ua >= 0 and ua <= 1 {
              draw.line(Q(x0, x1, y0, y1, shear, ua, v0), Q(x0, x1, y0, y1, shear, ua, v1), stroke: (paint: ink, thickness: 0.42pt))
            }
            if ub >= 0 and ub <= 1 {
              draw.line(Q(x0, x1, y0, y1, shear, ub, v0), Q(x0, x1, y0, y1, shear, ub, v1), stroke: (paint: ink, thickness: 0.42pt))
            }
          }
        }
      }
    } else if kind == "lozenge" {
      // 菱形纹：每格画对角线，形成 X 网格
      for r in range(rn) {
        let v0 = r / rn
        let v1 = (r + 1) / rn
        for c in range(cn) {
          let u0 = c / cn
          let u1 = (c + 1) / cn
          draw.line(Q(x0, x1, y0, y1, shear, u0, v0), Q(x0, x1, y0, y1, shear, u1, v1), stroke: (paint: ink, thickness: 0.46pt))
          draw.line(Q(x0, x1, y0, y1, shear, u1, v0), Q(x0, x1, y0, y1, shear, u0, v1), stroke: (paint: ink, thickness: 0.46pt))
        }
      }
    } else if kind == "人字" {
      // 人字/折线纹：每列画 V 形折线
      for c in range(cn) {
        let u0 = c / cn
        let u1 = (c + 1) / cn
        let um = (u0 + u1) / 2
        for r in range(rn) {
          let v0 = r / rn
          let v1 = (r + 1) / rn
          draw.line(
            Q(x0, x1, y0, y1, shear, u0, v0), Q(x0, x1, y0, y1, shear, um, v1), Q(x0, x1, y0, y1, shear, u1, v0),
            stroke: (paint: ink, thickness: 0.46pt),
          )
        }
      }
    } else if kind == "plain" {
      // 仅轮廓的陶片：内部画几道弧形裂线
      draw.line(
        Q(x0, x1, y0, y1, shear, 0.25, 0.1), Q(x0, x1, y0, y1, shear, 0.45, 0.55), Q(x0, x1, y0, y1, shear, 0.30, 1.0),
        stroke: (paint: ink, thickness: 0.4pt),
      )
    }
  }
}

// 粗黑器壁条（剖面壁厚），可带弧度
#let wallbar(x, y0, y1, bend: 5, thick: 3.6pt) = {
  draw.line(P(x, y0), P(x + bend * 0.5, (y0 + y1) / 2), P(x + bend * 0.85, y1), stroke: (paint: ink, thickness: thick, cap: "round", join: "round"))
}

// 带口沿横线、中心线与器腹弧线的陶器
#let vessel(y, xl, xr, xm, xbot, wallx, wall-y1, parts: ()) = {
  // 口沿
  draw.line(P(xl, y), P(xr, y), stroke: (paint: ink, thickness: 0.5pt))
  // 口沿起裂纹（小折线）
  draw.line(P(xl + 6, y), P(xl + 9, y - 3), P(xl + 12, y), stroke: (paint: ink, thickness: 0.4pt))
  // 中心线
  draw.line(P(xm, y), P(xm, y + 55), stroke: (paint: ink, thickness: 0.42pt))
  // 左侧器腹弧线
  draw.line(P(xl, y), P(xl + 2, y + 22), P(xl + 10, y + 42), P(xl + 24, y + 56), stroke: (paint: ink, thickness: 0.5pt))
  // 纹样陶片
  for p in parts {
    band(p.at(0), p.at(1), p.at(2), p.at(3), shear: p.at(4), kind: p.at(5), nc: p.at(6), nr: p.at(7))
  }
  // 器壁
  wallbar(wallx, y + 2, y + wall-y1, bend: 6)
}

// 编号文字
#let num(x, y, s) = {
  draw.content(P(x, y), text(size: 8.0pt)[#s], anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============================ 上排三件：5.65 / 5.66 / 5.67 ============================
  // 5.65（左上）
  band(22, 92, 22, 50, shear: -0.10, kind: "人字", nc: 6, nr: 2)
  band(22, 96, 52, 78, shear: -0.10, kind: "条纹")
  draw.line(P(30, 30), P(26, 62), P(18, 96), P(42, 108), P(92, 106), P(100, 96), stroke: (paint: ink, thickness: 0.5pt))
  wallbar(118, 20, 112, bend: 4, thick: 4.0pt)
  num(128, 104, "5.65")

  // 5.66（中上）
  band(162, 232, 28, 52, shear: 0.10, kind: "网格", nc: 6, nr: 2)
  band(158, 238, 54, 78, shear: 0.10, kind: "条纹")
  draw.line(P(168, 22), P(186, 20), P(232, 24), P(244, 44), P(228, 74), P(196, 88), P(166, 76), stroke: (paint: ink, thickness: 0.5pt))
  wallbar(286, 22, 90, bend: 5, thick: 4.0pt)
  num(298, 86, "5.66")

  // 5.67（右上）
  band(392, 502, 20, 80, shear: 0.04, kind: "网格", nc: 8, nr: 4)
  band(388, 506, 84, 112, shear: 0.04, kind: "条纹")
  draw.line(P(388, 16), P(494, 18), P(512, 40), P(508, 86), P(500, 118), P(476, 138), P(430, 134), P(408, 118), P(392, 82), stroke: (paint: ink, thickness: 0.5pt))
  wallbar(526, 20, 128, bend: 8, thick: 4.2pt)
  num(534, 104, "5.67")

  // ============================ 左列：5.68 – 5.74 ============================
  // 5.68
  vessel(122, 12, 272, 150, 165, 268, 46, parts: (
    (78, 132, 126, 150, 0.0, "网格", 4, 2),
    (78, 132, 152, 164, 0.0, "dash", 4, 1),
    (164, 214, 128, 162, 0.0, "plain", 1, 1),
  ))
  num(276, 172, "5.68")

  // 5.69
  vessel(200, 14, 274, 150, 270, 270, 50, parts: (
    (76, 132, 204, 220, 0.0, "dash", 4, 1),
    (68, 146, 222, 268, 0.0, "人字", 6, 3),
  ))
  num(280, 268, "5.69")

  // 5.70
  vessel(295, 18, 276, 150, 365, 272, 46, parts: (
    (144, 198, 299, 315, 0.0, "dash", 4, 1),
    (142, 202, 317, 365, 0.0, "网格", 5, 3),
  ))
  num(282, 362, "5.70")

  // 5.71
  vessel(385, 16, 276, 150, 460, 272, 48, parts: (
    (160, 226, 389, 406, 0.0, "dash", 4, 1),
    (156, 232, 408, 458, 0.0, "人字", 6, 3),
  ))
  num(282, 456, "5.71")

  // 5.72
  vessel(478, 18, 276, 150, 555, 272, 50, parts: (
    (74, 132, 482, 498, 0.0, "dash", 4, 1),
    (72, 138, 500, 552, 0.0, "网格", 5, 3),
  ))
  num(282, 550, "5.72")

  // 5.73
  vessel(572, 22, 246, 150, 640, 240, 48, parts: (
    (48, 112, 576, 592, 0.0, "dash", 5, 1),
    (46, 116, 594, 628, 0.0, "人字", 5, 2),
  ))
  num(250, 644, "5.73")

  // 5.74（左下）
  vessel(660, 62, 270, 190, 720, 264, 46, parts: (
    (128, 192, 664, 680, 0.0, "dash", 4, 1),
    (126, 196, 682, 714, 0.0, "网格", 5, 2),
  ))
  num(272, 710, "5.74")

  // ============================ 右列：5.75 – 5.80 ============================
  // 5.75
  vessel(150, 362, 520, 430, 198, 512, 50, parts: (
    (438, 498, 154, 190, -0.15, "网格", 4, 2),
  ))
  num(526, 186, "5.75")

  // 5.76
  vessel(205, 360, 520, 430, 245, 512, 44, parts: (
    (424, 452, 208, 240, 0.0, "网格", 2, 2),
  ))
  num(526, 240, "5.76")

  // 5.77
  vessel(262, 366, 520, 430, 345, 512, 84, parts: (
    (398, 466, 266, 282, 0.0, "dash", 4, 1),
    (392, 470, 284, 340, 0.0, "网格", 5, 3),
  ))
  num(528, 322, "5.77")

  // 5.78
  vessel(372, 380, 520, 448, 400, 512, 38, parts: (
    (414, 442, 375, 396, 0.0, "dash", 2, 1),
    (456, 490, 378, 398, 0.0, "plain", 1, 1),
  ))
  num(526, 392, "5.78")

  // 5.79
  vessel(412, 378, 520, 448, 450, 512, 42, parts: (
    (398, 434, 416, 444, 0.10, "人字", 3, 2),
    (460, 492, 418, 444, 0.0, "plain", 1, 1),
  ))
  num(526, 442, "5.79")

  // 5.80（右下大件）
  vessel(478, 378, 546, 468, 740, 512, 250, parts: (
    (392, 524, 482, 496, 0.02, "网格", 9, 1),
    (398, 520, 498, 512, 0.02, "dash", 8, 1),
  ))
  // 口沿下方的大网纹陶片主体
  band(398, 520, 514, 700, shear: 0.07, kind: "网格", nc: 8, nr: 11)
  band(394, 524, 702, 718, shear: 0.07, kind: "dash", nc: 8, nr: 1)
  band(410, 518, 720, 744, shear: 0.05, kind: "网格", nc: 7, nr: 2)
  wallbar(514, 480, 738, bend: 10, thick: 5.0pt)
  num(528, 734, "5.80")

  // ============================ 比例尺（底部中央） ============================
  let sx = 268
  let sy = 748
  draw.line(P(sx, sy), P(sx + 42, sy), stroke: (paint: ink, thickness: 0.9pt))
  for i in range(4) {
    draw.line(P(sx + i * 14, sy - 3), P(sx + i * 14, sy + 3), stroke: (paint: ink, thickness: 0.6pt))
  }
})
