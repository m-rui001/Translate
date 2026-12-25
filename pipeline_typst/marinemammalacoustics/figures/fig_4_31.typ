// 图 4.31：Heaviside 海豚声音示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1133
#let H = 1254
#let u = 0.01077
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 4 组面板 (a)-(d)，每组含 ICI、频谱图、波形、功率谱
  let groups = (("(a) NBHF 咔嗒声串", 0, 0), ("(b) 觅食嗡嗡声", 1, 0), ("(c) 宽带咔嗒声串", 0, 1), ("(d) 爆发脉冲叫声", 1, 1))
  for (ci, (tag, col, row)) in groups.enumerate() {
    let x0 = 80 + col * 530
    let y0 = 30 + row * 600
    tx(P, x0, y0, tag, size: 9pt, anchor: "west", weight: "bold")
    // ICI 曲线
    sp-panel(P, x0, y0 + 20, x0 + 460, y0 + 90, xmin: 0, xmax: 1.2, ymin: 0, ymax: 60, xt: (), yt: (0, 30, 60), yl: ("0", "30", "60"), xlab: none, ylab: "ICI（ms）", gray: false, fs: 5pt)
    curve(P, ((x0 + 10, y0 + 50), (x0 + 100, y0 + 40 + ci * 5), (x0 + 250, y0 + 45 - ci * 4), (x0 + 380, y0 + 35 + ci * 3), (x0 + 440, y0 + 20 + ci * 6)), n: 8, paint: ink, thick: 0.9pt)
    // 频谱图
    sp-panel(P, x0, y0 + 130, x0 + 460, y0 + 260, xmin: 0, xmax: 1.2, ymin: 0, ymax: 300, xt: (0, 0.6, 1.2), xl: ("0", "0.6", "1.2"), yt: (0, 150, 300), yl: ("0", "150", "300"), xlab: "时间 (s)", ylab: "频率 (kHz)", gray: true, fs: 5pt)
    // 频谱图里的能量带
    if ci == 0 { for j in range(0, 22) { let xx = x0 + 15 + j * 20; ln(P, ((xx, y0 + 250), (xx, y0 + 150)), paint: luma(60), thick: 2pt) } }
    else if ci == 1 { box(P, x0 + 150, y0 + 185, x0 + 430, y0 + 220, fill: luma(90).transparentize(35%), stroke: none) }
    else if ci == 2 { for j in range(0, 18) { let xx = x0 + 20 + j * 24; ln(P, ((xx, y0 + 250), (xx, y0 + 90)), paint: luma(60), thick: 2pt) } }
    else { box(P, x0 + 40, y0 + 170, x0 + 430, y0 + 215, fill: luma(80).transparentize(35%), stroke: none) }
    // 波形与功率谱
    sp-panel(P, x0, y0 + 300, x0 + 220, y0 + 390, xmin: -100, xmax: 200, ymin: -1, ymax: 1, xt: (-100, 0, 200), xl: ("−100", "0", "200"), yt: (), yl: (), xlab: "时间 (μs)", ylab: "振幅", gray: false, fs: 5pt)
    let wf = ()
    for i in range(0, 90) {
      let t = i / 89 * 300 - 100
      let v = calc.exp(-calc.pow(t / 40, 2)) * calc.sin(t * 0.12)
      wf = wf + ((x0 + (t + 100) / 300 * 220, y0 + 345 - v * 35),)
    }
    ln(P, wf, paint: ink, thick: 0.8pt)
    sp-panel(P, x0 + 250, y0 + 300, x0 + 460, y0 + 390, xmin: 0, xmax: 300, ymin: -40, ymax: 10, xt: (0, 150, 300), xl: ("0", "150", "300"), yt: (-40, 0), yl: ("−40", "0"), xlab: "频率 (kHz)", ylab: "功率 (dB)", gray: false, fs: 5pt)
    curve(P, ((x0 + 260, y0 + 380), (x0 + 310, y0 + 330), (x0 + 350, y0 + 315), (x0 + 390, y0 + 340), (x0 + 450, y0 + 385)), n: 8, paint: ink, thick: 1pt)
  }
})
