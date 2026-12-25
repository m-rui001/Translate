// =====================================================================
// 图 11.79 —— 报告与关闭问题的累积数量及问题生存曲线
// 原图：figures/11.79.png（768×2878，裁去上方留白，保留上下两幅）
// 上：Samba；下：Squid；红实线为已移除，青虚线为消失。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 768
#let H = 1521
#let oy = 1335
#let wcm = 6.2
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(34), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#18d8e8")
  // (yt, yb, xmax, title, red curve, cyan curve, xticks)
  let panels = (
    (70, 680, 8000, [samba], ((1500, 0.78), (2500, 0.88), (3500, 0.9), (4500, 0.91), (5500, 0.93), (6500, 0.95), (7200, 0.96)), ((1500, 0.30), (2500, 0.32), (3500, 0.36), (4500, 0.40), (5500, 0.46), (6500, 0.52), (7200, 0.58)), ((2000, "2000"), (4000, "4000"), (6000, "6000"), (8000, "8000"))),
    (800, 1420, 5200, [squid], ((600, 0.72), (1200, 0.80), (2000, 0.84), (3000, 0.88), (4000, 0.92), (4800, 0.95)), ((600, 0.26), (1200, 0.30), (2000, 0.35), (3000, 0.42), (4000, 0.50), (4800, 0.58)), ((1000, "1000"), (2000, "2000"), (3000, "3000"), (4000, "4000"), (5000, "5000"))),
  )
  for (yt, yb, xmax, title, rc, cc, xticks) in panels {
    let x0 = 120
    let x1 = 700
    let X(v) = x0 + v / xmax * (x1 - x0)
    let Y(v) = yb - v * (yb - yt)
    axes(x0, yb, x1, yt,
      xt: xticks.map(p => (X(p.at(0)), p.at(1))),
      yt: ((Y(0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
      w: 3.0, tick: 10, px: 30, xlabel: [快照], ylabel: [标记为“死”的问题比例])
    txt(x1, yt - 36, title, px: 36, anchor: "east")
    line(rc.map(p => (X(p.at(0)), Y(p.at(1)))), c: red, w: 3.4)
    line(cc.map(p => (X(p.at(0)), Y(p.at(1)))), c: cyan, w: 3.4, dash: "dashed")
    // 图例
    rect(x1 - 300, yt + 18, x1 - 250, yt + 46, fill: red, c: black, w: 2.4)
    txt(x1 - 240, yt + 32, [已移除], px: 32, anchor: "west")
    rect(x1 - 150, yt + 18, x1 - 100, yt + 46, fill: cyan, c: black, w: 2.4)
    txt(x1 - 90, yt + 32, [消失], px: 32, anchor: "west")
  }
})
