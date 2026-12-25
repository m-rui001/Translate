// =============================================================
// 图 ch05_fig2 —— ICBM152 计算头模型的分层视图与解剖结构
// 原图：ch05_fig2.jpg（1200×807）
// 说明：示意图按原图像素量取，曲线/柱高按原图读数手工近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 807
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let skin = rgb("#e0a080"); let brain = rgb("#b8b8b8"); let csf = rgb("#2aa5a5"); let skull = rgb("#7a7a7a")
  // 左侧大图：矢状切面头模型
  ell(k, 225, 370, 178, 215, fill: rgb("#e8b090"), stroke: st(ink, 1pt))
  ell(k, 225, 330, 132, 145, fill: rgb("#b0a090"), stroke: st(ink, 0.8pt))
  ell(k, 225, 320, 100, 110, fill: rgb("#8d8478"), stroke: none)
  // 脑干与小脑
  pl(((200,390),(240,400),(250,500),(225,500),(210,440)), fill: rgb("#8b7b6b"), stroke: st(ink, 0.8pt), close: true)
  // 红色肿瘤点
  ell(k, 285, 360, 10, 14, fill: rgb("#e13a3a"), stroke: none)
  // 坐标轴
  arr((25, 520), (70, 520), col: rgb("#2a7a2a"), scale: 0.7); arr((25, 520), (25, 470), col: rgb("#2a5aa8"), scale: 0.7)
  txt(32, 548, "y", size: 11pt); txt(10, 465, "z", size: 11pt)
  // 右上：皮肤/头皮侧视图
  ell(k, 700, 210, 150, 170, fill: skin, stroke: st(ink, 0.8pt))
  pl(((560,300),(575,180),(675,70),(790,85),(840,190),(820,310),(770,380),(640,410)), fill: skin, stroke: st(rgb("#b07050"), 0.8pt), close: true)
  ell(k, 700, 230, 22, 34, fill: rgb("#c98d6d"), stroke: st(ink, 0.6pt))
  // 右下：脑组织与 CSF
  ell(k, 665, 650, 120, 112, fill: rgb("#2aa5a5"), stroke: st(rgb("#0c6c6c"), 0.8pt))
  pl(((655,755),(690,750),(700,805),(675,860),(650,830)), fill: rgb("#2aa5a5"), stroke: st(rgb("#0c6c6c"), 0.8pt), close: true)
  // 中下：颅内脑灰质/白质与颅骨
  ell(k, 1030, 595, 130, 155, fill: rgb("#7f7f7f"), stroke: st(ink, 0.8pt))
  ell(k, 1025, 590, 95, 115, fill: rgb("#bdbdbd"), stroke: st(ink, 0.6pt))
  // 中上：头皮与颅骨分层
  ell(k, 500, 220, 155, 190, fill: rgb("#e0a080"), stroke: st(ink, 0.8pt))
  ell(k, 500, 230, 120, 150, fill: rgb("#9a9a9a"), stroke: st(ink, 0.7pt))
  // 坐标刻度文字（mm）
  txt(120, 620, "−100", size: 11pt); txt(300, 620, "100", size: 11pt); txt(120, 200, "0", size: 11pt); txt(700, 440, "−200", size: 11pt); txt(1030, 790, "−150", size: 11pt)
})
