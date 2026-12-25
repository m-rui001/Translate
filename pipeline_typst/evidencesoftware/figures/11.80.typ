// =====================================================================
// 图 11.80 —— Samba 与 Squid 中 splint 问题的累积发生率曲线
// 原图：figures/11.80.png（762×1507）
// 上：Samba；下：Squid；红实线为已移除，青虚线为消失。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 762
#let H = 1507
#let wcm = 11.8
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#18d8e8")
  let panels = (
    (60, 690, 8000, [Samba], ((1200, 0.18), (1800, 0.30), (3000, 0.54), (4500, 0.64), (6000, 0.76), (7200, 0.90)), ((1200, 0.08), (1800, 0.14), (3000, 0.24), (4500, 0.32), (6000, 0.42), (7200, 0.55)), ((2000, "2000"), (4000, "4000"), (6000, "6000"), (8000, "8000"))),
    (830, 1450, 5200, [Squid], ((600, 0.14), (1000, 0.22), (1500, 0.36), (2100, 0.50), (2900, 0.62), (3600, 0.74), (4300, 0.86)), ((600, 0.06), (1000, 0.10), (1500, 0.17), (2100, 0.24), (2900, 0.31), (3600, 0.39), (4300, 0.50)), ((1000, "1000"), (2000, "2000"), (3000, "3000"), (4000, "4000"), (5000, "5000"))),
  )
  for (yt, yb, xmax, title, rc, cc, xticks) in panels {
    let x0 = 118
    let x1 = 724
    let X(v) = x0 + v / xmax * (x1 - x0)
    let Y(v) = yb - v * (yb - yt)
    axes(x0, yb, x1, yt,
      xt: xticks.map(p => (X(p.at(0)), p.at(1))),
      yt: ((Y(0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
      w: 3.0, tick: 10, px: 28, xlabel: [快照], ylabel: [标记为“死”的问题比例])
    txt(x1, yt - 30, title, px: 32, anchor: "east")
    line(rc.map(p => (X(p.at(0)), Y(p.at(1)))), c: red, w: 3.4)
    line(cc.map(p => (X(p.at(0)), Y(p.at(1)))), c: cyan, w: 3.4, dash: "dashed")
    rect(x1 - 320, yt + 16, x1 - 270, yt + 44, fill: red, c: black, w: 2.2)
    txt(x1 - 260, yt + 30, [已移除], px: 29, anchor: "west")
    rect(x1 - 160, yt + 16, x1 - 110, yt + 44, fill: cyan, c: black, w: 2.2)
    txt(x1 - 100, yt + 30, [消失], px: 29, anchor: "west")
  }
})
