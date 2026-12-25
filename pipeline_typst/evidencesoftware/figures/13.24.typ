// =====================================================================
// 图 13.24 —— 各基准测试在四种缓存/内存访问情形下的减速百分比
// 原图：figures/13.24.png（748×798）
// 红/绿/青/紫柱分别对应四种访问情形。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 748
#let H = 798
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, rtxt, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.rtxt, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(25), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cols = (rgb("#e02020"), rgb("#20e020"), rgb("#20e0e0"), rgb("#4010e0"))
  let names = ("433.milc", "459.Gems", "429.mcf", "471.omnet", "482.sphx", "403.gcc", "481.wrf", "473.astar", "436.cactus", "465.tonto", "445.gobmk", "454.calc", "456.hmmer", "444.namd", "453.pov")
  let x0 = 140
  let x1 = 720
  let yb = 650
  let yt = 40
  let Y(v) = yb - v / 175 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: (),
    yt: ((Y(0), "0"), (Y(50), "50"), (Y(100), "100"), (Y(150), "150")),
    w: 3.0, tick: 12, px: 28, xlabel: none, ylabel: [减速百分比])
  let n = names.len()
  for i in range(n) {
    let bx = x0 + 14 + i * 38
    for k in range(4) {
      let r = calc.fract(calc.sin((i * 4 + k) * 12.9898 + 0.5) * 43758.5453)
      let h = if k == 0 { 8 + 22 * calc.abs(r) } else if k == 1 { 25 + 45 * calc.abs(r) } else if k == 2 { 35 + 55 * calc.abs(r) } else { 30 + 42 * calc.abs(r) }
      if i == 0 { h = (60, 140, 168, 90).at(k) }
      if i == 9 { h = (18, 38, 55, 32).at(k) }
      rect(bx + k * 7, Y(h), bx + k * 7 + 5.5, Y(0), fill: cols.at(k), c: rgb(0, 0, 0, 0), w: 0.6)
    }
    rtxt(bx + 20, yb + 30, 90deg, names.at(i), px: 16)
  }
  txt((x0 + x1) / 2, 775, [基准测试（SPEC CPU2006）], px: 20)
  // 图例（右上）
  let leg = ([共享缓存：命中], [共享缓存：冲突未命中], [共享缓存：容量未命中], [共享内存总线：访问])
  for k in range(4) {
    rect(360, 70 + k * 34, 388, 98 + k * 34, fill: cols.at(k), c: black, w: 2.0)
    txt(400, 84 + k * 34, leg.at(k), px: 26, anchor: "west")
  }
})
