// =====================================================================
// 图 10.28 —— 两个数值样本相关性的七组示例（3 行 × 7 列）
// 原图：figures/10.28.png（1409×1461）
// 第 1 行：给定相关系数 r 的散点与回归线；
// 第 2 行：相应斜率（+1 或 −1）的直线；
// 第 3 行：相同相关系数但不同形状的点集（函数型/非线性/离群）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, blue

#let W = 1409
#let H = 1461
#let wcm = 16.6
#let K = kit(W, H, wcm)
#let (P, L, line, txt, circle, bg, st) = (K.P, K.L, K.line, K.txt, K.circle, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let bp = rgb("#1a1ab8")
  let colw = 188
  let xmis = 56

  // 列标题
  let r1 = ("1", "0.8", "0.4", "0", "-0.4", "-0.8", "-1")
  let r2 = ("1", "1", "1", "", "-1", "-1", "-1")
  let r3 = ("0.1", "0", "0", "-0.1", "0.1", "0", "0")
  for j in range(7) {
    let cx = xmis + j * colw + 88
    txt(cx, 28, r1.at(j), px: 30)
    txt(cx, 508, r2.at(j), px: 30)
    txt(cx, 990, r3.at(j), px: 30)
  }

  // 每列绘图区中心与半径
  let cy0 = 270
  let cy1 = 740
  let cy2 = 1230
  let R = 68

  // ---------------- 第 1 行：不同相关系数 ----------------
  let corr = (1.0, 0.8, 0.4, 0.0, -0.4, -0.8, -1.0)
  for j in range(7) {
    let cx = xmis + j * colw + 88
    let r = corr.at(j)
    // 回归线
    let dx = R * 0.9
    line(((cx - dx, cy0 + r * R * 0.9), (cx + dx, cy0 - r * R * 0.9)), c: bp, w: 2.0)
    let seed = 11 + j * 7
    for i in range(42) {
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let u1 = seed / 2147483648 * 2 - 1
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let u2 = seed / 2147483648 * 2 - 1
      // 相关系数 r 的二元正态近似
      let xv = u1
      let yv = r * u1 + calc.sqrt(calc.max(0.0001, 1 - r * r)) * u2
      circle(cx + xv * R * 0.9, cy0 - yv * R * 0.9, 3.0, fill: bp, c: bp, w: 0.4)
    }
  }

  // ---------------- 第 2 行：斜率 ±1 直线 ----------------
  let slope = (1, 1, 1, 0, -1, -1, -1)
  for j in range(7) {
    let cx = xmis + j * colw + 88
    let s = slope.at(j)
    let dx = R * 0.9
    line(((cx - dx, cy1 + s * R * 0.9), (cx + dx, cy1 - s * R * 0.9)), c: bp, w: 2.4)
  }

  // ---------------- 第 3 行：相同 r 但形状各异 ----------------
  for j in range(7) {
    let cx = xmis + j * colw + 88
    let seed = 101 + j * 13
    if j == 0 {
      // 正弦波形
      let pts = ()
      for i in range(61) {
        let t = i / 60 * 2 - 1
        pts.push((cx + t * R, cy2 - calc.sin(t * 5.2) * R * 0.85))
      }
      line(pts, c: bp, w: 2.0)
    } else if j == 1 {
      // 圆形点团
      for i in range(46) {
        seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
        let a = seed / 2147483648 * 360
        seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
        let rr = calc.sqrt(seed / 2147483648) * R
        circle(cx + rr * calc.cos(a * 1deg), cy2 - rr * calc.sin(a * 1deg), 3.0, fill: bp, c: bp, w: 0.4)
      }
    } else if j == 2 {
      // 菱形边框
      let d = R * 0.85
      for i in range(28) {
        let t = i / 27 * 4
        let sx = if t < 1 { t } else if t < 2 { 2 - t } else if t < 3 { -(t - 2) } else { t - 4 }
        let sy = if t < 1 { 1 - t } else if t < 2 { t - 1 } else if t < 3 { 3 - t } else { -(t - 3) }
        circle(cx + sx * d, cy2 - sy * d, 3.0, fill: bp, c: bp, w: 0.4)
      }
    } else if j == 3 {
      // V 形
      let pts = ()
      for i in range(31) {
        let t = i / 30 * 2 - 1
        pts.push((cx + t * R, cy2 - (calc.abs(t) - 0.5) * R * 1.5))
      }
      line(pts, c: bp, w: 2.2)
    } else if j == 4 {
      // X 形
      line(((cx - R * 0.8, cy2 - R * 0.8), (cx + R * 0.8, cy2 + R * 0.8)), c: bp, w: 2.2)
      line(((cx - R * 0.8, cy2 + R * 0.8), (cx + R * 0.8, cy2 - R * 0.8)), c: bp, w: 2.2)
    } else if j == 5 {
      // 圆环
      for i in range(32) {
        let a = i / 32 * 360
        circle(cx + R * 0.8 * calc.cos(a * 1deg), cy2 - R * 0.8 * calc.sin(a * 1deg), 3.0, fill: bp, c: bp, w: 0.4)
      }
    } else {
      // 两条斜线/两个簇
      for i in range(22) {
        seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
        let t = seed / 2147483648 * 1.4 - 0.7
        seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
        let n = seed / 2147483648 * 0.12 - 0.06
        let xx = cx + t * R
        let yy = cy2 - (0.55 * t + 0.22 + n) * R * 1.4
        circle(xx, yy, 3.0, fill: bp, c: bp, w: 0.4)
      }
      for i in range(22) {
        seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
        let t = seed / 2147483648 * 1.4 - 0.7
        seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
        let n = seed / 2147483648 * 0.12 - 0.06
        let xx = cx + t * R
        let yy = cy2 - (0.55 * t - 0.30 + n) * R * 1.4
        circle(xx, yy, 3.0, fill: bp, c: bp, w: 0.4)
      }
    }
  }
})
