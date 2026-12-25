// 图 2.10 —— 期望杂合度：一对随机等位基因拷贝之间的平均序列差异比例
// 原图 1582×744，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1582
#let H = 744
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#2b34c9")
  let m = 15pt
  // 两个椭圆
  circle(215, 150, 210, stroke: st(rgb("#333333"), 2.4pt))
  circle(30 + 0, 0, 0, stroke: none)
  // 第二个椭圆（用 draw.ellipse 不支持；用半径不同的曲线）
  curve(((90, 440), (160, 330), (320, 300), (470, 350), (470, 440), (400, 530), (250, 560), (110, 530), (90, 440)), stroke: st(rgb("#333333"), 2.4pt), close: true)
  // 椭圆1内两条染色体
  curve(((110, 150), (150, 100), (200, 120), (250, 80), (300, 95)), stroke: st(ink, 3.2pt))
  curve(((160, 210), (210, 160), (260, 180), (300, 140), (340, 160)), stroke: st(bl, 3.2pt))
  // 椭圆2内
  curve(((180, 480), (230, 430), (280, 450), (330, 410), (380, 430)), stroke: st(bl, 3.2pt))
  curve(((220, 390), (270, 440), (320, 420), (360, 460), (400, 440)), stroke: st(ink, 3.2pt))
  // 箭头
  curve(((390, 150), (450, 240), (560, 260), (650, 250)), stroke: st(bl, 3.6pt), mark: (end: "stealth", scale: 0.8, fill: bl))
  curve(((450, 350), (550, 300), (620, 320), (660, 340)), stroke: st(bl, 3.2pt), mark: (end: "stealth", scale: 0.7, fill: bl))
  // 序列 A/G 与 C/T
  txt(700, 255, "A", size: m, fill: bl)
  txt(1160, 255, "G", size: m, fill: bl)
  curve(((780, 250), (850, 230), (900, 260), (960, 250)), stroke: st(bl, 3.2pt))
  curve(((1000, 230), (1060, 260), (1100, 235)), stroke: st(bl, 3.2pt))
  curve(((1230, 250), (1300, 230), (1380, 245), (1420, 215)), stroke: st(bl, 3.2pt))
  txt(700, 475, "C", size: m, fill: bl)
  txt(1130, 475, "T", size: m, fill: bl)
  curve(((780, 470), (850, 450), (910, 480), (980, 470)), stroke: st(bl, 3.2pt))
  curve(((990, 450), (1060, 480), (1090, 460)), stroke: st(bl, 3.2pt))
  curve(((1210, 470), (1280, 450), (1350, 465), (1400, 435)), stroke: st(bl, 3.2pt))
  // 说明文字
  txt(1070, 640, "EXPECTED HETEROZYGOSITY", size: 13pt, fill: bl)
  txt(1070, 730, "= AVERAGE FRACTION OF", size: 13pt, fill: bl)
  txt(1070, 820, "PAIRWISE DIFFERENCES", size: 13pt, fill: bl)
})
