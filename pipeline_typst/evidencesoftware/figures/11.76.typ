// =====================================================================
// 图 11.76 —— 新版本生存率的 Kaplan-Meier 曲线
// 原图：figures/11.76.png（761×1325，裁去上方留白，保留曲线）
// 青色：仅用官方 API 的 ETP；红色：调用内部 API 的 ETP；虚线为 95% CI。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 769
#let H = 740
#let oy = 735
#let wcm = 12.0
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#10d8e8")
  let x0 = 132
  let x1 = 724
  let yb = 600
  let yt = 26
  let X(v) = x0 + v / 7 * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(1), "1"), (X(2), "2"), (X(3), "3"), (X(4), "4"), (X(5), "5"), (X(6), "6"), (X(7), "7")),
    yt: ((Y(0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 3.0, tick: 12, px: 29, xlabel: [年], ylabel: [生存])
  // 阶梯线辅助：给定断点列表（x, y 在该 x 处跳到 y）
  let step(pts) = {
    let out = ()
    for j in range(pts.len()) {
      let (xv, yv) = pts.at(j)
      if j > 0 {
        out.push((X(xv), Y(pts.at(j - 1).at(1))))
      }
      out.push((X(xv), Y(yv)))
    }
    out
  }
  let redc = step(((0, 1.0), (1, 0.405), (2, 0.205), (3, 0.128), (4, 0.092), (5, 0.058), (6, 0.043)))
  let cyanc = step(((0, 1.0), (1, 0.198), (2, 0.070), (3, 0.050), (5, 0.032), (6, 0.020)))
  let ru = step(((0, 1.0), (1, 0.465), (2, 0.265), (3, 0.172), (4, 0.140), (5, 0.118), (7, 0.110)))
  let rl = step(((0, 1.0), (1, 0.360), (2, 0.186), (3, 0.088), (4, 0.063), (5, 0.038), (7, 0.012)))
  let cu = step(((0, 1.0), (1, 0.262), (2, 0.148), (3, 0.078), (4, 0.050), (5, 0.030)))
  let cl = step(((0, 1.0), (1, 0.166), (2, 0.078), (3, 0.030), (4, 0.012), (5, 0.006)))
  // 虚线置信区间
  for p in (ru, rl) { line(p, c: red, w: 2.6, dash: "dashed") }
  for p in (cu, cl) { line(p, c: cyan, w: 2.6, dash: "dashed") }
  // 实线曲线
  line(redc, c: red, w: 3.4)
  line(cyanc, c: cyan, w: 3.4)
  // 图例
  line(((418, 200), (452, 200)), c: cyan, w: 3.4)
  txt(466, 200, [仅使用官方 API 的 ETP], px: 30, anchor: "west")
  line(((418, 250), (452, 250)), c: red, w: 3.4)
  txt(466, 250, [调用内部 API 的 ETP], px: 30, anchor: "west")
})
