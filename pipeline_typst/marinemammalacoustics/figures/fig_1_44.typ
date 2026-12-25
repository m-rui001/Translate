// 图 1.44：三种模型计算的噪声级随垂直（俯仰）角的变化
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 952
#let H = 524
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 坐标轴：横轴垂直角 −90°–90°，纵轴噪声级 40–80 dB
  let x0 = 105
  let x1 = 900
  let y0 = 40
  let y1 = 420
  let fx(a) = x0 + (a + 90) / 180 * (x1 - x0)
  let fy(v) = y1 - (v - 40) / 40 * (y1 - y0)
  box(P, x0, y0, x1, y1, fill: white, stroke: luma(40), sw: 0.8pt)
  for a in rstep(-90, 91, 30) {
    let xx = fx(a)
    ln(P, ((xx, y0), (xx, y1)), paint: luma(210), thick: 0.5pt)
    ln(P, ((xx, y1), (xx, y1 + 8)), thick: 0.7pt)
    tx(P, xx, y1 + 24, str(a) + "°", size: 8pt)
  }
  for v in rstep(40, 81, 10) {
    let yy = fy(v)
    ln(P, ((x0, yy), (x1, yy)), paint: luma(210), thick: 0.5pt)
    ln(P, ((x0, yy), (x0 - 8, yy)), thick: 0.7pt)
    tx(P, x0 - 14, yy, str(v), size: 8pt, anchor: "east")
  }
  tx(P, 502, y1 + 54, "垂直角 (°)", size: 10pt)
  tx(P, 38, 230, "噪声级 (dB re 1 μPa²/Hz)", size: 9pt, rot: -90deg)
  // 三种模型的角分布曲线
  curve(P, ((105, 330), (250, 280), (400, 220), (500, 200), (600, 230), (750, 290), (900, 340)), n: 10, paint: rgb("#1f4e9c"), thick: 1.5pt)
  curve(P, ((105, 300), (250, 250), (400, 210), (500, 195), (600, 215), (750, 265), (900, 315)), n: 10, paint: rgb("#c0392b"), thick: 1.5pt, dash: "dashed")
  curve(P, ((105, 360), (250, 310), (400, 250), (500, 235), (600, 260), (750, 320), (900, 370)), n: 10, paint: rgb("#2e8b57"), thick: 1.5pt)
  // 图例
  for (i, (lab, col, dash)) in (("模型 A", rgb("#1f4e9c"), none), ("模型 B", rgb("#c0392b"), "dashed"), ("模型 C", rgb("#2e8b57"), none)).enumerate() {
    let yy = 70 + i * 30
    ln(P, ((700, yy), (760, yy)), paint: col, thick: 1.2pt, dash: dash)
    tx(P, 770, yy, lab, size: 8pt, anchor: "west")
  }
})
