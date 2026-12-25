// ============================================================
//  图 18.3（原 ch18_fig3.png） 营养状况各评估指标对营养不良进展的
//  敏感性：摄入减少→储备耗竭→功能丧失→明确疾病/死亡；
//  下方蓝色楔形示各方法的敏感性由高到低。
//  原图 1046×750；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1046
#let H = 750
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let blue = rgb("#1f5f9e")
  let brown = rgb("#8c3b2e")

  // ---------- 标题 ----------
  txt(520, 25, [营养状况测量指标的敏感性], size: 15.0pt, weight: "bold", fill: blue)

  // ---------- 顶部说明 ----------
  txt(520, 85, text(style: "italic", weight: "bold")[随时间适应], size: 11.0pt, fill: blue)
  txt(520, 130, [对膳食不足的适应], size: 10.6pt)
  txt(165, 155, text(style: "italic")[营养状况的连续谱], size: 10.4pt)
  txt(165, 185, [营养状况], size: 10.4pt)

  // ---------- 营养状况连续谱（棕色大括号）----------
  bez((290, 170), (360, 170), (530, 184), (560, 194), stroke: st(brown, 1.8pt))
  bez((560, 194), (590, 184), (760, 170), (835, 170), stroke: st(brown, 1.8pt))

  // ---------- 四个阶段 ----------
  txt(322, 222, [摄入], size: 10.4pt)
  txt(322, 250, [减少], size: 10.4pt, style: "italic")
  arr((390, 250), (428, 250), ink: blue, t: 2.2pt, scale: 0.55)
  txt(510, 222, [储备], size: 10.4pt)
  txt(510, 250, [耗竭], size: 10.4pt, style: "italic")
  arr((580, 250), (622, 250), ink: blue, t: 2.2pt, scale: 0.55)
  txt(735, 222, [功能], size: 10.4pt)
  txt(735, 250, [丧失], size: 10.4pt, style: "italic")
  arr((800, 250), (845, 250), ink: blue, t: 2.2pt, scale: 0.55)
  mtext(935, 222, ([明确], [疾病/死亡]), dy: 30, size: 10.0pt)

  // 生长减缓框与向下细箭头
  rect(625, 292, 838, 322, fill: white, stroke: st(blue, 1.8pt))
  txt(732, 307, [生长减缓], size: 12.0pt, weight: "bold", fill: blue)
  // 三支向下的蓝色细长箭头
  arr((322, 290), (322, 538), ink: blue, t: 1.8pt, scale: 0.42)
  arr((505, 292), (505, 478), ink: blue, t: 1.8pt, scale: 0.42)
  arr((735, 322), (735, 400), ink: blue, t: 1.8pt, scale: 0.42)

  // ---------- “最佳健康”双向大箭头 ----------
  ln((285, 365), (925, 365), stroke: st(blue, 8pt))
  pl(((270, 365), (310, 345), (310, 385)), fill: blue, stroke: none, close: true)
  pl(((940, 365), (900, 345), (900, 385)), fill: blue, stroke: none, close: true)
  txt(165, 365, [最佳健康], size: 10.6pt)

  // ---------- 三类评估方法与括号 ----------
  // 临床测量/人体测量
  mtext(735, 405, ([临床测量/], [人体测量]), dy: 28, size: 9.6pt, style: "italic")
  bez((610, 435), (660, 435), (720, 448), (735, 456), stroke: st(brown, 1.8pt))
  bez((735, 456), (750, 448), (810, 435), (885, 435), stroke: st(brown, 1.8pt))

  // 生化测量/营养素储备
  mtext(630, 470, ([生化测量/], [营养素储备]), dy: 26, size: 9.6pt, style: "italic")
  bez((445, 500), (500, 500), (615, 512), (635, 520), stroke: st(brown, 1.8pt))
  bez((635, 520), (655, 512), (780, 500), (825, 500), stroke: st(brown, 1.8pt))

  // 膳食摄入测量/膳食史
  txt(560, 538, [膳食摄入测量/膳食史], size: 9.8pt, style: "italic")
  bez((280, 558), (330, 558), (530, 568), (560, 576), stroke: st(brown, 1.8pt))
  bez((560, 576), (590, 568), (790, 558), (835, 558), stroke: st(brown, 1.8pt))

  // 左侧“评估营养状况的方法”
  txt(165, 505, text(style: "italic")[评估营养状况的], size: 10.4pt)
  txt(165, 535, [方法], size: 10.4pt)

  // ---------- 底部敏感性楔形 ----------
  txt(120, 625, text(style: "italic")[评估方法的], size: 10.4pt)
  txt(120, 662, [敏感性水平], size: 10.4pt, style: "italic")
  pl(((285, 605), (285, 685), (925, 645)), fill: blue, stroke: none, close: true)
  txt(330, 718, [高敏感性], size: 10.6pt)
  txt(760, 718, [低敏感性], size: 10.6pt)
}, length: 1cm))
