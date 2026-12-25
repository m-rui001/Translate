// =====================================================================
// 图 8.2 —— 绘制时呈现出各种视觉模式的数据（8 个子图）
// 原图：figures/8.2.png（747×641 px）
// 左列（自上而下）：正斜率直线、线性点云、加速上升曲线、U 形曲线；
// 右列（自上而下）：起伏带状、菱形、椭圆环、2×2 四簇点云。
// 每点均以公式 + 伪随机扰动生成（颜色为原图的棕褐色 #CD6F53）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 747
#set page(width: W*1cm, height: 641 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let BR = rgb("#CD6F53")
// 伪随机序列（确定性）
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 4.1414) * 43758.5453; v - calc.floor(v) }
#let dot(x, y, r: 0.7) = draw.circle(P(x, y), radius: r * u, fill: BR, stroke: none)

// 面板区域：左列 x 88–330，右列 x 396–631；四行 y 范围
#let lx0 = 88; #let lx1 = 330
#let rx0 = 396; #let rx1 = 631
#let rows = ((22,160),(176,314),(330,468),(492,630))
#let N = 1800

#context canvas({
  draw.rect(P(0, 0), P(747, 641), fill: white, stroke: none)
  for (k, (y0, y1)) in rows.enumerate() {
    let h = y1 - y0
    let ymid = (y0 + y1) / 2
    // --- 左列 ---
    for i in range(N) {
      let t = i / (N - 1)
      let x = lx0 + t * (lx1 - lx0)
      let y = if k == 0 { y1 - 0.78 * h * t + 3 * (rnd(i) - 0.5) }
        else if k == 1 { ymid - 0.28 * h * t - 0.26 * h + (rnd(i) - 0.5) * 0.32 * h }
        else if k == 2 { ymid - 0.08 * h + 0.20 * h * t + 0.34 * h * calc.pow(t, 3) + 4 * (rnd(i) - 0.5) }
        else { ymid + 0.22 * h - 0.72 * h * calc.pow((t - 0.58) / 0.66, 2) + 4 * (rnd(i) - 0.5) }
      dot(x, y)
    }
    // --- 右列 ---
    let rw = rx1 - rx0
    let cx = (rx0 + rx1) / 2
    for i in range(N) {
      let t = i / (N - 1)
      let n1 = rnd(i) - 0.5
      let n2 = rnd(i + 7919) - 0.5
      let (x, y) = if k == 0 {
        // 起伏带状：上下包络为衰减正弦，内部密布
        let env = 0.16 * h + 0.10 * h * calc.sin(6.283 * t + 0.6)
        (rx0 + t * rw, ymid + env * calc.sin(3.1 * t + 0.4) * 2.6 + n1 * 0.5 * h * 0.55 - 0.1 * h)
      } else if k == 1 {
        // 菱形
        let wgt = 1 - calc.abs(2 * t - 1)
        (rx0 + t * rw, ymid + n1 * 0.82 * h * wgt * 0.62)
      } else if k == 2 {
        // 椭圆环
        let ang = 6.283185 * t
        let rad = 1 + 0.09 * n1
        (cx + 0.86 * (rw / 2) * rad * calc.cos(ang), ymid + 0.30 * h * rad * calc.sin(ang) + n2 * 6)
      } else {
        // 2×2 四簇
        let q = calc.rem(i, 4)
        let bx = cx + (if q == 0 or q == 1 { -0.24 } else { 0.24 }) * rw
        let by = ymid + (if q == 0 or q == 2 { -0.22 } else { 0.22 }) * h
        let ang = 6.283185 * rnd(i)
        let rad = calc.sqrt(rnd(i + 13))
        (bx + 0.14 * rw * rad * calc.cos(ang), by + 0.15 * h * rad * calc.sin(ang))
      }
      dot(x, y)
    }
  }
})
