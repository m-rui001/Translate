// 图 5.25：雄性豹海豹水下声类型频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 984
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 12 个面板，2 列 × 6 行
  let names = ("咆哮", "高双颤音", "鼻喷", "中单颤音", "喷气", "低降颤音", "鸣叫", "低双颤音", "低吼", "带单颤音的鸣叫", "喷鼻", "重击脉冲")
  for (k, nm) in names.enumerate() {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 85 + col * 390
    let y0 = 55 + row * 150
    sp-panel(P, x0, y0 + 18, x0 + 320, y0 + 125, xmin: 0, xmax: 3, ymin: 0, ymax: 4, xt: (0, 1, 2, 3), xl: ("0", "1", "2", "3"), yt: (0, 2, 4), yl: ("0", "2", "4"), xlab: if row == 5 { "持续时间 (s)" } else { none }, ylab: if col == 0 { "频率 (kHz)" } else { none }, gray: true, streak: 12, fs: 5pt)
    tx(P, x0, y0, nm, size: 7pt, anchor: "west", weight: "bold")
    if k == 0 { for j in range(0, 14) { ln(P, ((x0 + 30 + j * 9, y0 + 120), (x0 + 30 + j * 9, y0 + 50)), paint: luma(55), thick: 2pt) } }
    else if k == 1 { box(P, x0 + 30, y0 + 45, x0 + 280, y0 + 90, fill: luma(80).transparentize(40%), stroke: none) }
    else if k == 2 { box(P, x0 + 90, y0 + 70, x0 + 150, y0 + 105, fill: luma(80).transparentize(40%), stroke: none) }
    else if k == 3 { box(P, x0 + 70, y0 + 50, x0 + 270, y0 + 85, fill: luma(80).transparentize(40%), stroke: none) }
    else if k == 4 { box(P, x0 + 70, y0 + 50, x0 + 130, y0 + 115, fill: luma(70).transparentize(40%), stroke: none) }
    else if k == 5 { box(P, x0 + 80, y0 + 80, x0 + 270, y0 + 100, fill: luma(85).transparentize(40%), stroke: none) }
    else if k == 6 { ln(P, ((x0 + 150, y0 + 90), (x0 + 220, y0 + 90)), paint: luma(60), thick: 4pt) }
    else if k == 7 { box(P, x0 + 80, y0 + 55, x0 + 270, y0 + 105, fill: luma(85).transparentize(40%), stroke: none) }
    else if k == 8 { for j in range(0, 5) { let yy = y0 + 100 - j * 8; ln(P, ((x0 + 90, yy), (x0 + 260, yy)), paint: luma(60), thick: 2pt) } }
    else if k == 9 { box(P, x0 + 50, y0 + 85, x0 + 240, y0 + 100, fill: luma(85).transparentize(40%), stroke: none) }
    else if k == 10 { for j in range(0, 4) { let xx = x0 + 120 + j * 35; curve(P, ((xx, y0 + 110), (xx + 10, y0 + 50), (xx + 20, y0 + 110)), n: 5, paint: luma(60), thick: 3pt) } }
    else { for j in range(0, 8) { let xx = x0 + 100 + j * 22; ln(P, ((xx, y0 + 115), (xx, y0 + 70)), paint: luma(65), thick: 3pt) } }
  }
})
