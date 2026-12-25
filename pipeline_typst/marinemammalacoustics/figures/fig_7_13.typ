// 图 7.13：安的列斯海牛叫声连续体频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 673
#let H = 1400
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 5 行 × 4 列小面板（20 个区域/个体）
  let rows = ("Skeete (female calf)", "Cedric (female calf)", "Mahtola (female subadult)", "Xiquita (male calf)", "Amague (male calf)")
  for (r, rname) in rows.enumerate() {
    tx(P, 55, 60 + r * 260 + 120, rname, size: 7pt, rot: -90deg)
    for c in range(0, 4) {
      let x0 = 85 + c * 145
      let y0 = 55 + r * 260
      sp-panel(P, x0, y0, x0 + 120, y0 + 205, xmin: 0, xmax: 0.5, ymin: 0, ymax: 10, xt: (0, 0.25, 0.5), xl: ("0", "0.25", "0.5"), yt: (0, 5, 10), yl: ("0", "5", "10"), gray: true, streak: 8, fs: 4pt)
      // 叫声轮廓：从简单谐波到复杂/混沌
      let complex = r * 4 + c
      if complex < 6 {
        for h in range(0, 4) { ln(P, ((x0 + 12, y0 + 190 - h * 30), (x0 + 100, y0 + 185 - h * 30)), paint: luma(55), thick: 2pt) }
      } else if complex < 13 {
        for h in range(0, 5) { curve(P, ((x0 + 10, y0 + 190 - h * 26), (x0 + 50, y0 + 150 - h * 24), (x0 + 90, y0 + 150 - h * 22), (x0 + 112, y0 + 180 - h * 24)), n: 6, paint: luma(55), thick: 2pt) }
      } else {
        box(P, x0 + 15, y0 + 70, x0 + 105, y0 + 170, fill: luma(100).transparentize(50%), stroke: none)
        for h in range(0, 8) { ln(P, ((x0 + 15, y0 + 80 + h * 11), (x0 + 105, y0 + 80 + h * 11)), paint: luma(55), thick: 1.4pt) }
      }
    }
  }
})
