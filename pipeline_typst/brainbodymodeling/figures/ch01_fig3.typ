// =============================================================
// 图 ch01_fig3 —— TTFields 剂量高低分组的总体生存 Kaplan-Meier 曲线
// 原图：ch01_fig3.jpg（1200×1015）
// 说明：数值曲线按原图像素位置手工量取；坐标轴/刻度/图例逐项还原。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 1015
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let blue = rgb("#3b5b9a"); let red = rgb("#a52a2a")
  let m = mapf(250, 15, 1190, 610, (0, 36), (0.1, 1.0))
  axes(k, 250, 15, 1190, 610, (0, 36), (0.1, 1.0), xticks: (0,6,12,18,24,30,36), yticks: (0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1.0), xlabel: "总生存期（月）", ylabel: "生存概率", label-size: 9.3pt, tick-size: 8.7pt, ylab-pad: 110, xlab-pad: 55)
  // 低剂量组（蓝）：阶梯曲线
  dline(k, m, (0,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,20,21,22,24,25,26,27,28,30,31,32,33,34,35,36), (1,1,0.99,0.97,0.95,0.91,0.90,0.84,0.76,0.72,0.68,0.67,0.63,0.60,0.59,0.56,0.55,0.54,0.49,0.44,0.42,0.36,0.35,0.33,0.31,0.29,0.26,0.25,0.25,0.23,0.23,0.21,0.20), col: blue, t: 1.7pt)
  // 高剂量组（暗红）
  dline(k, m, (0,2,4,6,8,10,12,13,14,15,16,17,18,20,21,22,24,25,26,27,28,30,31,32,33,34,35,36), (1,0.99,0.97,0.95,0.94,0.90,0.82,0.74,0.72,0.68,0.66,0.62,0.60,0.57,0.53,0.50,0.47,0.44,0.43,0.42,0.40,0.39,0.38,0.37,0.36,0.32,0.32,0.28), col: red, t: 1.7pt)
  // 图例
  ln((830, 55), (866, 55), stroke: st(blue, 1.5pt)); txt(880, 55, "<0.770 (mW/cm³)", size: 8.7pt, anchor: "west")
  ln((830, 95), (866, 95), stroke: st(red, 1.5pt)); txt(880, 95, "≥0.770 (mW/cm³)", size: 8.7pt, anchor: "west")
  txt(760, 145, "HR = 0.611 (95% CI 0.457, 0.817)", size: 8.7pt)
  txt(760, 190, "对数秩 p = 0.0032", size: 8.7pt)
  // 风险表
  let rows = (("0", "180", "130", "102", "72", "42", "26"), ("0", "142", "124", "100", "68", "42", "28"))
  let xlab = (0, 6, 12, 18, 24, 30, 36)
  let xpx = (280, 410, 550, 700, 835, 980, 1115)
  for j in range(7) {
    txt(xpx.at(j), 680, rows.at(0).at(j), size: 8.7pt, fill: blue)
    txt(xpx.at(j), 725, rows.at(1).at(j), size: 8.7pt, fill: red)
  }
  txt(140, 680, "<0.770 (mW/cm³):", size: 8.7pt, fill: blue, anchor: "east")
  txt(140, 725, "≥0.770 (mW/cm³):", size: 8.7pt, fill: red, anchor: "east")
  txt(490, 815, "患者数", size: 8.7pt); txt(640, 815, "事件数", size: 8.7pt); txt(770, 815, "删失数", size: 8.7pt); txt(930, 815, "中位 OS", size: 8.7pt); txt(1105, 815, "95% CI", size: 8.7pt)
  txt(140, 865, "<0.770 (mW/cm³):", size: 8.7pt, fill: blue, anchor: "east")
  txt(140, 910, "≥0.770 (mW/cm³):", size: 8.7pt, fill: red, anchor: "east")
  for (row, col, y) in ((( "192","150","42","20.43","16.63, 22.73"), blue, 865), (("148","96","52","25.23","21.70, 30.47"), red, 910)) {
    for j in range(5) { txt((490,640,770,930,1105).at(j), y, row.at(j), size: 8.7pt, fill: col) }
  }
})
