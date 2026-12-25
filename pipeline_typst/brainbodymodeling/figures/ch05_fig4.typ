// =============================================================
// 图 ch05_fig4 —— 四种常用 tDCS 电极组合：C3-RSOA、F3-RSOA、Oz-Cz、T8-T7
// 原图：ch05_fig4.jpg（1200×427）
// 说明：示意图按原图像素量取，曲线/柱高按原图读数手工近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 427
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let skin = rgb("#d9d9d9"); let red = rgb("#d62728"); let blue = rgb("#2f5fb3")
  for (i, label, redspots, bluespots) in (
    (0, "C3-RSOA", ((288,115),(480,140)), ((25,190),(20,215))),
    (1, "F3-RSOA", ((360,125),(455,165)), ((70,185),(65,210))),
    (2, "Oz-Cz", ((780,125),(800,160)), ((760,35),(800,35))),
    (3, "T8-T7", ((150,240),(155,270)), ((900,145),(905,175)))) {
    let cx = 100 + i * 300
    // 头部轮廓（不同朝向用椭圆近似）
    ell(k, cx, 215, 140, 175, fill: skin, stroke: st(rgb("#888888"), 0.8pt))
    // 简单面部/耳朵示意
    ell(k, cx - 55, 250, 28, 45, fill: rgb("#c8c8c8"), stroke: st(rgb("#999999"), 0.6pt))
    // 电极贴片
    for p in redspots { pl(((p.at(0)+cx - 260, p.at(1)-70),(p.at(0)+cx - 230, p.at(1)-85),(p.at(0)+cx - 210, p.at(1)+30),(p.at(0)+cx - 245, p.at(1)+45)), fill: red, stroke: st(rgb("#7a1010"), 0.8pt), close: true) }
    for p in bluespots { pl(((p.at(0)+cx - 260, p.at(1)-40),(p.at(0)+cx - 235, p.at(1)-55),(p.at(0)+cx - 225, p.at(1)+30),(p.at(0)+cx - 250, p.at(1)+40)), fill: blue, stroke: st(rgb("#102a6a"), 0.8pt), close: true) }
    txt(cx, 408, label, size: 12pt, weight: "bold")
  }
})
