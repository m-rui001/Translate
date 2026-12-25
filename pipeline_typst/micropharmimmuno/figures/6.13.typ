// =====================================================================
// 图 6.13 —— 莱姆病(Lyme disease)患者血涂片示意：
//   红细胞(red blood cells)、白细胞(white blood cell)与
//   疏螺旋体(Borrelia spirochetes，细长波浪状)
// 原图：6.13.jpg（612×372）；血涂片显微照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 612
#let H = 372
#let k = kit(W, H, wcm: 12.4)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 12.4cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let bg = rgb("#e4eaf2")
#let rbc = rgb("#c47a88")
#let rbc-d = rgb("#9a5668")
#let rbc-l = rgb("#e0a8b0")
#let rbc-p = rgb("#e0aeb4")
#let bor = rgb("#9a8ab8")
#let bord = rgb("#6a5a90")

// 红细胞（双凹圆盘：外圈粉红，中央淡染）
#let rbcicon(cx, cy, r: 20, rot: 0deg) = {
  let pts = ()
  for i in range(20) {
    let a = i * 18deg + rot
    pts.push((cx + r * calc.cos(a), cy + r * 0.92 * calc.sin(a)))
  }
  curve(pts, fill: rbc, stroke: st(rbc-d, 1.3pt), close: true)
  let pts2 = ()
  for i in range(18) {
    let a = i * 20deg + rot
    pts2.push((cx + r * 0.46 * calc.cos(a), cy + r * 0.42 * calc.sin(a)))
  }
  curve(pts2, fill: rbc-p, stroke: none, close: true)
  // 高光
  curve(((cx - r * 0.6, cy - r * 0.35), (cx - r * 0.2, cy - r * 0.62)), stroke: st(rbc-l, 2.4pt))
}

// 疏螺旋体（细波浪线，淡紫色）
#let borrelia(pts, amp: 3.2, t: 1.8pt) = {
  // 在两端点间插入波浪
  let out = ()
  let seg = 18
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / len
    let ny = dx / len
    for j in range(seg) {
      let u = j / seg
      let wav = amp * calc.sin(u * 5 * calc.pi * 2)
      out.push((a.at(0) + dx * u + nx * wav, a.at(1) + dy * u + ny * wav))
    }
  }
  out.push(pts.at(pts.len() - 1))
  curve(out, stroke: st(bor, t))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)
  // 背景轻微颗粒
  for i in range(30) {
    circle(6 + calc.rem(i * 61, 600), 8 + calc.rem(i * 37, 356), 1.4, fill: rgb("#d0d8e4"), stroke: none)
  }

  // ================= 红细胞 =================
  for (cx, cy, r, rot) in (
      (14, 36, 19, 10deg), (40, 66, 21, 30deg), (100, 38, 22, 5deg), (150, 52, 21, 40deg),
      (206, 44, 18, 20deg), (190, 86, 22, 0deg), (244, 76, 20, -20deg), (288, 46, 19, 10deg),
      (336, 60, 21, 30deg), (300, 102, 23, 0deg), (264, 110, 18, -10deg), (360, 110, 19, 20deg),
      (406, 62, 21, 0deg), (96, 132, 19, 20deg), (162, 140, 19, 10deg), (118, 152, 16, 50deg),
      (18, 150, 22, 0deg), (58, 110, 22, 20deg), (60, 158, 18, 30deg), (92, 190, 16, 0deg),
      (30, 190, 22, 10deg), (78, 236, 16, 15deg), (112, 264, 17, 0deg), (76, 286, 18, -10deg),
      (216, 284, 16, 20deg), (296, 268, 17, 0deg), (356, 246, 17, 10deg),
      (454, 190, 22, 15deg), (492, 158, 22, 30deg), (534, 146, 22, 0deg), (590, 172, 20, 30deg),
      (474, 246, 22, 10deg), (512, 282, 19, 20deg), (452, 302, 19, 0deg), (540, 330, 20, 10deg),
      (404, 302, 19, 30deg), (358, 302, 18, 0deg), (596, 250, 20, -10deg),
      (192, 320, 18, 10deg), (596, 88, 21, 0deg)) {
    rbcicon(cx, cy, r: r, rot: rot)
  }

  // ================= 白细胞（右上：中性粒细胞，分叶核 + 颗粒）=================
  circle(566, 108, 31, fill: rgb("#e8dcec"), stroke: st(rgb("#8a7a90"), 1.6pt))
  // 分叶核（深紫，3-4 叶连成环状）
  for (dx, dy) in ((-10, -8), (8, -10), (12, 8), (-4, 12), (-14, 4)) {
    circle(566 + dx, 108 + dy, 9, fill: rgb("#5a3a8a"), stroke: st(rgb("#3a2060"), 1.2pt))
  }
  // 颗粒（粉紫小点）
  for i in range(22) {
    let a = i * 16.4deg
    circle(566 + 21 * calc.cos(a), 108 + 21 * calc.sin(a), 1.8, fill: rgb("#b89ac0"), stroke: none)
  }

  // ================= 疏螺旋体（细波浪线）=================
  borrelia(((94, 184), (140, 208)))
  borrelia(((40, 320), (104, 332)))
  borrelia(((292, 152), (346, 188)))
  borrelia(((362, 234), (462, 288)))
  borrelia(((496, 74), (540, 82)))
  borrelia(((560, 200), (600, 210)))
  borrelia(((228, 184), (276, 196)))

  // ================= 标注与引线 =================
  // red blood cells
  txt(158, 8, [红细胞], size: 9.4pt)
  draw.line(P(178, 18), P(178, 92), stroke: st(ink, 1.4pt))
  draw.line(P(168, 18), P(84, 206), stroke: st(ink, 1.4pt))
  // Borrelia spirochetes（斜体）
  txt(330, 10, text(size: 9.4pt)[#emph[伯氏疏螺旋体]])
  draw.line(P(318, 24), P(322, 114), stroke: st(ink, 1.4pt))
  draw.line(P(330, 24), P(300, 150), stroke: st(ink, 1.4pt))
  // white blood cell
  txt(482, 8, [白细胞], size: 9.4pt)
  draw.line(P(530, 20), P(560, 92), stroke: st(ink, 1.4pt))

  // ================= 比例尺 20 µm =================
  draw.line(P(232, 352), P(298, 352), stroke: st(ink, 1.8pt))
  draw.line(P(232, 344), P(232, 356), stroke: st(ink, 1.8pt))
  draw.line(P(298, 344), P(298, 356), stroke: st(ink, 1.8pt))
  txt(265, 362, [20 µm], size: 9pt)
})
