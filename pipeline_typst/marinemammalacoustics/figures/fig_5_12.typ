// 图 5.12：南美海狗叫声频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 877
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 17 幅小频谱图 (a)–(q)，3 行排列
  let tags = ("a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 6)
    let row = calc.floor(k / 6)
    let x0 = 75 + col * 175
    let y0 = 45 + row * 265
    sp-panel(P, x0, y0, x0 + 150, y0 + 165, xmin: 0, xmax: 12, ymin: 0, ymax: 8, xt: (0, 6, 12), xl: ("0", "6", "12"), yt: (0, 4, 8), yl: ("0", "4", "8"), xlab: if row == 2 { "时间 (s)" } else { none }, ylab: if col == 0 { "频率 (kHz)" } else { none }, gray: true, fs: 5pt)
    tx(P, x0 + 5, y0 - 6, tag, size: 7pt, anchor: "west")
    if k < 4 { for j in range(0, 5) { let xx = x0 + 20 + j * 24; ln(P, ((xx, y0 + 20), (xx, y0 + 145)), paint: luma(60), thick: 2pt) } }
    else if k < 8 { for j in range(0, 4) { box(P, x0 + 20 + j * 32, y0 + 60, x0 + 45 + j * 32, y0 + 150, fill: luma(80).transparentize(35%), stroke: none) } }
    else if k < 12 { curve(P, ((x0 + 15, y0 + 140), (x0 + 55, y0 + 90), (x0 + 90, y0 + 100), (x0 + 130, y0 + 60)), n: 8, paint: luma(55), thick: 4pt) }
    else if k < 15 { for j in range(0, 3) { curve(P, ((x0 + 20 + j * 42, y0 + 150), (x0 + 35 + j * 42, y0 + 90), (x0 + 50 + j * 42, y0 + 150)), n: 5, paint: luma(55), thick: 3pt) } }
    else { for j in range(0, 4) { let xx = x0 + 25 + j * 28; ln(P, ((xx, y0 + 25), (xx, y0 + 140)), paint: luma(70), thick: 2pt) } }
  }
})
