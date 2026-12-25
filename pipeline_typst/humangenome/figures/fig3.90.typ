// 图 3.90 —— 哈滨头骨（约 15 万年，中国东北）与传说中的母系/父系染色体示意
// 原图 400×905（上部为化石照片的简化绘制，下部为手绘红/蓝染色体）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 400
#let H = 905
#let wcm = 9.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let br = rgb("#6a5a48")
  let db = rgb("#3a3028")
  let lt = rgb("#8a7860")
  // 头骨背景米色
  rect(0, 0, 400, 447, fill: rgb("#efeee2"), stroke: none)
  // 颅顶大弧
  curve(((55, 230), (70, 130), (140, 55), (220, 35), (300, 65), (365, 140), (380, 235), (375, 280), (340, 320), (270, 340), (190, 345), (110, 320), (60, 270)), fill: br, stroke: st(db, 3pt), close: true)
  // 眉脊
  pl(((50, 235), (140, 215), (230, 225), (320, 215), (380, 240), (350, 265), (250, 255), (150, 262), (70, 260)), fill: rgb("#7a6a52"), stroke: st(db, 2.5pt), close: true)
  // 眼眶
  circle(125, 295, 48, fill: rgb("#2a221a"), stroke: st(db, 3pt))
  circle(275, 292, 46, fill: rgb("#2a221a"), stroke: st(db, 3pt))
  circle(118, 290, 18, fill: rgb("#4a4034"), stroke: none)
  circle(268, 288, 16, fill: rgb("#4a4034"), stroke: none)
  // 颧骨/面颊
  pl(((60, 320), (110, 345), (140, 380), (100, 390), (55, 355)), fill: rgb("#75644c"), stroke: st(db, 2pt), close: true)
  pl(((340, 318), (292, 342), (262, 378), (300, 392), (345, 355)), fill: rgb("#75644c"), stroke: st(db, 2pt), close: true)
  // 鼻腔
  pl(((200, 340), (230, 330), (252, 360), (245, 400), (205, 405), (180, 385), (175, 355)), fill: db, stroke: st(db, 2pt), close: true)
  // 鼻孔亮部
  pl(((215, 365), (245, 360), (260, 380), (245, 395), (225, 388), (208, 378)), fill: rgb("#e8e0d0"), stroke: none, close: true)
  // 上颌牙
  pl(((110, 385), (150, 400), (200, 405), (260, 400), (300, 382), (300, 415), (260, 428), (200, 432), (140, 425), (105, 405)), fill: rgb("#6a5a48"), stroke: st(db, 2.5pt), close: true)
  for i in range(9) {
    let x = 120 + i * 20
    ln((x, 402), (x + 3, 428), stroke: st(db, 2pt))
  }
  // 牙缝暗部
  pl(((175, 410), (215, 412), (222, 428), (195, 432), (172, 424)), fill: rgb("#e8e0d0"), stroke: none, close: true)
  // 高光
  curve(((160, 90), (200, 70), (250, 72)), stroke: st(lt, 2pt))
  curve(((100, 180), (160, 160), (220, 158)), stroke: st(lt, 1.6pt))
  // 图注
  txt(4, 500, "Figure 3.89: The Harbin Cranium, around", size: 6.5pt, anchor: "west")
  txt(4, 525, "150 KY old from northeast China, is one of sev-", size: 6.5pt, anchor: "west")
  txt(4, 550, "eral Chinese fossils tentatively assigned to the", size: 6.5pt, anchor: "west")
  txt(4, 575, "Denisovan lineage. Credit: From Figure 2a of Xijun Ni et al", size: 6.5pt, anchor: "west")
  txt(4, 600, "(2020). [Link] CC BY-NC-ND 4.0", size: 6.5pt, anchor: "west")
  // 底部手绘染色体
  let rd = rgb("#e03020")
  let bl = rgb("#2030e0")
  let hd = ("Segoe Print", "Comic Sans MS")
  curve(((70, 720), (100, 705), (130, 690), (160, 700), (200, 710), (240, 680), (280, 690), (320, 700)), stroke: st(rd, 6pt))
  curve(((300, 690), (320, 675), (340, 660), (370, 665)), stroke: st(rd, 6pt))
  txt(110, 675, "(MATERNAL)", size: 6pt, fill: rd, angle: 20deg, font: hd)
  txt(160, 705, "T", size: 8.2pt, fill: rd, font: hd)
  txt(350, 675, "A", size: 8.2pt, fill: rd, font: hd)
  curve(((90, 820), (130, 815), (160, 825), (200, 830), (250, 820), (300, 800), (350, 805), (380, 790)), stroke: st(bl, 6pt))
  txt(120, 850, "(PATERNAL)", size: 6pt, fill: bl, font: hd)
  txt(165, 800, "G", size: 8.2pt, fill: bl, font: hd)
  txt(345, 785, "G", size: 8.2pt, fill: bl, font: hd)
})
