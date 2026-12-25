// 图 1.26：楔形问题示意图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 506
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 空气–水–海底楔形波导几何示意
  // 海水楔形区域
  poly(P, ((70, 85), (760, 250), (760, 390), (70, 300)), fill: rgb("#dcebf2"), stroke: luma(50), sw: 0.8pt)
  // 空气层
  poly(P, ((70, 30), (760, 250), (70, 85)), fill: rgb("#f2f2f2"), stroke: luma(50), sw: 0.8pt)
  // 海底
  poly(P, ((70, 300), (760, 390), (760, 470), (70, 400)), fill: rgb("#d8cbb4"), stroke: luma(50), sw: 0.8pt)
  tx(P, 140, 55, "空气", size: 10pt)
  tx(P, 400, 175, "水", size: 10pt)
  tx(P, 400, 360, "海底", size: 10pt)
  // 声源与接收点
  circ(P, 150, 125, 7, fill: red, stroke: none)
  tx(P, 150, 155, "声源", size: 8pt)
  circ(P, 690, 250, 7, fill: blu, stroke: none)
  tx(P, 690, 225, "接收器", size: 8pt)
  // 声线与反射路径
  curve(P, ((150, 125), (280, 190), (420, 240), (560, 260), (690, 250)), n: 8, paint: red, thick: 1pt)
  // 楔角标记
  ln(P, ((70, 300), (330, 300)), paint: luma(90), thick: 0.7pt, dash: "dashed")
  tx(P, 220, 320, "φ", size: 10pt)
  // 坐标箭头与标注
  arr(P, 70, 470, 760, 470)
  tx(P, 415, 492, "距离 (km)", size: 9pt)
  arr(P, 40, 470, 40, 50)
  tx(P, 22, 255, "深度 (m)", size: 9pt, rot: -90deg)
})
