// 图 4.43：抹香鲸 coda 节律方言示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 1203
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 4 组：1a/1b/2a/2b，各含波形与频谱图
  let rows = (("1a", 0), ("1b", 1), ("2a", 2), ("2b", 3))
  for (k, (tag, row)) in rows.enumerate() {
    let y0 = 35 + row * 285
    // 波形
    sp-panel(P, 90, y0, 520, y0 + 90, xmin: 0, xmax: 9, ymin: -20, ymax: 30, xt: (), yt: (-20, 0, 20), yl: ("−20", "0", "20"), xlab: none, ylab: "相对振幅", gray: false, fs: 5pt, title: tag)
    for (t) in if row == 0 or row == 1 { (1.0, 4.3, 5.2, 8.1) } else { (1.9, 2.3, 2.7, 6.6, 7.0, 7.4) } {
      let xx = 90 + t / 9 * 430
      ln(P, ((xx, y0 + 60), (xx, y0 + 15), (xx + 3, y0 + 60)), paint: ink, thick: 1pt)
      ln(P, ((xx + 4, y0 + 60), (xx + 4, y0 + 80), (xx + 7, y0 + 60)), paint: ink, thick: 1pt)
    }
    // 频谱
    sp-panel(P, 90, y0 + 105, 520, y0 + 230, xmin: 0, xmax: 9, ymin: 0, ymax: 22, xt: (0, 2, 4, 6, 8), xl: ("0", "2", "4", "6", "8"), yt: (0, 5, 10, 15, 20), yl: ("0", "5", "10", "15", "20"), xlab: if row == 3 { "时间 (s)" } else { none }, ylab: "频率 (kHz)", gray: true, fs: 5pt)
    for (t) in if row == 0 or row == 1 { (1.0, 4.3, 5.2, 8.1) } else { (1.9, 2.3, 2.7, 6.6, 7.0, 7.4) } {
      let xx = 90 + t / 9 * 430
      ln(P, ((xx, y0 + 220), (xx, y0 + 120)), paint: luma(55), thick: 2.4pt)
    }
    // 右侧说明（子图编号）
    tx(P, 540, y0 + 40, if calc.rem(row, 2) == 0 { "a" } else { "b" }, size: 9pt)
  }
})
