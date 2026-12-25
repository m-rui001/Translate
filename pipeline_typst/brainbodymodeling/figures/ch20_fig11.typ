// =============================================================
// 图 ch20_fig11 —— 三对象组织模型及内部电导率分区示意
// 原图：ch20_fig11.jpg（1200×891）
// 说明：几何按原图像素坐标量取；CeTZ 先铺白色满幅底板。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 891
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  // 对象 1（左，粉色）
  let p1 = ((120,260),(180,180),(320,150),(470,190),(520,300),(470,430),(340,480),(190,440),(120,360))
  curve(p1, close: true, fill: rgb("#f7b6d2"), stroke: st(ink, 1.2pt))
  // 对象 2（右，蓝色）
  let p2 = ((600,300),(650,190),(840,130),(1010,200),(1070,360),(1010,520),(840,600),(660,520),(600,410))
  curve(p2, close: true, fill: rgb("#9ecae1"), stroke: st(ink, 1.2pt))
  // 对象 3（中间绿色小椭圆）
  ell(k, 590, 430, 70, 46, fill: rgb("#a1d99b"), stroke: st(ink, 1pt))
  // 电极与标注
  arr((55, 330), (120, 330), scale: 0.9); txt(55, 300, "电极", size: 15pt)
  txt(300, 300, "物体 1", size: 17pt); txt(330, 380, [$σ_1$], size: 16pt)
  txt(800, 300, "物体 2", size: 17pt); txt(780, 390, [$σ_2$], size: 16pt)
  txt(590, 520, "物体 3", size: 14pt); txt(590, 430, [$σ_3$], size: 14pt)
  arr((1180, 330), (1070, 330), scale: 0.9); txt(1060, 300, "电极", size: 15pt)
})
