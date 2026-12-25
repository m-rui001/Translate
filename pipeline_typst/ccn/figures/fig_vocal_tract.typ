// 声道解剖示意：鼻腔、硬腭、软腭、齿/齿龈、唇、舌、会厌、咽、声门
#set page(width: 13cm, height: 12.31cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(471, 446, wcm: 13.0)
#let (P, txt, ln, curve, circle) = (K.P, K.txt, K.ln, K.curve, K.circle)
#context canvas({
  draw.rect(P(0,0), P(471,446), fill: white, stroke: none)
  // 头部/面部轮廓（侧面）
  curve(((140, 30), (105, 60), (90, 130), (100, 180), (140, 220), (150, 270), (165, 330), (200, 430)), stroke: st(ink, 2.0pt))
  // 后脑/咽后壁
  curve(((340, 60), (400, 120), (410, 220), (390, 320), (350, 420)), stroke: st(ink, 2.0pt))
  // 鼻底与硬腭
  curve(((140, 100), (180, 125), (250, 130), (300, 125)), stroke: st(ink, 1.8pt))
  curve(((150, 150), (200, 165), (260, 160), (310, 150)), stroke: st(ink, 1.8pt))
  // 软腭/悬雍垂
  curve(((300, 150), (330, 160), (350, 190), (345, 220)), stroke: st(ink, 2.0pt))
  // 舌
  curve(((160, 210), (180, 195), (230, 190), (280, 205), (310, 235), (300, 270), (260, 285), (210, 275), (175, 245)), stroke: st(ink, 2.0pt), fill: rgb("#f5e8e0"), close: true)
  // 上下唇与牙齿
  curve(((140, 150), (165, 148), (180, 155)), stroke: st(ink, 2.0pt))
  curve(((140, 176), (165, 180), (180, 172)), stroke: st(ink, 2.0pt))
  // 声门/气管
  curve(((290, 300), (300, 350), (300, 400), (310, 440)), stroke: st(ink, 2.0pt))
  curve(((330, 300), (345, 350), (350, 400), (350, 440)), stroke: st(ink, 2.0pt))
  // 会厌
  curve(((295, 290), (280, 305), (275, 325), (285, 340)), stroke: st(ink, 1.8pt))
  // 标注文字与细引线
  txt(210, 50, [鼻腔], size: 11pt)
  txt(260, 108, [硬腭], size: 11pt)
  txt(390, 150, [软腭], size: 10pt); txt(400, 166, [], size: 10pt)
  txt(56, 142, [齿龈], size: 9pt); txt(56, 156, [嵴], size: 9pt)
  txt(60, 196, [唇], size: 10pt)
  txt(250, 152, [齿], size: 10pt)
  txt(250, 230, [舌], size: 11pt)
  txt(395, 212, [悬雍垂], size: 10pt)
  txt(230, 322, [会厌], size: 10pt)
  txt(380, 300, [咽], size: 10pt, angle: 78deg)
  txt(365, 386, [声门], size: 10pt); txt(385, 402, [], size: 10pt)
})
