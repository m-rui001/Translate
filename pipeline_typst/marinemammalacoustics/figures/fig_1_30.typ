// 图 1.30：新泽西近海的孤立波包（示意）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1020
#let H = 882
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 近岸海图网格与孤立波包条纹
  box(P, 80, 60, 940, 800, fill: rgb("#eef4f7"), stroke: luma(80), sw: 0.8pt)
  // 海岸线（右侧浅色陆地区域）
  poly(P, ((760, 60), (940, 60), (940, 800), (800, 800), (830, 560), (790, 300)), fill: rgb("#e6e1d2"), stroke: luma(110), sw: 0.8pt)
  tx(P, 860, 430, "海岸", size: 9pt)
  // 孤立波包：成组弯曲条纹
  for i in range(0, 8) {
    let off = i * 34
    curve(P, ((220 + off, 180), (380 + off, 230), (520 + off, 260), (680 + off, 250), (800 + off, 215)), n: 10, paint: rgb("#333333"), thick: 1.2pt)
  }
  // 传播方向箭头
  arr(P, 150, 300, 330, 360, paint: red, thick: 1.2pt)
  tx(P, 210, 395, "孤子波包", size: 8pt, fill: red)
  // 经纬度刻度
  for k in range(0, 6) {
    let x = 80 + k * 172
    ln(P, ((x, 800), (x, 812)), thick: 0.7pt)
    tx(P, x, 832, str(39 + k * 1) + "°N", size: 8pt)
    let y = 60 + k * 148
    ln(P, ((80, y), (70, y)), thick: 0.7pt)
    tx(P, 62, y, str(-73 + k) + "°W", size: 8pt, anchor: "east")
  }
  tx(P, 510, 870, "经度", size: 9pt)
  tx(P, 35, 430, "纬度", size: 9pt, rot: -90deg)
})
