// 图 2.58 —— 单倍型拷贝模型：下一个单倍型由已有单倍型镶嵌拷贝，偶有突变和重组
// 原图 3861×1311，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3861
#let H = 1311
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#2b34c9")
  let gr = rgb("#2fa548")
  let rd = rgb("#e04a3a")
  let o = rgb("#222222")
  let h = 9.5pt
  // 标题
  txt(30, 180, "K", size: 12.7pt, anchor: "west")
  txt(30, 380, "观测", size: 12.7pt, anchor: "west")
  txt(30, 590, "单倍型", size: 12.7pt, anchor: "west")
  pl(((300, 60), (330, 80), (330, 760), (300, 780)), stroke: st(o, 4pt))
  // 8 行单倍型
  let rows = (
    "A—C—C———G———A—T———A———C——G———A—A—T",
    "A—C—C———G———A—T———G———T———G———A—T—T",
    "A—C—C———G———A—T———G———T———G———A—T—T",
    "A—C—C———A———A—T———G———T———A———A—T—T",
    "G—C—C———A———T—A———G———T———A———G—T—G",
    "G—C—A———A———T—A———G———T———A———G—A—G",
    "G—C—C———G———T—A———A———C———G———A—T—T",
    "A—C—C———G———T—A———A———C———G———A—T—T",
  )
  for (i, r) in rows.enumerate() {
    txt(360, 90 + i * 88, r, size: 11.4pt, anchor: "west", fill: o)
  }
  // 红框拷贝区域
  let box1 = (370, 40, 1780, 105)
  rect(box1.at(0), box1.at(1), box1.at(2), box1.at(3), stroke: st(rd, 3pt))
  rect(1810, 300, 3060, 370, stroke: st(rd, 3pt))
  // 红色竖条 COPYING
  ln((1120, 110), (1120, 660), stroke: st(rd, 3.4pt), mark: (end: "stealth", scale: 0.7, fill: rd))
  ln((2300, 360), (2300, 660), stroke: st(rd, 3.4pt), mark: (end: "stealth", scale: 0.7, fill: rd))
  arr((1240, 650), (2220, 650), col: rd, t: 2.4pt, scale: 0.6, both: true)
  txt(1740, 700, "复制", size: 11.4pt, fill: rd)
  // 下一单倍型
  txt(30, 1000, "下一代", size: 12.7pt, anchor: "west")
  txt(30, 1130, "单倍型", size: 12.7pt, anchor: "west")
  let nx = "A—T—C———G———A—T—G———T——A———G—A—G"
  txt(600, 1050, nx, size: 12.7pt, anchor: "west", fill: bl)
  // 突变 T 绿色
  txt(1640, 1080, "突变", size: 11.4pt, fill: gr)
  curve(((1560, 1140), (1520, 1120), (1450, 1085), (1250, 1060)), stroke: st(gr, 3pt), mark: (end: "stealth", scale: 0.6, fill: gr))
  txt(1150, 1030, "T", size: 12.7pt, fill: gr)
  // 重组红色波浪
  curve(((2320, 900), (2330, 960), (2320, 1010), (2330, 1070), (2320, 1130)), stroke: st(rd, 3pt))
  txt(2420, 1120, "重组", size: 11.4pt, fill: rd)
  curve(((2380, 1180), (2340, 1140), (2320, 1100)), stroke: st(rd, 3pt), mark: (end: "stealth", scale: 0.6, fill: rd))
  txt(360, 1250, "T", size: 12.7pt, fill: gr)
  curve(((420, 1280), (460, 1260), (520, 1230), (620, 1230)), stroke: st(gr, 3pt), mark: (end: "stealth", scale: 0.6, fill: gr))
})
