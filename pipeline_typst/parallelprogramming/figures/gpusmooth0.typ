// =====================================================================
// 图 42.8  五点模板的带边界域
// 原图：pipeline_typst/parallelprogramming/figures/gpusmooth0.png（1093×713 px）
// 灰色外框 = 含边界（ghost）的 nsize+2 × msize+2 区域；
// 绿色内框 = 计算域 nsize × msize；箭头指出左上角偏移 x+(nsize+2)+1。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1093
#let H = 713 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1093, 713), fill: white, stroke: none)

  // 含边界的灰色大矩形
  rc(P(32, 58), P(915, 520), fill: rgb("#d9d9d9"), stroke: 1.2pt + rgb("#555555"))
  // 内部绿色计算域
  rc(P(66, 90), P(884, 488), fill: rgb("#d5e8d4"), stroke: 1.2pt + rgb("#82b366"))

  // 顶部偏移标注与指向内框左上角的箭头
  tx(P(470, 22), "x + (nsize+2) + 1", size: 10pt)
  ln(P(420, 40), P(72, 88), thick: 1.4pt, arrow: true, scale: 0.75)

  // 右侧垂直尺寸：msize（内域高）与 msize+2（含边界高）
  ln(P(968, 90), P(968, 488), thick: 1pt)
  ln(P(958, 90), P(978, 90), thick: 1pt)
  ln(P(958, 488), P(978, 488), thick: 1pt)
  tx(P(950, 289), "msize", size: 10pt, anchor: "east")
  ln(P(1048, 58), P(1048, 520), thick: 1pt)
  ln(P(1038, 58), P(1058, 58), thick: 1pt)
  ln(P(1038, 520), P(1058, 520), thick: 1pt)
  tx(P(1040, 289), "msize + 2", size: 10pt, anchor: "east")

  // 底部水平尺寸：nsize 与 nsize+2
  ln(P(66, 590), P(884, 590), thick: 1pt)
  ln(P(66, 580), P(66, 600), thick: 1pt)
  ln(P(884, 580), P(884, 600), thick: 1pt)
  tx(P(475, 610), "nsize", size: 10pt)
  ln(P(32, 635), P(915, 635), thick: 1pt)
  ln(P(32, 625), P(32, 645), thick: 1pt)
  ln(P(915, 625), P(915, 645), thick: 1pt)
  tx(P(475, 660), "nsize + 2", size: 10pt)
})
