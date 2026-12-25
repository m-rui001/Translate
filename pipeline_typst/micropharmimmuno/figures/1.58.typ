// =====================================================================
// 图 1.58 —— 系统性红斑狼疮（SLE）的临床表现：
//             (a) 人体症状示意（面部蝶形皮疹、口腔鼻溃疡、肌痛、心包炎、肢端循环差）；
//             (b) 患者面部蝶形红斑照片的矢量示意近似。
// 原图：1.58.jpg（936×624）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 624
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let skin = rgb("#f8e0d2")
#let skin-d = rgb("#d8b0a0")
#let hair = rgb("#b08050")
#let hair-d = rgb("#7a5228")
#let lung = rgb("#a89ac8")
#let lung-d = rgb("#7a6a9a")
#let heart = rgb("#e08a90")
#let heart-d = rgb("#b05058")
#let artery = rgb("#d85050")
#let muscle = rgb("#f0d848")
#let muscle-d = rgb("#c0a820")
#let rash = rgb("#d87a70")
#let rash-d = rgb("#b05048")
#let lip = rgb("#c85a6a")
#let lip-d = rgb("#8a2a3a")

// 小 Y 抗体/纤维线（简化）
#let twig(x, y, a, l) = draw.line(P(x, y), P(x + l * calc.cos(a), y + l * calc.sin(a)), stroke: st(artery, 2.4pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 人体症状示意 =================
  // ---- 头发（浅棕）----
  curve(((160, 42), (176, 14), (220, 6), (262, 12), (280, 38), (282, 76), (270, 96), (266, 60), (240, 34), (200, 30), (172, 50), (160, 66)),
        fill: hair, stroke: st(hair-d, 1.6pt), close: true)
  // ---- 头部与颈部 ----
  circle(216, 74, 42, fill: skin, stroke: st(skin-d, 1.6pt))
  // 面部五官
  draw.line(P(196, 64), P(208, 64), stroke: st(rgb("#5a3a2a"), 2.4pt))
  draw.line(P(226, 64), P(238, 64), stroke: st(rgb("#5a3a2a"), 2.4pt))
  curve(((212, 74), (216, 88), (220, 74)), stroke: st(rgb("#b08070"), 1.4pt))
  curve(((206, 96), (218, 100), (230, 96)), stroke: st(lip-d, 1.6pt))
  // 蝶形红斑（双颊 + 鼻梁）
  let rash1 = range(24).map(i => {
    let t = i / 24 * 2 * calc.pi
    (184 + 20 * calc.cos(t), 84 + 12 * calc.sin(t))
  })
  curve(rash1, fill: rgb("#e29288"), stroke: none, close: true)
  let rash2 = range(24).map(i => {
    let t = i / 24 * 2 * calc.pi
    (248 + 19 * calc.cos(t), 84 + 12 * calc.sin(t))
  })
  curve(rash2, fill: rgb("#e29288"), stroke: none, close: true)
  curve(((204, 78), (216, 82), (228, 78), (228, 90), (216, 94), (204, 90)), fill: rgb("#e59a90"), stroke: none, close: true)

  // 颈部与躯干
  pl(((206, 116), (204, 136), (172, 150), (158, 190), (162, 260), (176, 322), (184, 376),
      (252, 376), (260, 322), (272, 260), (276, 190), (260, 150), (228, 136), (226, 116)),
     fill: skin, stroke: st(skin-d, 1.6pt), close: true)
  // 躯干萼部分线（双腿）
  draw.line(P(186, 376), P(188, 440), P(198, 448), stroke: st(skin-d, 1.6pt))
  draw.line(P(250, 376), P(248, 440), P(240, 448), stroke: st(skin-d, 1.4pt))

  // 左臂（观者左侧，向下外伸，显示肌肉纹理与黄色肌痛区）
  let arm-l = ((172, 152), (140, 196), (108, 246), (84, 290), (102, 300), (130, 258), (160, 214), (184, 172))
  curve(arm-l, fill: skin, stroke: st(skin-d, 1.6pt), close: true)
  // 黄色肌痛区（前臂）
  let arm-l2 = ((104, 250), (84, 288), (102, 298), (124, 262), (144, 228), (128, 222))
  curve(arm-l2, fill: rgb("#f0d848"), stroke: none, close: true)
  // 肌肉纹理线
  for i in range(5) {
    curve(((92 + i * 6, 272 - i * 8), (104 + i * 6, 284 - i * 8), (118 + i * 6, 268 - i * 8)), stroke: st(muscle-d, 1.2pt))
  }
  // 左手
  pl(((76, 300), (56, 322), (44, 346), (52, 356), (66, 342), (72, 328), (96, 312)), fill: skin, stroke: st(skin-d, 1.2pt), close: true)
  for i in range(4) {
    draw.line(P(68 - i * 3, 318 + i * 4), P(52 - i * 4, 344 + i * 5), stroke: (paint: skin, thickness: 6pt, cap: "round"))
  }

  // 右臂（观者右侧，下垂微外展）
  let arm-r = ((262, 152), (292, 186), (318, 236), (334, 288), (316, 296), (296, 250), (272, 206), (252, 176))
  curve(arm-r, fill: skin, stroke: st(skin-d, 1.6pt), close: true)
  // 右手
  pl(((316, 296), (326, 330), (322, 366), (330, 380), (340, 356), (340, 326), (334, 292)), fill: skin, stroke: st(skin-d, 1.2pt), close: true)
  for i in range(4) {
    draw.line(P(324 + i * 4, 328), P(324 + i * 4, 372), stroke: (paint: skin, thickness: 5.4pt, cap: "round"))
  }

  // ---- 内脏：双肺（紫）、心脏（粉红）、大血管 ----
  let lungl = ((182, 198), (196, 188), (206, 204), (206, 250), (198, 268), (184, 260), (178, 228))
  curve(lungl, fill: lung, stroke: st(lung-d, 1.4pt), close: true)
  let lungr = ((248, 196), (236, 188), (226, 204), (228, 250), (236, 268), (250, 258), (252, 226))
  curve(lungr, fill: lung, stroke: st(lung-d, 1.4pt), close: true)
  // 心脏
  circle(216, 226, 18, fill: heart, stroke: st(heart-d, 1.4pt))
  curve(((206, 214), (214, 206), (228, 212), (232, 228), (224, 242), (210, 238), (204, 226)),
        fill: heart, stroke: st(heart-d, 1.4pt), close: true)
  // 中央主动脉（红色）与下腔静脉（蓝）
  draw.line(P(216, 140), P(216, 370), stroke: st(artery, 4pt))
  draw.line(P(224, 170), P(224, 320), stroke: st(rgb("#5a86c0"), 3pt))
  // 分支到双臂的动脉
  curve(((216, 160), (196, 176), (172, 212), (140, 266), (112, 256)), stroke: st(artery, 3pt))
  curve(((216, 160), (240, 176), (272, 218), (302, 268), (322, 288)), stroke: st(artery, 3pt))
  // 指尖小循环网（细红线）
  for i in range(4) {
    draw.line(P(318 + i * 5, 300), P(316 + i * 5, 352), stroke: st(artery, 1.6pt))
    draw.line(P(322 + i * 5, 310), P(342 + i * 5, 300 - i), stroke: st(artery, 1.2pt))
  }
  // 下腹血管（淡红细枝）
  draw.line(P(216, 370), P(216, 386), stroke: st(artery, 3pt))
  for s in (-1, 1) {
    draw.line(P(216, 380), P(216 + s * 18, 396), stroke: st(artery, 2.2pt))
    draw.line(P(216 + s * 10, 388), P(216 + s * 26, 392), stroke: st(artery, 1.8pt))
  }

  // ---- 症状标注 ----
  // 面部皮疹
  txt(310, 34, [面部皮疹], size: 8.6pt, anchor: "west")
  draw.line(P(306, 40), P(248, 80), stroke: st(ink, 1.3pt))
  // 口鼻溃疡
  txt(4, 86, [口腔和鼻部的], size: 8.4pt, anchor: "west")
  txt(4, 106, [口和鼻], size: 8.4pt, anchor: "west")
  draw.line(P(152, 96), P(192, 92), stroke: st(ink, 1.3pt))
  draw.line(P(156, 104), P(212, 96), stroke: st(ink, 1.3pt))
  // 肌痛
  txt(4, 214, [肌肉], size: 8.4pt, anchor: "west")
  txt(4, 234, [疼痛], size: 8.4pt, anchor: "west")
  draw.line(P(74, 222), P(128, 218), stroke: st(ink, 1.3pt))
  // 心包炎
  txt(398, 232, [炎症], size: 8.4pt, anchor: "west")
  txt(398, 252, [的], size: 8.4pt, anchor: "west")
  txt(398, 272, [心包], size: 8.4pt, anchor: "west")
  draw.line(P(392, 252), P(244, 232), stroke: st(ink, 1.3pt))
  // 肢端循环差
  txt(398, 332, [差], size: 8.4pt, anchor: "west")
  txt(398, 352, [血液循环], size: 8.4pt, anchor: "west")
  txt(398, 372, [在], size: 8.4pt, anchor: "west")
  txt(398, 392, [手指], size: 8.4pt, anchor: "west")
  txt(398, 412, [和足趾], size: 8.4pt, anchor: "west")
  draw.line(P(392, 406), P(346, 386), stroke: st(ink, 1.3pt))
  txt(214, 610, [(a)], size: 9.2pt)

  // ================= (b) 面部蝶形红斑（照片矢量示意近似）=================
  // 背景暗色（头发/环境）
  draw.rect(P(482, 146), P(936, 564), fill: rgb("#3a2a24"), stroke: st(rgb("#241814"), 1.4pt))
  // 面部肤色区域
  let face = range(40).map(i => {
    let t = i / 40 * 2 * calc.pi
    let rx = 196 + 8 * calc.sin(2 * t)
    let ry = 190 + 10 * calc.sin(t + 0.4)
    (712 + rx * calc.cos(t), 372 + ry * calc.sin(t))
  })
  curve(face, fill: rgb("#e8b4a0"), stroke: none, close: true)
  // 鼻部与双颊的蝶形红斑（较深的红褐色晕）
  for (cx, cy, rx, ry) in ((640, 372, 56, 44), (790, 370, 56, 44), (716, 392, 34, 48)) {
    let p = range(24).map(i => {
      let t = i / 24 * 2 * calc.pi
      (cx + rx * calc.cos(t), cy + ry * calc.sin(t))
    })
    curve(p, fill: rgb("#e29a94"), stroke: none, close: true)
  }
  // 鼻梁与鼻头
  curve(((700, 300), (712, 380), (700, 424), (716, 444), (734, 424), (720, 380), (730, 300)),
        fill: rgb("#e0a090"), stroke: st(rgb("#b87a68"), 1.2pt), close: true)
  draw.line(P(700, 442), P(692, 452), P(702, 456), stroke: st(rgb("#a86050"), 1.6pt))
  draw.line(P(732, 442), P(740, 452), P(730, 456), stroke: st(rgb("#a86050"), 1.6pt))
  // 眼下眼睑阴影
  curve(((588, 332), (620, 344), (660, 340)), stroke: st(rgb("#b87a68"), 2pt))
  curve(((772, 340), (812, 344), (840, 330)), stroke: st(rgb("#b87a68"), 2pt))
  // 唇
  curve(((646, 496), (680, 482), (716, 488), (752, 482), (786, 496), (752, 516), (716, 520), (680, 516), (646, 496)),
        fill: rgb("#c86a78"), stroke: st(rgb("#8a3a48"), 1.6pt), close: true)
  draw.line(P(646, 496), P(716, 502), P(786, 496), stroke: st(rgb("#8a3a48"), 1.4pt))
  // 唇下阴影与下颌
  curve(((668, 540), (716, 552), (764, 540)), stroke: st(rgb("#c08a78"), 2pt))
  // 黑色眼罩（保护患者隐私）
  draw.rect(P(500, 152), P(612, 214), fill: rgb("#151210"), stroke: none)
  draw.rect(P(636, 152), P(748, 214), fill: rgb("#151210"), stroke: none)
  // 面部小痣
  for (x, y, r) in ((582, 408, 3.4), (856, 300, 3), (674, 352, 2.2), (760, 356, 2)) {
    circle(x, y, r, fill: rgb("#8a5a4a"), stroke: none)
  }
  // 右下角衣领（橙红）
  curve(((820, 540), (880, 520), (936, 540), (936, 564), (830, 564)), fill: rgb("#e87a50"), stroke: none, close: true)
  txt(708, 610, [(b)], size: 9.2pt)
})
