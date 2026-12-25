// 图 5.26：威德尔海豹声类型频谱图示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 1400
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 多个小面板：T1–T11, R1–R3, C1–C4, P1–P5, M1, E1, G2, A1, K2, Z1–Z2, L1
  let names = ("T1", "T2", "T3", "T4", "T5", "T6", "T7", "T8", "T9", "T10", "T11", "M1", "R1", "R2", "R3", "C1", "C2", "C3", "C4", "P1", "P2", "P3", "P4", "P5", "H1", "E1", "G2", "A1", "K2", "Z1", "Z2", "L1")
  for (k, nm) in names.enumerate() {
    let col = calc.rem(k, 6)
    let row = calc.floor(k / 6)
    let x0 = 40 + col * 135
    let y0 = 40 + row * 215
    sp-panel(P, x0, y0 + 12, x0 + 120, y0 + 135, xmin: 0, xmax: 5, ymin: 0, ymax: 30, xt: (), yt: (0, 15, 30), yl: ("0", "15", "30"), xlab: none, ylab: none, gray: true, streak: 8, fs: 4pt)
    tx(P, x0 + 4, y0 + 2, nm, size: 6pt, anchor: "west", weight: "bold")
    // 简化的声型轮廓
    let r = calc.rem(k, 5)
    if r == 0 { curve(P, ((x0 + 10, y0 + 110), (x0 + 40, y0 + 60), (x0 + 90, y0 + 90)), n: 6, paint: luma(55), thick: 3pt) }
    else if r == 1 { curve(P, ((x0 + 10, y0 + 60), (x0 + 50, y0 + 80), (x0 + 100, y0 + 110)), n: 6, paint: luma(55), thick: 3pt) }
    else if r == 2 { ln(P, ((x0 + 15, y0 + 80), (x0 + 105, y0 + 80)), paint: luma(55), thick: 3pt) }
    else if r == 3 { for j in range(0, 8) { let xx = x0 + 15 + j * 12; ln(P, ((xx, y0 + 120), (xx, y0 + 40)), paint: luma(65), thick: 2pt) } }
    else { box(P, x0 + 25, y0 + 60, x0 + 95, y0 + 95, fill: luma(85).transparentize(40%), stroke: none) }
  }
  tx(P, 760, 580, "频率 (kHz)", size: 8pt, rot: -90deg)
  tx(P, 720, 1360, "时间 (s)", size: 8pt)
})
