// 图 10.3 小蠹虫成虫侧面照（8 幅，矢量示意近似；保留原图排列、体色差异与比例尺）
// 原图 1198×1720 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1198
#let PH = 1720
#let W = 12.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 侧面小蠹虫（示意）：cx,cy 为体中心，L 体长，headCol 前胸色，elytraCol 鞘翅色
#let beetle(cx, cy, L, headCol, elytraCol, dark: rgb("#3A2A20")) = {
  let h = L * 0.30
  // 足（3 对，简化为折线）
  for (i, off) in ((-0.28, 0), (-0.05, 0), (0.18, 0)) {
    let bx = cx + off * L
    draw.line(P(bx, cy + h * 0.35), P(bx - L * 0.03, cy + h * 0.75),
      P(bx + L * 0.06, cy + h * 1.0), stroke: 4pt + dark)
    draw.line(P(bx + L * 0.06, cy + h * 1.0), P(bx + L * 0.10, cy + h * 1.25), stroke: 3pt + rgb("#6B4A30"))
  }
  // 腹部/鞘翅（后端圆钝、略呈长方形）
  let eL = L * 0.62
  let ex0 = cx - L * 0.12
  let ex1 = cx + L * 0.52
  let back = ((ex0, cy - h * 0.48), (ex1 - L * 0.10, cy - h * 0.46),
    (ex1, cy - h * 0.16), (ex1, cy + h * 0.22), (ex1 - L * 0.08, cy + h * 0.48),
    (ex0, cy + h * 0.46))
  draw.line(..back.map(p => P(p.at(0), p.at(1))), close: true,
    fill: elytraCol, stroke: 1.2pt + dark)
  // 鞘翅刻点（细短弧线）
  for i in range(5) {
    let yy = cy - h * 0.25 + i * h * 0.13
    draw.line(P(ex0 + L * 0.05, yy), P(ex1 - L * 0.12, yy), stroke: 0.7pt + dark.lighten(25%))
  }
  // 前胸背板（圆角块）
  let pL = L * 0.38
  let px0 = cx - L * 0.48
  let px1 = cx - L * 0.10
  let pron = ((px0, cy - h * 0.36), (px1, cy - h * 0.52), (px1, cy + h * 0.46),
    (px0 + L * 0.04, cy + h * 0.50), (px0 - L * 0.02, cy + h * 0.10), (px0 - L * 0.02, cy - h * 0.18))
  draw.line(..pron.map(p => P(p.at(0), p.at(1))), close: true,
    fill: headCol, stroke: 1.2pt + dark)
  // 头（小半圆，朝左/下）
  let hx = px0 - L * 0.01
  draw.circle(P(hx, cy - h * 0.02), radius: L * 0.085 * u, fill: headCol.darken(18%), stroke: 1.2pt + dark)
  // 复眼/口器小点
  draw.circle(P(hx - L * 0.01, cy - h * 0.08), radius: L * 0.018 * u, fill: rgb("#1A1210"), stroke: none)
  // 触角短棒
  draw.line(P(hx + L * 0.01, cy + h * 0.1), P(hx - L * 0.05, cy + h * 0.16),
    stroke: 2pt + dark)
}

// 比例尺（右下横黑线）
#let scale-bar(x0, y, x1) = draw.line(P(x0, y), P(x1, y), stroke: 4pt + rgb("#111111"))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 8 幅照片按 2 列 × 4 行排布（中心位置、大小、色）
  // 列中心 x ≈ 300 / 900；每行中心 y ≈ 200 / 620 / 1050 / 1480
  let specs = (
    (300, 190, 430, rgb("#4A3E38"), rgb("#7A382A")),   // 1 深头 + 红褐鞘翅
    (900, 190, 430, rgb("#3E332C"), rgb("#3A3A3C")),   // 2 深灰，前端橙
    (300, 610, 430, rgb("#3B322C"), rgb("#4A3A32")),   // 3 深褐
    (900, 610, 440, rgb("#2E2E30"), rgb("#302E2E")),   // 4 黑
    (300, 1040, 430, rgb("#3A322E"), rgb("#4A3A34")),  // 5 深灰褐
    (900, 1040, 450, rgb("#5A3A2A"), rgb("#4A2E24")),  // 6 红褐
    (300, 1470, 440, rgb("#3A3632"), rgb("#3E3C3A")),  // 7 灰黑
    (900, 1470, 440, rgb("#353230"), rgb("#3A3836")),  // 8 灰黑
  )
  for (cx, cy, L, hc, ec) in specs {
    beetle(cx, cy, L, hc, ec)
  }
  // 原图 2 号前端橙色口器（额外色块）
  draw.circle(P(672, 165), radius: 22 * u, fill: rgb("#E08A2E"), stroke: none)
  // 每幅右下比例尺
  for (sx, sy) in ((388, 366), (975, 366), (400, 790), (980, 790),
    (390, 1220), (980, 1220), (390, 1650), (980, 1650)) {
    scale-bar(sx, sy, sx + 148)
  }
})
