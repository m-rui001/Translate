// PBWM 生物架构：Sensory Input、Motor Output、Posterior Cortex、PFC、SNc、Basal Ganglia
#set page(width: 13cm, height: 8.22cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(405, 256, wcm: 13.0)
#let (P, txt, rect, ln, arr, dash) = (K.P, K.txt, K.rect, K.ln, K.arr, K.dash)
#let blue = rgb("#1a3fd0")
#let red = rgb("#c62828")
#let mag = rgb("#9c1fa8")
#context canvas({
  draw.rect(P(0,0), P(405,256), fill: white, stroke: none)
  // 顶部两个蓝框
  rect(20, 14, 155, 60, fill: white, stroke: st(blue, 1.6pt)); txt(87, 38, [感觉输入], size: 10pt)
  rect(250, 14, 390, 60, fill: white, stroke: st(blue, 1.6pt)); txt(320, 38, [运动输出], size: 10pt)
  // 中部：Posterior Cortex 蓝框
  rect(70, 78, 250, 132, fill: white, stroke: st(blue, 1.6pt)); txt(160, 98, [后部皮层：], size: 10pt); txt(160, 114, [输入/输出映射], size: 10pt)
  // PFC 红框
  rect(265, 84, 385, 150, fill: white, stroke: st(red, 1.6pt)); txt(325, 100, [PFC：情境、], size: 9pt); txt(325, 116, [目标等], size: 9pt)
  // Basal Ganglia 红框
  rect(265, 166, 385, 222, fill: white, stroke: st(red, 1.6pt)); txt(325, 188, [基底神经节], size: 9pt); txt(325, 202, [（去抑制）], size: 9pt)
  // SNc 紫框
  rect(40, 172, 170, 238, fill: white, stroke: st(mag, 1.2pt)); txt(105, 190, [SNc], size: 9pt); txt(105, 204, [（位相性 DA）], size: 8pt)
  // 连接箭头
  arr((87, 60), (110, 78), col: blue, t: 1.2pt, scale: 0.4)
  arr((250, 96), (265, 96), col: red, t: 1.2pt, scale: 0.35)
  arr((250, 118), (265, 118), col: red, t: 1.2pt, scale: 0.35)
  arr((250, 78), (300, 60), col: blue, t: 1.2pt, scale: 0.4)
  arr((320, 60), (250, 104), col: blue, t: 1.2pt, scale: 0.4)
  arr((325, 150), (325, 166), col: red, t: 1.2pt, scale: 0.4)
  arr((340, 166), (340, 150), col: red, t: 1.2pt, scale: 0.4)
  txt(352, 160, [（门控）], size: 7pt, anchor: "start")
  // SNc 到 PFC 调制（紫）
  arr((170, 190), (265, 140), col: mag, t: 1.0pt, scale: 0.4)
  arr((265, 190), (170, 210), col: mag, t: 1.0pt, scale: 0.4)
  txt(190, 240, [（调制）], size: 7pt, fill: mag)
  // Sensory -> SNc
  arr((60, 60), (60, 172), col: mag, t: 1.0pt, scale: 0.4)
})
