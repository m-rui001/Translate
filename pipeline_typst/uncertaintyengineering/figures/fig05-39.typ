// =====================================================================
// 图 5.39 —— 柔度 λ33 随偏心位置 φ_ecc,i 的变化（3 组位形：1、2、3）
// 原图：figures/fig05-39.png（1000×514）
// 说明：× 为实验点，实线为降阶模型；数据点/曲线按原图坐标量取近似重建；
//       左右方框为偏心位置对应的机构位形简图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 514
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
// 坐标：偏心率 φ(°) → x；柔度 λ(mm/N) → y
#let X(phi) = 248 + phi / 360 * 502
#let Y(l) = 437 - l / 3 * 395
#let cross(x, y) = {
  let d = 5.2
  draw.line(P(x - d, y - d), P(x + d, y + d), stroke: st(1pt, rgb("#333333")))
  draw.line(P(x - d, y + d), P(x + d, y - d), stroke: st(1pt, rgb("#333333")))
}
// 位形简图
#let mechanism(ox, oy, mirror: 1) = {
  let pt(x, y) = (ox + mirror * x, oy + y)
  let A = pt(96, -18)
  let B = pt(120, 8)
  let C = pt(190, -4)
  draw.line(P(..pt(8, -18)), P(..pt(34, 0)), P(..pt(8, 18)), close: true, fill: white, stroke: st(0.8pt, black))
  draw.line(P(..pt(2, 0)), P(..pt(34, 0)), stroke: st(0.6pt, black))
  draw.line(P(..pt(34, 0)), P(..A), stroke: st(1.1pt, black))
  draw.line(P(..A), P(..B), stroke: st(1.1pt, black))
  draw.line(P(..B), P(..C), stroke: st(1.1pt, black))
  draw.line(P(..pt(170, 2)), P(..pt(146, 14)), P(..pt(170, 26)), close: true, fill: white, stroke: st(0.8pt, black))
  draw.line(P(..pt(146, 14)), P(..pt(196, 14)), stroke: st(0.6pt, black))
  draw.line(P(..pt(110, 10)), P(..pt(102, 68)), stroke: st(1.1pt, black))
  draw.line(P(..pt(194, -4)), P(..pt(200, -34)), stroke: st(1.1pt, black))
  draw.line(P(..pt(188, -34)), P(..pt(206, -50)), P(..pt(206, -34)), close: true, fill: white, stroke: st(0.8pt, black))
  draw.line(P(..pt(30, -40)), P(..pt(44, -58)), P(..pt(44, -40)), close: true, fill: white, stroke: st(0.8pt, black))
  draw.line(P(..pt(44, -58)), P(..pt(34, -28)), stroke: st(1pt, black))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴与网格 ----------
  draw.line(P(248, 437), P(758, 437), stroke: st(0.8pt, rgb("#333333")))
  draw.line(P(248, 437), P(248, 36), stroke: st(0.8pt, rgb("#333333")))
  for phi in (0, 60, 120, 180, 240, 300, 360) {
    let px = X(phi)
    draw.line(P(px, 437), P(px, 36), stroke: st(0.3pt, rgb("#e2e2e2")))
    draw.line(P(px, 437), P(px, 444), stroke: st(0.7pt, black))
    txt(px, 460, str(phi), size: 11pt)
  }
  for i in range(7) {
    let l = i * 0.5
    let py = Y(l)
    if i > 0 { draw.line(P(248, py), P(750, py), stroke: st(0.3pt, rgb("#e2e2e2"))) }
    draw.line(P(248, py), P(241, py), stroke: st(0.7pt, black))
    txt(228, py, if calc.fract(l) == 0 { str(int(l)) } else { str(l) }, size: 10.5pt)
  }
  txt(478, 36, [×10#super[-3]], size: 11pt, style: "italic", anchor: "west")
  txt(506, 496, [eccentric positions $phi_"ecc,i"$ in °], size: 12pt, style: "italic")
  txt(182, 250, [柔度 $lambda_33$（mm/N）], size: 12pt, rot: 90deg, style: "italic")

  // ---------- 图例 ----------
  draw.rect(P(524, 14), P(832, 106), fill: white, stroke: st(0.8pt, black))
  let cx = 556
  let cy = 44
  draw.line(P(cx - 5, cy - 5), P(cx + 5, cy + 5), stroke: st(1.1pt, black))
  draw.line(P(cx - 5, cy + 5), P(cx + 5, cy - 5), stroke: st(1.1pt, black))
  txt(586, 44, [实验], size: 12pt, anchor: "west", style: "italic")
  draw.line(P(542, 82), P(580, 82), stroke: st(1pt, black))
  txt(586, 82, [降阶模型], size: 12pt, anchor: "west", style: "italic")

  // ---------- 曲线 3（上方，λ≈1.1~2.5）----------
  let m3 = ((0, 1.12), (20, 1.20), (40, 1.32), (60, 1.46), (80, 1.64), (100, 1.88),
    (120, 2.14), (140, 2.38), (150, 2.44), (160, 2.43), (180, 2.22), (200, 1.94),
    (220, 1.68), (240, 1.47), (260, 1.32), (280, 1.21), (300, 1.15), (315, 1.13),
    (330, 1.15), (345, 1.25), (360, 1.36))
  let smo(pts) = {
    for i in range(pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      draw.line(P(X(a.at(0)), Y(a.at(1))), P(X(b.at(0)), Y(b.at(1))), stroke: st(1pt, black))
    }
  }
  smo(m3)
  // 曲线 2 / 1（下方）
  let m2 = ((0, 0.37), (30, 0.35), (60, 0.36), (90, 0.42), (120, 0.50), (150, 0.60),
    (180, 0.55), (210, 0.48), (240, 0.41), (270, 0.36), (300, 0.35), (330, 0.34), (360, 0.37))
  let m1 = ((0, 0.27), (60, 0.27), (120, 0.26), (180, 0.26), (240, 0.28), (300, 0.29), (360, 0.33))
  smo(m2)
  smo(m1)

  // ---------- 实验点 ×（逐点近似）----------
  // 组 3
  let e3 = (
    (0, 1.38), (15, 1.42), (30, 1.47), (45, 1.50), (60, 1.60), (75, 1.72), (90, 1.85),
    (105, 2.00), (120, 2.15), (135, 2.34), (150, 2.67), (165, 2.62), (180, 2.40),
    (195, 2.18), (210, 1.95), (225, 1.72), (240, 1.55), (255, 1.45), (270, 1.40),
    (285, 1.37), (300, 1.36), (315, 1.36), (330, 1.38), (345, 1.40), (360, 1.42),
  )
  for (p, l) in e3 { cross(X(p), Y(l)) }
  // 组 2
  let e2 = (
    (0, 0.30), (15, 0.33), (30, 0.34), (45, 0.35), (60, 0.36), (75, 0.38), (90, 0.40),
    (105, 0.43), (120, 0.45), (135, 0.47), (150, 0.49), (165, 0.46), (180, 0.45),
    (195, 0.43), (210, 0.44), (225, 0.43), (240, 0.42), (255, 0.40), (270, 0.38),
    (285, 0.38), (300, 0.37), (315, 0.37), (330, 0.37), (345, 0.38), (360, 0.39),
  )
  for (p, l) in e2 { cross(X(p), Y(l)) }
  // 组 1
  let e1 = (
    (0, 0.27), (15, 0.28), (30, 0.29), (45, 0.30), (60, 0.30), (75, 0.30), (90, 0.29),
    (105, 0.29), (120, 0.28), (135, 0.28), (150, 0.28), (165, 0.27), (180, 0.27),
    (195, 0.27), (210, 0.27), (225, 0.28), (240, 0.29), (255, 0.30), (270, 0.31),
    (285, 0.31), (300, 0.32), (315, 0.32), (330, 0.33), (345, 0.33), (360, 0.34),
  )
  for (p, l) in e1 { cross(X(p), Y(l)) }

  // ---------- 右侧标注：bottom dead centre 与编号 1/2/3 ----------
  txt(710, 302, [bottom], size: 11.5pt, style: "italic")
  txt(736, 326, [死点], size: 11.5pt, style: "italic")
  draw.line(P(748, 282), P(760, 252), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  // 编号框
  let tagbox(x0, y0, label) = draw.rect(P(x0, y0), P(x0 + 26, y0 + 34), fill: rgb("#f4f4f4"), stroke: st(0.7pt, rgb("#555555")))
  tagbox(784, 250, "3")
  txt(797, 267, [3], size: 12pt)
  tagbox(784, 358, "2")
  txt(797, 375, [2], size: 12pt)
  tagbox(784, 400, "1")
  txt(797, 417, [1], size: 12pt)
  draw.line(P(750, 247), P(784, 258), stroke: st(0.6pt, rgb("#555555")))
  draw.line(P(750, 372), P(784, 372), stroke: st(0.6pt, rgb("#555555")))
  draw.line(P(750, 415), P(784, 415), stroke: st(0.6pt, rgb("#555555")))

  // ---------- 左右位形插图 ----------
  draw.rect(P(8, 118), P(172, 262), fill: white, stroke: st(0.8pt, black))
  mechanism(22, 190, mirror: 1)
  draw.line(P(172, 160), P(240, 44), stroke: st(0.7pt, rgb("#444444")))
  draw.rect(P(828, 118), P(985, 262), fill: white, stroke: st(0.8pt, black))
  mechanism(840, 190, mirror: 1)
  draw.line(P(828, 160), P(756, 44), stroke: st(0.7pt, rgb("#444444")))
})
