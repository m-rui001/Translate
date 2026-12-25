// =====================================================================
// 图 11.85 —— Linux 按提交小时统计的提交次数与故障提交次数玫瑰图
// 原图：figures/11.85.png（757×1505）
// 上：故障提交（红）；下：非故障提交（蓝）；24 扇形为各小时。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 757
#let H = 1505
#let wcm = 11.8
#let K = kit(W, H, wcm)
#let (P, L, line, circle, txt, arrow, bg, st) = (K.P, K.L, K.line, K.circle, K.txt, K.arrow, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#f01818")
  let bluec = rgb("#2020e8")
  let greenc = rgb("#10c818")
  let vals1 = (0.82, 0.88, 0.80, 0.58, 0.40, 0.30, 0.25, 0.30, 0.34, 0.40, 0.44, 0.50, 0.54, 0.58, 0.64, 0.72, 0.78, 0.76, 0.68, 0.58, 0.66, 0.80, 0.88, 0.86)
  let vals2 = (0.55, 0.50, 0.42, 0.32, 0.24, 0.20, 0.18, 0.21, 0.28, 0.40, 0.58, 0.74, 0.84, 0.92, 0.95, 0.90, 0.80, 0.66, 0.52, 0.45, 0.48, 0.55, 0.58, 0.56)
  let rose(cx, cy, R, vals, fillc, linec, title, mx, my, tilt) = {
    circle(cx, cy, R, c: rgb("#c88060"), w: 4.4)
    let r0 = R * 0.16
    for h in range(24) {
      let a0 = h * 15deg + 0.5deg
      let a1 = (h + 1) * 15deg - 0.5deg
      let r = R * (0.14 + 0.80 * vals.at(h))
      let p0 = (cx + r0 * calc.cos(a0), cy + r0 * calc.sin(a0))
      let p1 = (cx + r * calc.cos(a0), cy + r * calc.sin(a0))
      let p2 = (cx + r * calc.cos(a1), cy + r * calc.sin(a1))
      let p3 = (cx + r0 * calc.cos(a1), cy + r0 * calc.sin(a1))
      line((p0, p1, p2, p3), close: true, c: linec, w: 2.8, fill: fillc)
    }
    for h in range(24) {
      let a = h * 15deg
      let q0 = (cx + R * 1.03 * calc.cos(a - 0.8deg), cy + R * 1.03 * calc.sin(a - 0.8deg))
      let q1 = (cx + R * 1.03 * calc.cos(a + 0.8deg), cy + R * 1.03 * calc.sin(a + 0.8deg))
      line((q0, q1), c: ink, w: 2.8)
      let a2 = a + 7.5deg
      txt(cx + R * 1.04 * calc.cos(a2), cy + R * 1.04 * calc.sin(a2), str(h), px: 26)
    }
    // 绿色平均向量
    arrow((cx, cy), (cx + R * 0.36 * calc.cos(tilt), cy + R * 0.36 * calc.sin(tilt)), c: greenc, w: 5.0, head: 16)
    txt(cx + R * 1.08, cy + R * 0.72, title, px: 38, anchor: "west")
  }
  rose(390, 400, 310, vals1, redc, rgb("#a01010"), [故障], 0, 0, -100deg)
  rose(390, 1090, 310, vals2, bluec, rgb("#101080"), [非故障], 0, 0, -100deg)
})
