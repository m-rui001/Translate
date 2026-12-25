// =====================================================================
// 图 13.20 —— 各基准测试的硬件数量（上）与功耗分解（下，单位：瓦）
// 原图：figures/13.20.png（749×1175）
// 上：芯片组/磁盘（青与暗红）；下：芯片组、磁盘、GPU、内存、处理器、其它。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 749
#let H = 1175
#let wcm = 11.2
#let K = kit(W, H, wcm)
#let (P, L, line, rect, rtxt, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.rtxt, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(24), lang: "zh", region: "cn")

#context canvas({
  bg()
  let mar = rgb("#901030")
  let cyan = rgb("#20c0c0")
  let bench = ("游戏", "平均", "轻量", "重载", "单核", "多核")
  // 上面板数量
  let yb1 = 560
  let yt1 = 30
  for i in range(6) {
    let bx = 140 + i * 88
    let h = 15 + i * 3.2
    rect(bx, yb1 - h * 12, bx + 46, yb1, fill: mar, c: rgb("#202020"), w: 1.6)
    rect(bx, yb1 - (h + 7) * 12, bx + 46, yb1 - h * 12, fill: cyan, c: rgb("#202020"), w: 1.6)
    rtxt(bx + 23, yb1 + 42, 90deg, bench.at(i), px: 22)
  }
  let YN(v) = yb1 - v * 12
  draw.line(P(120, yb1), P(700, yb1), stroke: st(c: ink, w: 2.4))
  draw.line(P(120, yb1), P(120, yt1), stroke: st(c: ink, w: 2.4))
  for v in (4, 8, 13, 17, 21, 26, 30, 35) {
    txt(110, YN(v), str(v), px: 22, anchor: "east")
  }
  // 图例
  rect(600, 350, 626, 374, fill: rgb("#c040c0"), c: black, w: 1.8); txt(636, 362, [芯片组], px: 22, anchor: "west")
  rect(600, 392, 626, 416, fill: mar, c: black, w: 1.8); txt(636, 404, [磁盘], px: 22, anchor: "west")

  // 下面板功耗（瓦）
  let yb2 = 1080
  let yt2 = 630
  let YW(v) = yb2 - v * 17.5
  draw.line(P(120, yb2), P(700, yb2), stroke: st(c: ink, w: 2.4))
  draw.line(P(120, yb2), P(120, yt2), stroke: st(c: ink, w: 2.4))
  for v in (0, 5, 10, 15, 20, 25) {
    txt(110, YW(v), str(v), px: 22, anchor: "east")
  }
  let cols = (rgb("#e02020"), rgb("#20b020"), rgb("#f0d020"), rgb("#20c0c0"), rgb("#2020e0"), rgb("#901030"))
  let labs = ("游戏", "平均", "SPEC_CPU2006_FP", "g11", "qx1", "X30", "VC", "FR")
  let heights = ((11, 10, 9, 9, 8, 6, 2, 1), (14, 13, 12, 11, 10, 8, 3, 2), (1, 1, 1, 1, 1, 1, 1, 0), (1, 1, 1, 1, 1, 1, 1, 0), (1, 1, 1, 1, 1, 1, 1, 0), (1, 1, 1, 1, 1, 1, 1, 0))
  for i in range(8) {
    let bx = 140 + i * 68
    let cum = 0
    for k in range(6) {
      let h = heights.at(k).at(i)
      rect(bx, YW(cum + h), bx + 44, YW(cum), fill: cols.at(k), c: rgb("#202020"), w: 1.2)
      cum = cum + h
    }
    rtxt(bx + 22, yb2 + 45, 90deg, labs.at(i), px: 18)
  }
  // 图例（右侧）
  let names = ("芯片组", "磁盘", "GPU", "内存", "处理器", "其它")
  for k in range(6) {
    rect(620, 700 + k * 30, 642, 722 + k * 30, fill: cols.at(k), c: black, w: 1.4)
    txt(650, 711 + k * 30, names.at(k), px: 20, anchor: "west")
  }
  txt(720, 760, [瓦], px: 22)
})
