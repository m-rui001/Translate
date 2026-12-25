// 图 1.46：全球虚拟噪声源网格与径向扇形示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 881
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 二维平面网格：噪声源按规则网格布置，每个源发出一组径向扇形
  let x0 = 110
  let x1 = 1080
  let y0 = 60
  let y1 = 760
  let fx(v) = x0 + v / 10000 * (x1 - x0)
  let fy(v) = y1 - v / 4000 * (y1 - y0)
  box(P, x0, y0, x1, y1, fill: rgb("#f7f7f7"), stroke: luma(40), sw: 0.8pt)
  for v in rstep(0, 10001, 2000) {
    let xx = fx(v)
    ln(P, ((xx, y0), (xx, y1)), paint: luma(215), thick: 0.5pt)
    tx(P, xx, y1 + 22, str(v), size: 8pt)
  }
  for v in rstep(0, 4001, 1000) {
    let yy = fy(v)
    ln(P, ((x0, yy), (x1, yy)), paint: luma(215), thick: 0.5pt)
    tx(P, x0 - 12, yy, str(v), size: 8pt, anchor: "east")
  }
  tx(P, 600, y1 + 50, "距离 x (km)", size: 10pt)
  tx(P, 45, 410, "距离 y (km)", size: 10pt, rot: -90deg)
  // 蓝色三角形网格（噪声源）
  for (ix, iy) in ((0, 0), (1, 0), (2, 0), (0, 1), (1, 1), (2, 1), (0, 2), (1, 2), (2, 2), (3, 1), (3, 0), (4, 1), (1, 3), (2, 3), (3, 2)) {
    let xx = fx(1000 + ix * 1800)
    let yy = fy(1000 + iy * 900)
    if yy > y0 + 10 and yy < y1 - 10 {
      poly(P, ((xx, yy - 8), (xx - 7, yy + 6), (xx + 7, yy + 6)), fill: blu, stroke: none)
    }
  }
  // 原点处红色径向扇形
  for k in range(0, 13) {
    let ang = (-80 + k * 13) * calc.pi / 180
    ln(P, ((fx(0), fy(0)), (fx(0) + 260 * calc.cos(ang), fy(0) - 260 * calc.sin(ang))), paint: red, thick: 0.8pt)
  }
  circ(P, fx(0), fy(0), 7, fill: red, stroke: none)
  tx(P, fx(0) + 40, fy(0) + 22, "虚源", size: 8pt, fill: red, anchor: "west")
})
