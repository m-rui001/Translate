// =====================================================================
// 图 11.83 —— 类心形、冯米塞斯与柯西分布的非对称扩展包裹形式
// 原图：figures/11.83.png（760×687）
// 2×2 布局（右下留空）：左上为圆形基准，右上/左下为不同参数的扩展分布。
// 六种颜色曲线对应六组参数；黑圆为基准圆，标注 0、π/2、π、3π/2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 760
#let H = 687
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, circle, txt, bg, st) = (K.P, K.L, K.line, K.circle, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cols = (rgb("#e01818"), rgb("#e8e020"), rgb("#18e020"), rgb("#18e0e0"), rgb("#1820e0"), rgb("#e020e0"))
  let R = 118

  // 基准黑圆与角度标注
  let frame(cx, cy) = {
    circle(cx, cy, R, c: ink, w: 3.2)
    txt(cx, cy - R + 34, $pi/2$, px: 30)
    txt(cx, cy + R - 42, $3pi/2$, px: 30)
    txt(cx - R + 30, cy + 4, $pi$, px: 30)
    txt(cx + R - 24, cy + 4, $0$, px: 30)
    txt(cx, cy + 2, $+$, px: 34)
  }

  // 由上三角/参数生成闭合曲线：r(φ)=R + amp·exp(-((φ-θ0)/w)^2)
  let lobe(cx, cy, theta0, amp, wdeg) = {
    let pts = ()
    for i in range(180).map(i => i * 2) {
      let phi = i * 1deg
      let d = phi - theta0
      let r = R + amp * calc.exp(-calc.pow(d / (wdeg * 1deg), 2))
      pts.push((cx + r * calc.cos(phi), cy + r * calc.sin(phi)))
    }
    pts
  }

  // ---- 左上：几乎贴合的圆形，六色仅微小偏移 ----
  let c1 = (158, 220)
  frame(c1.at(0), c1.at(1))
  for k in range(6) {
    let pts = ()
    let off = (k - 2.5) * 1.6
    let ph = k * 1.0
    for i in range(90).map(i => i * 4) {
      let phi = i * 1deg
      let r = R + 9 + off + 2.5 * calc.sin(2 * phi + ph * 1deg)
      pts.push((c1.at(0) + r * calc.cos(phi), c1.at(1) + r * calc.sin(phi)))
    }
    line(pts, close: true, c: cols.at(k), w: 2.6)
  }

  // ---- 右上：向右上方伸出的长瓣，六色按角度错开 ----
  let c2 = (600, 262)
  frame(c2.at(0), c2.at(1))
  let theta2 = (292deg, 304deg, 316deg, 328deg, 340deg, 352deg)
  for k in range(6) {
    line(lobe(c2.at(0), c2.at(1), theta2.at(k), 90 - k * 10, 12), close: true, c: cols.at(k), w: 2.6)
  }

  // ---- 左下：向左上方伸出的宽瓣 ----
  let c3 = (190, 520)
  frame(c3.at(0), c3.at(1))
  let theta3 = (190deg, 200deg, 210deg, 220deg, 230deg, 240deg)
  for k in range(6) {
    line(lobe(c3.at(0), c3.at(1), theta3.at(k), 50 - k * 3, 24), close: true, c: cols.at(k), w: 2.6)
  }
})
