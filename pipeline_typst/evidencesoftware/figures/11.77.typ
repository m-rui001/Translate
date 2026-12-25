// =====================================================================
// 图 11.77 —— 使用随后几年 SDK 构建的 ETP 生存率 Kaplan-Meier 曲线
// 原图：figures/11.77.png（757×762）
// 青色：仅官方 API；红色：调用内部 API；虚线为 95% 置信区间。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 757
#let H = 762
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#10d8e8")
  let x0 = 136
  let x1 = 720
  let yb = 620
  let yt = 36
  let X(v) = x0 + v / 7 * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(1), "1"), (X(2), "2"), (X(3), "3"), (X(4), "4"), (X(5), "5"), (X(6), "6"), (X(7), "7")),
    yt: ((Y(0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 3.2, tick: 12, px: 30, xlabel: [年], ylabel: [生存])
  let step(pts) = {
    let out = ()
    for j in range(pts.len()) {
      let (xv, yv) = pts.at(j)
      if j > 0 { out.push((X(xv), Y(pts.at(j - 1).at(1)))) }
      out.push((X(xv), Y(yv)))
    }
    out
  }
  let cyanc = step(((0, 1.0), (1, 0.998), (3, 0.975), (7, 0.970)))
  let cu = step(((0, 1.0), (1, 1.0), (3, 0.994), (7, 0.990)))
  let cl = step(((0, 1.0), (1, 0.992), (3, 0.958), (7, 0.952)))
  let redc = step(((0, 1.0), (1, 0.688), (2, 0.584), (3, 0.562), (4, 0.536), (5, 0.522), (7, 0.518)))
  let ru = step(((0, 1.0), (1, 0.755), (2, 0.648), (3, 0.635), (4, 0.612), (5, 0.598), (7, 0.594)))
  let rl = step(((0, 1.0), (1, 0.640), (2, 0.530), (3, 0.498), (4, 0.470), (5, 0.455), (7, 0.450)))
  line(redc, c: red, w: 3.4)
  line(cyanc, c: cyan, w: 3.4)
  line(cu, c: cyan, w: 2.6, dash: "dashed")
  line(cl, c: cyan, w: 2.6, dash: "dashed")
  line(ru, c: red, w: 2.6, dash: "dashed")
  line(rl, c: red, w: 2.6, dash: "dashed")
})
