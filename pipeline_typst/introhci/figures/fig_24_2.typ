// ============================================================
// 图 24.2 —— 位置输入任务的多条随机运动轨迹（细红线）与
// 平均/典型轨迹（粗黑线）在 x-y 平面（单位 cm）上的分布
// 原图：figures/fig_24_2.png（598×540 px）；坐标系沿用原图像素（y 向下）
// 红色轨迹为按原图形态生成的确定性示意曲线（同一随机种子结果稳定）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 598
#let H = 540
#let wcm = 13
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let redc = rgb("#cf3a2e")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 11pt)

// 数据坐标 (cm) → 像素坐标
#let dx(px) = 128 + px / 0.08 * (562 - 128)
#let dy(py) = 230 - py / 0.5 * (230 - 78)
#let Q(px, py) = P(dx(px), dy(py))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标框与刻度 ----------
  draw.rect(P(128, 8), P(562, 444), fill: none, stroke: (paint: ink, thickness: 1pt))
  // x 轴刻度
  for (i, val) in ("0", "0.02", "0.04", "0.06", "0.08").enumerate() {
    let xx = 128 + i * (562 - 128) / 4
    draw.line(P(xx, 8), P(xx, 14), stroke: (paint: ink, thickness: 1pt))
    draw.line(P(xx, 438), P(xx, 444), stroke: (paint: ink, thickness: 1pt))
    draw.content(P(xx, 470), anchor: "center", text(size: 12pt)[#val])
  }
  // y 轴刻度
  for (val, yy) in (("0.5", 78), ("0", 230), ("-0.5", 382)) {
    draw.line(P(128, yy), P(134, yy), stroke: (paint: ink, thickness: 1pt))
    draw.line(P(556, yy), P(562, yy), stroke: (paint: ink, thickness: 1pt))
    draw.content(P(112, yy), anchor: "east", text(size: 12pt)[#val])
  }
  draw.content(P(28, 210), anchor: "center", text(size: 12pt, rotate(-90deg, reflow: true)[cm]))
  draw.content(P(335, 516), anchor: "center", text(size: 12pt)[cm])

  // ---------- 红色细轨迹：30 条围绕椭圆环的随机扰动 ----------
  for k in range(30) {
    let ph = k * 0.83
    let ax = 0.030 + 0.004 * calc.sin(k * 0.61)
    let ay = 0.590 + 0.060 * calc.cos(k * 0.47)
    let cx = 0.037 + 0.003 * calc.sin(k * 1.27)
    let cy = if calc.rem(k, 3) == 0 { 0.01 } else { -0.02 }
    // 椭圆环主体（带多重谐波扰动，模拟手抖）
    let pts = range(121).map(j => {
      let tr = j / 120 * 6.283185307
      let rr = 1 + 0.09 * calc.sin(3 * tr + ph) + 0.05 * calc.sin(7 * tr + ph * 2.1) + 0.035 * calc.sin(13 * tr + ph * 0.7) + 0.025 * calc.sin(21 * tr + ph * 1.9)
      let px = cx + ax * rr * calc.sin(tr) + 0.004 * calc.sin(k * 2.3)
      let py = cy + ay * rr * calc.cos(tr) + 0.02 * calc.cos(k * 1.1)
      Q(px, py)
    })
    draw.line(..pts, stroke: (paint: redc, thickness: 0.55pt, join: "round"))
    // 起点附近的来回抖动簇
    let scr = range(60).map(j => {
      let sx = 0.050 + 0.024 * calc.sin(j * 1.9 + k) * calc.sin(j * 0.41 + 1)
      let sy = 0.30 * calc.sin(j * 2.7 + k * 1.3) * calc.sin(j * 0.55 + k * 0.9)
      Q(sx, sy)
    })
    draw.line(..scr, stroke: (paint: redc, thickness: 0.55pt, join: "round"))
  }

  // ---------- 粗黑轨迹（典型/均值轨迹） ----------
  let black = (
    (0.060, -0.06), (0.062, -0.02), (0.060, 0.02), (0.063, 0.05), (0.061, 0.10),
    (0.054, 0.20), (0.053, 0.28), (0.048, 0.40), (0.045, 0.50), (0.041, 0.60),
    (0.036, 0.66), (0.032, 0.63), (0.028, 0.52), (0.025, 0.38), (0.024, 0.22),
    (0.024, 0.06), (0.025, -0.12), (0.027, -0.30), (0.030, -0.45), (0.033, -0.55),
    (0.036, -0.62), (0.040, -0.66), (0.044, -0.61), (0.048, -0.48), (0.052, -0.35),
    (0.055, -0.24), (0.057, -0.16), (0.060, -0.10), (0.061, -0.05),
  )
  let bp = ()
  for i in range(black.len() - 1) {
    let a = black.at(i)
    let b = black.at(i + 1)
    for s in range(6) {
      let t = s / 6
      bp.push(Q(a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t))
    }
  }
  bp.push(Q(black.last().at(0), black.last().at(1)))
  draw.line(..bp, stroke: (paint: rgb("#111111"), thickness: 2.6pt, join: "round"))
}, length: 1cm)
