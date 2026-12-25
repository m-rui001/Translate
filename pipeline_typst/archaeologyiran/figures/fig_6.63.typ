// =====================================================================
// 图 6.63 —— 石雕人像三视图（侧面、背面、正面）
// 原图：figures/fig_6.63.jpg（410×453）
// 说明：灰阶石雕照片的矢量示意：左为侧面（高冠/发、大鼻、圆背、弧腿、
//       方形底座）；中为背面（长发披背、双丸状臀/腿、底座）；右为正面
//       （额带、大鼻、双臂交叠于胸前、腰带、双腿分立、底座）。
//       以中灰底色 + 高光/阴影面 + 细点纹理表现石质与立体感，无文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 410
#let H = 453
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)

#let stone = rgb("#c9c9c9")
#let hi = rgb("#e8e8e8")
#let sh = rgb("#8f8f8f")
#let dark = rgb("#4a4a4a")
#let ln = (paint: dark, thickness: 0.6pt)

// 石质纹理：在给定区域内撒细点与短线
#let stipple(x0, y0, x1, y1, n: 90) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.17)
    let fy = calc.fract(i * 0.7548776 + 0.41)
    let x = x0 + (x1 - x0) * fx
    let y = y0 + (y1 - y0) * fy
    draw.circle(P(x, y), radius: 1.1 * u, fill: rgb("#a6a6a6"), stroke: none)
  }
}
// 弧面高光（月牙形）
#let sheen(pts, fill: rgb("#efefef")) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：侧面像 =================
  // 头部与高冠/发（侧面轮廓）
  let headL = ((22, 40), (40, 18), (66, 10), (88, 22), (96, 46), (90, 70), (84, 88),
    (78, 104), (64, 112), (46, 106), (30, 92), (18, 68))
  draw.line(..headL.map(p => P(p.at(0), p.at(1))), close: true, fill: stone, stroke: ln)
  // 发际/额带
  draw.line(P(34, 40), P(64, 30), P(88, 42), stroke: (paint: dark, thickness: 1.6pt))
  draw.line(P(36, 46), P(64, 38), P(86, 48), stroke: ln)
  // 鼻（侧面大鼻）、唇、下巴
  draw.line(P(82, 70), P(104, 82), P(92, 94), P(80, 96), stroke: (paint: dark, thickness: 1.4pt))
  draw.line(P(76, 100), P(88, 104), stroke: ln)
  // 眼窝
  draw.circle(P(70, 66), radius: 7 * u, fill: sh, stroke: ln)
  draw.line(P(62, 62), P(78, 66), stroke: dark, thickness: 1.2pt)
  // 耳/脸颊阴影
  sheen(((26, 60), (36, 50), (42, 80), (34, 94), (24, 78)), fill: sh)
  // 躯干侧面（弓背、圆腹）
  let bodyL = ((30, 104), (52, 112), (72, 124), (88, 158), (92, 196), (86, 232), (76, 262),
    (78, 294), (82, 330), (74, 360), (56, 380), (34, 384), (20, 366), (22, 334), (30, 300),
    (26, 258), (16, 208), (14, 164), (18, 128))
  draw.line(..bodyL.map(p => P(p.at(0), p.at(1))), close: true, fill: stone, stroke: ln)
  // 胸/臂（交叠于身前）
  draw.line(P(62, 130), P(88, 146), P(96, 176), P(88, 200), P(70, 214), stroke: (paint: dark, thickness: 1.8pt))
  draw.line(P(64, 176), P(90, 188), stroke: ln)
  // 腹/臀高光与阴影
  sheen(((36, 150), (58, 150), (68, 196), (66, 250), (54, 286), (38, 282), (28, 238), (26, 190)), fill: hi)
  sheen(((24, 300), (44, 288), (70, 306), (78, 350), (62, 376), (34, 378), (22, 356)), fill: hi)
  draw.hobby(P(44, 286), P(62, 294), P(74, 330), P(68, 362), stroke: (paint: dark, thickness: 1.2pt))
  // 腿间暗沟
  draw.line(P(46, 340), P(48, 374), stroke: (paint: dark, thickness: 1.8pt))
  // 底座（侧面，略呈楔形）
  let baseL = ((10, 382), (86, 378), (98, 398), (96, 420), (74, 434), (26, 436), (6, 420), (2, 396))
  draw.line(..baseL.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b8b8b8"), stroke: ln)
  sheen(((14, 392), (82, 386), (88, 400), (20, 408)), fill: rgb("#d8d8d8"))
  draw.line(P(8, 414), P(90, 410), stroke: ln)
  stipple(14, 20, 108, 432, n: 80)

  // ================= 中：背面像 =================
  // 头部与长发（背面，发披于肩）
  let headM = ((176, 44), (188, 18), (212, 8), (238, 10), (258, 24), (266, 54), (262, 84),
    (274, 106), (286, 140), (278, 168), (258, 174), (240, 160), (212, 164), (186, 170),
    (168, 152), (172, 118), (178, 88))
  draw.line(..headM.map(p => P(p.at(0), p.at(1))), close: true, fill: stone, stroke: ln)
  // 发纹（竖向波浪线）
  for k in range(6) {
    let x = 186 + k * 13
    draw.hobby(P(x, 30), P(x + 4, 70), P(x - 2, 112), P(x + 3, 154), stroke: (paint: rgb("#6f6f6f"), thickness: 0.7pt))
  }
  draw.line(P(180, 40), P(212, 30), P(250, 42), stroke: (paint: dark, thickness: 1.4pt))
  // 躯干（背面宽背）
  let bodyM = ((170, 164), (212, 172), (258, 168), (284, 192), (292, 236), (288, 284), (278, 320),
    (286, 350), (280, 382), (256, 398), (212, 402), (170, 396), (148, 378), (146, 344),
    (154, 312), (144, 272), (146, 224), (154, 188))
  draw.line(..bodyM.map(p => P(p.at(0), p.at(1))), close: true, fill: stone, stroke: ln)
  // 臀/腿两丸与中央沟
  draw.hobby(P(160, 316), P(196, 298), P(212, 322), P(210, 378), P(196, 394), stroke: (paint: dark, thickness: 1.4pt))
  draw.hobby(P(264, 318), P(232, 300), P(214, 324), P(216, 380), P(232, 396), stroke: (paint: dark, thickness: 1.4pt))
  draw.line(P(212, 310), P(212, 396), stroke: (paint: dark, thickness: 2.2pt))
  // 肘/臂阴影（两侧）
  sheen(((152, 200), (176, 190), (184, 240), (178, 292), (158, 286), (148, 240)), fill: sh)
  sheen(((288, 206), (272, 194), (260, 244), (264, 292), (282, 288), (290, 244)), fill: sh)
  // 臀部高光
  sheen(((178, 318), (200, 310), (206, 340), (202, 374), (184, 382), (170, 352)), fill: hi)
  sheen(((250, 320), (234, 314), (226, 344), (230, 374), (244, 380), (258, 350)), fill: hi)
  // 底座（背面矩形，脚下为柱状支撑）
  draw.line(P(164, 396), P(212, 402), P(260, 396), P(264, 430), P(256, 446), P(212, 450),
    P(170, 446), P(162, 430), close: true, fill: rgb("#b8b8b8"), stroke: ln)
  draw.line(P(168, 418), P(212, 422), P(258, 418), stroke: ln)
  stipple(146, 12, 292, 448, n: 90)

  // ================= 右：正面像 =================
  // 头部（额带、长发两侧垂肩）
  let headR = ((314, 46), (326, 20), (350, 10), (376, 12), (396, 26), (404, 58), (400, 88),
    (410, 110), (410, 146), (392, 152), (382, 130), (380, 104), (372, 92))
  draw.line(..headR.map(p => P(p.at(0), p.at(1))), close: true, fill: stone, stroke: ln)
  // 右侧长发
  let hairR = ((380, 28), (398, 40), (406, 84), (410, 130), (404, 152), (392, 154), (382, 130), (382, 84))
  draw.line(..hairR.map(p => P(p.at(0), p.at(1))), close: true, fill: stone, stroke: ln)
  // 额带（两条横纹）
  draw.line(P(320, 44), P(352, 38), P(394, 48), stroke: (paint: dark, thickness: 2pt))
  draw.line(P(322, 52), P(354, 46), P(392, 56), stroke: ln)
  // 面部：眉、眼、大鼻、嘴
  draw.line(P(332, 62), P(352, 58), P(368, 64), stroke: (paint: dark, thickness: 1.2pt))
  draw.line(P(334, 70), P(350, 68), stroke: (paint: dark, thickness: 1.4pt))
  draw.line(P(360, 68), P(374, 70), stroke: (paint: dark, thickness: 1.4pt))
  draw.line(P(350, 62), P(344, 86), P(360, 88), P(358, 64), stroke: (paint: dark, thickness: 1.4pt))
  draw.line(P(344, 86), P(354, 92), P(362, 88), stroke: ln)
  draw.line(P(342, 98), P(360, 98), stroke: (paint: dark, thickness: 1.2pt))
  // 脸颊高光
  sheen(((324, 68), (342, 66), (346, 96), (330, 104), (320, 84)), fill: hi)
  sheen(((366, 70), (384, 76), (384, 100), (368, 104), (360, 88)), fill: hi)
  // 肩与躯干
  let bodyR = ((300, 126), (324, 114), (356, 118), (392, 122), (404, 146), (408, 188), (402, 236),
    (396, 280), (400, 318), (404, 356), (396, 386), (372, 400), (352, 402), (332, 396),
    (310, 382), (302, 350), (306, 314), (296, 274), (290, 230), (288, 186), (292, 150))
  draw.line(..bodyR.map(p => P(p.at(0), p.at(1))), close: true, fill: stone, stroke: ln)
  // 双臂交叠于胸前（水平粗纹）
  draw.line(P(302, 152), P(336, 142), P(384, 144), P(402, 158), stroke: (paint: dark, thickness: 3pt))
  draw.line(P(300, 170), P(340, 160), P(390, 164), P(404, 180), stroke: (paint: dark, thickness: 3pt))
  draw.line(P(304, 186), P(344, 178), P(386, 182), P(400, 196), stroke: (paint: dark, thickness: 2.6pt))
  // 手/腕
  draw.line(P(324, 142), P(330, 176), stroke: ln)
  draw.line(P(370, 142), P(374, 186), stroke: ln)
  // 腰带（三条横带）
  draw.line(P(298, 232), P(350, 226), P(402, 234), stroke: (paint: dark, thickness: 2.2pt))
  draw.line(P(296, 244), P(350, 238), P(400, 246), stroke: ln)
  draw.line(P(300, 256), P(350, 250), P(398, 258), stroke: (paint: dark, thickness: 1.4pt))
  // 下腹与双腿（中央深沟）
  draw.line(P(350, 262), P(350, 396), stroke: (paint: dark, thickness: 2.6pt))
  draw.hobby(P(308, 290), P(336, 276), P(346, 316), P(342, 378), P(318, 390), stroke: (paint: dark, thickness: 1.4pt))
  draw.hobby(P(394, 292), P(366, 278), P(356, 318), P(360, 380), P(384, 392), stroke: (paint: dark, thickness: 1.4pt))
  sheen(((310, 200), (346, 192), (344, 228), (310, 228)), fill: hi)
  sheen(((356, 194), (392, 200), (392, 232), (358, 226)), fill: hi)
  // 膝部刻线
  draw.line(P(306, 332), P(340, 326), stroke: ln)
  draw.line(P(360, 328), P(396, 336), stroke: ln)
  // 底座（正面，厚矩形）
  draw.line(P(300, 390), P(350, 400), P(400, 392), P(408, 418), P(398, 436), P(352, 442),
    P(306, 436), P(296, 416), close: true, fill: rgb("#b8b8b8"), stroke: ln)
  draw.line(P(302, 408), P(352, 414), P(402, 408), stroke: ln)
  sheen(((306, 398), (350, 406), (398, 398), (396, 410), (350, 416), (308, 410)), fill: rgb("#d8d8d8"))
  stipple(288, 12, 408, 442, n: 90)
})
