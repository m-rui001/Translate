// 吸引子盆地（能量景观）示意：粉色漏斗面 + 轨迹线与吸引子状态标注
#set page(width: 12cm, height: 8.69cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 359
#let H = 260
#let K = kit(W, H, wcm: 12.0)
#let (P, curve, arr, txt, pl) = (K.P, K.curve, K.arr, K.txt, K.pl)
#let ar = arr
// 漏斗外沿（椭圆）与下凹曲面
#let ell(cx, cy, rx, ry, fill: none, stroke: none) = {
  draw.circle(P(cx, cy), radius: rx * K.u, fill: fill, stroke: stroke)
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 坐标轴（左前能量轴、右下 state x、左上 state y）
  arr((74, 138), (74, 32), scale: 0.5)
  arr((74, 182), (228, 228), scale: 0.5)
  arr((74, 182), (118, 222), scale: 0.5)
  txt(56, 86, [能量], angle: -90deg, size: 9pt)
  txt(142, 220, [状态 x], size: 9pt)
  txt(120, 150, [状态 y], size: 9pt, angle: -36deg)
  // 盆地曲面：外沿大椭圆 + 中央漏斗
  for i in range(3) {
    let rx = 142 - i * 22
    let ry = 42 - i * 6
    draw.circle(P(160, 120 + i * 8), radius: rx * K.u, fill: none, stroke: st(rgb("#9a3aa8"), 1.1pt))
  }
  // 下凹漏斗边界与中心点
  curve(((128, 112), (140, 150), (160, 178), (180, 150), (192, 112)), stroke: st(rgb("#9a3aa8"), 1.2pt), fill: rgb("#d22acd55"), close: true)
  draw.circle(P(160, 162), radius: 4 * K.u, fill: rgb("#7a1b86"), stroke: none)
  // 轨迹（黑色）从左侧盆沿绕入中心
  curve(((110, 112), (128, 108), (150, 104), (164, 112), (158, 130), (146, 145), (160, 162)), stroke: st(ink, 1.4pt))
  // 标注
  txt(160, 26, [吸引子盆地], size: 10pt, anchor: "start")
  arr((118, 34), (112, 80), t: 0.7pt, scale: 0.45)
  arr((192, 34), (198, 80), t: 0.7pt, scale: 0.45)
  txt(156, 72, [轨迹], size: 10pt, angle: -8deg)
  arr((182, 76), (168, 98), t: 0.7pt, scale: 0.45)
  txt(224, 176, [吸引子状态], size: 10pt, anchor: "start")
  arr((220, 176), (176, 164), t: 0.9pt, scale: 0.5)
})
