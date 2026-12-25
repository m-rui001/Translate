// =====================================================================
// 图 5.39 —— Hormangan 遗址的细石叶与打制石器
// 原图：figures/fig_5.39.jpg（561×758）
// 说明：32 组石器线图，按原图 6 行排布；每组以 2–3 个视图（正面 / 侧面 /
//       背面）并列，视图间用虚线或短横线分隔；部分器物边缘点线表示修疤。
//       保留原图编号 1–32 与右下角 0–1 cm 比例尺。轮廓为手绘近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 561
#let H = 758
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")
#let stone = rgb("#f6f5f0")

// 单个视图：side = true 画细长侧视；否则画正面（长条形石叶/石片）
#let view(cx, cy, w, h, seed: 1, side: false, tri: false) = {
  if side {
    // 侧面：细长双凸透镜状轮廓
    let pts = (
      P(cx - 0.16 * w, cy - 0.36 * h),
      P(cx + 0.10 * w, cy - 0.46 * h),
      P(cx + 0.22 * w, cy - 0.10 * h),
      P(cx + 0.20 * w, cy + 0.22 * h),
      P(cx + 0.04 * w, cy + 0.46 * h),
      P(cx - 0.14 * w, cy + 0.30 * h),
      P(cx - 0.20 * w, cy - 0.04 * h),
    )
    draw.line(..pts, close: true, fill: stone, stroke: (paint: ink, thickness: 0.5pt))
    draw.line(P(cx - 0.04 * w, cy - 0.40 * h), P(cx - 0.02 * w, cy + 0.40 * h), stroke: (paint: ink, thickness: 0.28pt))
  } else if tri {
    // 三角形 / 楔形石片
    let pts = (
      P(cx - 0.5 * w, cy - 0.42 * h),
      P(cx + 0.46 * w, cy - 0.30 * h),
      P(cx + 0.28 * w, cy + 0.44 * h),
      P(cx - 0.34 * w, cy + 0.40 * h),
    )
    draw.line(..pts, close: true, fill: stone, stroke: (paint: ink, thickness: 0.5pt))
    draw.line(P(cx - 0.3 * w, cy - 0.25 * h), P(cx + 0.1 * w, cy + 0.18 * h), P(cx + 0.35 * w, cy + 0.05 * h), stroke: (paint: ink, thickness: 0.3pt))
  } else {
    // 正面：不规则长条/椭圆轮廓
    let n = 16
    let pts = ()
    for i in range(n) {
      let a = 2 * calc.pi * i / n
      let k = 0.90 + 0.07 * calc.sin(i * 2.3 + seed * 1.9) + 0.045 * calc.cos(i * 3.7 + seed)
      pts.push(P(cx + 0.38 * w * k * calc.cos(a), cy + 0.5 * h * k * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: stone, stroke: (paint: ink, thickness: 0.5pt))
    // 纵向脊线（石叶背面棱线）
    let ridges = int(calc.rem(seed, 2)) + 2
    for j in range(ridges + 1) {
      let fx = -0.30 + 0.30 * j
      let k0 = 0.90 - 0.28 * calc.abs(fx)
      draw.line(
        P(cx + fx * w, cy - 0.5 * h * k0),
        P(cx + fx * w + 0.03 * w * calc.sin(seed + j), cy),
        P(cx + fx * w, cy + 0.5 * h * k0),
        stroke: (paint: ink, thickness: 0.28pt),
      )
    }
    // 边缘修疤点
    for j in range(6) {
      let yy = cy - 0.36 * h + j * 0.8 * h / 5
      let sgn = if calc.rem(seed + j, 2) == 0 { 1 } else { -1 }
      draw.circle(P(cx + sgn * 0.46 * w, yy), radius: 0.45 * u, fill: ink, stroke: none)
    }
  }
}

// 一点组：在 (cx, cy) 画一组器物，views 为 (dx, w) 列表；h 为高度
#let item(cx, cy, w, h, seed, label, views: ((-0.55, 0.36), (0.55, 0.22)), side-second: true, tri: false, label-dy: 0) = {
  for (i, v) in views.enumerate() {
    let dx = v.at(0) * w
    let vw = v.at(1) * w
    view(cx + dx, cy, vw, if v.at(0) >= 0 and side-second and i == 1 { h * 0.98 } else { h }, seed: seed + i, side: side-second and i == 1, tri: tri and i == 0)
  }
  // 视图之间的虚线分隔
  if views.len() >= 2 {
    for i in range(views.len() - 1) {
      let a = views.at(i)
      let b = views.at(i + 1)
      let x0 = cx + a.at(0) * w + a.at(1) * w * 0.5 + 1
      let x1 = cx + b.at(0) * w - b.at(1) * w * 0.5 - 1
      if x1 - x0 > 2 {
        draw.line(P((x0 + x1) / 2, cy - h * 0.42), P((x0 + x1) / 2, cy + h * 0.42), stroke: (paint: ink, thickness: 0.35pt, dash: (1.5pt, 1.5pt)))
      }
    }
  }
  draw.content(P(cx, cy + h / 2 + label-dy), text(size: 7.4pt)[#label], anchor: "north")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第 1 行：1–4（较大石片/石核） =================
  item(70, 62, 46, 44, 1, 1, views: ((-0.55, 0.34), (0.55, 0.20)))
  item(178, 66, 68, 72, 2, 2, views: ((-0.55, 0.40), (0.48, 0.40)), side-second: false, label-dy: 6)
  item(282, 56, 62, 62, 3, 3, views: ((-0.60, 0.28), (-0.10, 0.30), (0.55, 0.34)), side-second: false)
  item(408, 62, 92, 62, 4, 4, views: ((-0.60, 0.34), (-0.10, 0.36), (0.58, 0.36)), side-second: false)

  // ================= 第 2 行：5–11（细石叶） =================
  item(52, 185, 36, 46, 5, 5, views: ((-0.52, 0.32), (0.52, 0.20)))
  item(100, 196, 24, 18, 6, 6, views: ((-0.5, 0.40), (0.5, 0.20)))
  item(150, 185, 38, 44, 7, 7, views: ((-0.55, 0.34), (0.55, 0.20)))
  item(205, 185, 46, 44, 8, 8, views: ((-0.55, 0.32), (-0.05, 0.32), (0.60, 0.22)), side-second: false)
  item(288, 184, 44, 92, 9, 9, views: ((-0.55, 0.34), (0.52, 0.22)), label-dy: 4)
  item(376, 184, 54, 88, 10, 10, views: ((-0.55, 0.30), (0.55, 0.20)), label-dy: 4)
  item(458, 184, 54, 82, 11, 11, views: ((-0.55, 0.42), (0.55, 0.20)), label-dy: 4)

  // ================= 第 3 行：12–18（小石片与石镞） =================
  item(36, 300, 34, 40, 12, 12, views: ((-0.55, 0.30), (0.50, 0.30)), side-second: false)
  item(88, 300, 30, 38, 13, 13, views: ((-0.55, 0.40), (0.50, 0.28)), side-second: false, tri: true)
  item(138, 300, 30, 38, 14, 14, views: ((-0.55, 0.34), (0.50, 0.28)), side-second: false)
  item(190, 300, 36, 42, 15, 15, views: ((-0.55, 0.34), (0.52, 0.28)), side-second: false)
  item(275, 296, 52, 40, 16, 16, views: ((-0.55, 0.48), (0.52, 0.42)), side-second: false, tri: true, label-dy: 4)
  item(370, 300, 38, 34, 17, 17, views: ((-0.55, 0.32), (0.0, 0.32), (0.58, 0.30)), side-second: false)
  item(468, 300, 70, 56, 18, 18, views: ((-0.60, 0.24), (-0.12, 0.44), (0.42, 0.44)), side-second: false, tri: true, label-dy: 2)

  // ================= 第 4 行：19–25 =================
  item(42, 400, 54, 62, 19, 19, views: ((-0.55, 0.42), (0.52, 0.36)), side-second: false, tri: true)
  item(130, 398, 46, 44, 20, 20, views: ((-0.55, 0.30), (0.52, 0.34)), side-second: false)
  item(176, 398, 40, 44, 21, 21, views: ((-0.55, 0.30), (0.52, 0.34)), side-second: false)
  item(248, 396, 44, 88, 22, 22, views: ((-0.55, 0.34), (0.50, 0.20)), label-dy: 4)
  item(334, 400, 44, 46, 23, 23, views: ((-0.55, 0.30), (0.50, 0.34)), side-second: false)
  item(406, 400, 40, 44, 24, 24, views: ((-0.55, 0.32), (0.50, 0.30)), side-second: false)
  item(498, 400, 44, 40, 25, 25, views: ((-0.55, 0.32), (0.0, 0.36), (0.58, 0.28)), side-second: false)

  // ================= 第 5 行：26–29（较大石叶，多视图，边缘点线） =================
  item(72, 522, 100, 84, 26, 26, views: ((-0.62, 0.50), (-0.05, 0.20), (0.52, 0.44)), side-second: false, label-dy: 2)
  item(206, 522, 96, 84, 27, 27, views: ((-0.60, 0.46), (-0.02, 0.18), (0.54, 0.42)), side-second: false, label-dy: 2)
  item(330, 522, 100, 84, 28, 28, views: ((-0.62, 0.42), (-0.06, 0.18), (0.50, 0.44)), side-second: false, label-dy: 2)
  item(462, 522, 88, 76, 29, 29, views: ((-0.60, 0.46), (-0.02, 0.16), (0.54, 0.44)), side-second: false, label-dy: 2)

  // ================= 第 6 行：30–32 =================
  item(84, 654, 96, 88, 30, 30, views: ((-0.60, 0.50), (-0.05, 0.18), (0.54, 0.48)), side-second: false, label-dy: 2)
  item(238, 654, 90, 76, 31, 31, views: ((-0.60, 0.44), (-0.04, 0.16), (0.54, 0.44)), side-second: false, label-dy: 2)
  item(402, 654, 92, 72, 32, 32, views: ((-0.60, 0.44), (-0.04, 0.16), (0.54, 0.44)), side-second: false, label-dy: 2)

  // ================= 比例尺（右下） =================
  let sx = 470
  let sy = 730
  draw.line(P(sx, sy), P(sx + 26, sy), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(sx, sy - 4), P(sx, sy + 2), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(sx + 26, sy - 4), P(sx + 26, sy + 2), stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(sx - 2, sy - 10), text(size: 6.4pt)[0], anchor: "center")
  draw.content(P(sx + 28, sy - 10), text(size: 6.4pt)[1cm], anchor: "center")
})
