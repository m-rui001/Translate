// 图 7.4：圈养海牛个体发声辨别力随时间变化结果
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 817
#let H = 966
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // A: 2014，B: 2015；散点 + 顶端 miniature 频谱
  let panels = (("A: 2014", 55, 200), ("B: 2015", 500, 640))
  for (k, (tag, ylab, y0)) in panels.enumerate() {
    let y1 = y0 + 380
    sp-panel(P, 230, y0, 760, y1, xmin: -5, xmax: 5, ymin: -5, ymax: 5, xt: (-4, -2, 0, 2, 4), xl: ("−5", "−3", "0", "3", "5"), yt: (-4, -2, 0, 2, 4), yl: ("−5", "−3", "0", "3", "5"), gray: false)
    tx(P, 150, y0 - 20, tag, size: 11pt, anchor: "west")
    // 个体散点与标签
    let subj = (("Zoro", -2.2, 0.4, grn), ("Herbert", 1.4, 0.7, red), ("Mara", 2.4, -2.9, blu), ("C", 0.8, 1.2, red), ("D", 0.2, -0.5, red))
    for (nm, xx, yy, col) in subj {
      if str(yy) != "" {
        let px = 230 + (xx + 5) / 10 * 530
        let py = y1 - (yy + 5) / 10 * 380
        circ(P, px, py, 4.5, fill: col, stroke: ink, sw: 0.5pt)
        tx(P, px + 8, py - 8, nm, size: 8pt, anchor: "west", fill: col)
      }
    }
    // 顶端 3 个 miniature 频谱
    for j in range(0, 3) {
      let mx = 330 + j * 155
      sp-panel(P, mx, y0 - 160, mx + 130, y0 - 30, xmin: 0, xmax: 1, ymin: 0, ymax: 14, xt: (0, 0.5, 1), xl: ("0", "0.5", "1"), yt: (0, 4, 8, 12), yl: ("0", "4", "8", "12"), gray: false, fs: 5pt)
      for h in range(0, 4) {
        ln(P, ((mx + 15, y0 - 45 - h * 18), (mx + 100, y0 - 45 - h * 18)), paint: luma(60), thick: 2.4pt)
      }
    }
  }
})
