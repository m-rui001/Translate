// =====================================================================
// 图 13.15 —— 不同核心数下的功耗（mW）随频率（MHz）的变化
// 原图：figures/13.15.png（747×740）
// 红/绿/青/紫曲线分别为 1/2/3/4 核心，带 + 数据点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 747
#let H = 740
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#e01010")
  let grn = rgb("#4ecb10")
  let cyan = rgb("#10d8d8")
  let pur = rgb("#8010d8")
  let x0 = 150
  let x1 = 720
  let yb = 640
  let yt = 40
  let X(v) = x0 + (v - 400) / 1150 * (x1 - x0)
  let Y(v) = yb - v / 1080 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(400), "400"), (X(600), "600"), (X(800), "800"), (X(1000), "1000"), (X(1200), "1200"), (X(1400), "1400")),
    yt: ((Y(0), "0"), (Y(200), "200"), (Y(400), "400"), (Y(600), "600"), (Y(800), "800"), (Y(1000), "1000")),
    w: 3.0, tick: 12, px: 29, xlabel: [频率（MHz）], ylabel: [功耗（mW）])
  let curves = (
    (redc, (400, 30), (600, 70), (800, 120), (1000, 180), (1200, 270), (1400, 370), (1500, 385)),
    (grn, (400, 50), (600, 110), (800, 190), (1000, 280), (1200, 410), (1400, 610), (1500, 650)),
    (cyan, (400, 65), (600, 130), (800, 220), (1000, 360), (1200, 520), (1400, 860), (1480, 900)),
    (pur, (400, 85), (600, 155), (800, 240), (1000, 390), (1200, 580), (1400, 1000), (1460, 1040)),
  )
  for (col, p1, p2, p3, p4, p5, p6, p7) in curves {
    let ps = (p1, p2, p3, p4, p5, p6, p7)
    line(ps.map(p => (X(p.at(0)), Y(p.at(1)))), c: col, w: 3.0)
    for p in ps { mark(X(p.at(0)), Y(p.at(1)), kind: "plus", r: 9, c: col, w: 3.0) }
  }
  // 图例
  let leg = ((redc, [1 核心]), (grn, [2 核心]), (cyan, [3 核心]), (pur, [4 核心]))
  for (i, (col, lab)) in leg.enumerate() {
    rect(180, 60 + i * 44, 212, 84 + i * 44, fill: col, c: black, w: 2.2)
    txt(226, 72 + i * 44, lab, px: 29, anchor: "west")
  }
})
