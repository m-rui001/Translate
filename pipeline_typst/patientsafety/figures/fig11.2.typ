// =====================================================================
// 图 11.2 —— 改编适用于医疗照护的事故动态瑞士奶酪模型
// 原图：fig11.2.png（1244×922 px）
// 四片立体瑞士奶酪（Patient factors / Technology & environment /
// Organization / Training）斜向排列，红色 Hazard 箭穿过孔洞指向 Losses；
// 前方为医生插画（矢量示意），顶部/底部绿色条带，左右说明文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1244
#let PH = 922
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 6.8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-face = rgb("#f7f0bd")     // 奶酪正面淡黄
#let c-side = rgb("#d3b02f")     // 奶酪侧面金黄
#let c-top = rgb("#fbf7d2")      // 奶酪顶面亮黄
#let c-edge = rgb("#26261a")     // 轮廓深色
#let c-hole = rgb("#e06570")     // 孔洞红粉
#let c-navy = rgb("#1d1d5c")     // 深蓝文字
#let c-green = rgb("#e3ebcd")    // 顶部/底部浅绿条带

// 画一片奶酪：前表面四边形 + 顶面 + 右侧面 + 孔洞
#let cheese(x1, y1, x2, y2, dx, h, sw, sy, holes, side-holes) = {
  // 前表面
  let front = (P(x1, y1), P(x2, y2), P(x2 + dx, y2 + h), P(x1 + dx, y1 + h))
  let side = (P(x2, y2), P(x2 + sw, y2 + sy), P(x2 + sw + dx, y2 + sy + h), P(x2 + dx, y2 + h))
  let top = (P(x1, y1), P(x2, y2), P(x2 + sw, y2 + sy), P(x1 + sw, y1 + sy))
  draw.line(..top, close: true, fill: c-top, stroke: (paint: c-edge, thickness: 1.5pt))
  draw.line(..side, close: true, fill: c-side, stroke: (paint: c-edge, thickness: 1.5pt))
  draw.line(..front, close: true, fill: c-face, stroke: (paint: c-edge, thickness: 1.5pt))
  // 前表面孔洞（椭圆）
  for (hx, hy, rx, ry) in holes {
    draw.circle(P(x1 + hx, y1 + hy), radius: (rx * u, ry * u), fill: c-hole, stroke: (paint: c-edge, thickness: 1.3pt))
  }
  // 侧面孔洞（窄椭圆，略倾斜）
  for (hx, hy, rx, ry) in side-holes {
    draw.circle(P(x2 + hx, y2 + hy), radius: (rx * u, ry * u), fill: c-hole, stroke: (paint: c-edge, thickness: 1.2pt))
  }
}

// 立体孔洞（深红内壁：椭圆 + 偏移椭圆）
#let hole3d(x, y, rx, ry) = {
  draw.circle(P(x - 6, y + 4), radius: (rx * 0.82 * u, ry * 0.9 * u), fill: rgb("#b33a46"), stroke: none)
  draw.circle(P(x, y), radius: (rx * u, ry * u), fill: rgb("#e06a74"), stroke: (paint: c-edge, thickness: 1.3pt))
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 顶部 / 底部浅绿条带 ----------
  draw.rect(P(0, 0), P(PW, 122), fill: c-green, stroke: none)
  draw.content(P(42, 56), text(size: 11.2pt, weight: "bold", fill: c-navy)[Learning from errors to prevent harm], anchor: "west")
  draw.rect(P(0, 870), P(PW, PH), fill: c-green, stroke: none)
  draw.content(P(620, 896), text(size: 5.8pt, fill: rgb("#222222"))[Tommaso Bellandi –PhD Eur.Erg.], anchor: "center")

  // ---------- 左右说明文字 ----------
  draw.content(P(180, 172), text(size: 8.2pt, fill: c-navy)[Some holes are due], anchor: "center")
  draw.content(P(180, 196), text(size: 8.2pt, fill: c-navy)[to active failures], anchor: "center")
  draw.content(P(1040, 578), text(size: 8.2pt, fill: c-navy)[Some holes are due], anchor: "center")
  draw.content(P(1040, 602), text(size: 8.2pt, fill: c-navy)[to latent failures], anchor: "center")
  draw.content(P(1040, 626), text(size: 8.2pt, style: "italic", fill: c-navy)[(resident pathogens)], anchor: "center")
  draw.content(P(68, 790), text(size: 7.6pt, fill: c-navy)[Adapted from Reason, 1990], anchor: "west")

  // ---------- 四片奶酪（从后到前绘制） ----------
  // Training（最右后）
  cheese(1004, 238, 1136, 214, 26, 248, 24, -12,
    ((56, 90, 9, 12), (94, 196, 9, 12), (56, 206, 8, 10)),
    ((10, 120, 5, 12),))
  draw.content(P(1150, 276), text(size: 6.4pt)[#rotate(84deg, reflow: true)[Training]], anchor: "center")

  // Organization
  cheese(795, 272, 972, 234, 26, 310, 30, -14,
    ((58, 112, 17, 25), (116, 74, 15, 22), (132, 250, 15, 22), (62, 268, 14, 20)),
    ((12, 160, 8, 25), (12, 70, 7, 22)))
  draw.content(P(1002, 292), text(size: 6.6pt)[#rotate(84deg, reflow: true)[Organization]], anchor: "center")

  // Technology & environment
  cheese(566, 296, 770, 258, 26, 360, 38, -16,
    ((58, 74, 22, 32), (110, 42, 17, 24), (148, 180, 18, 26), (106, 290, 18, 26), (156, 288, 15, 22)),
    ((14, 150, 10, 30),))
  draw.content(P(816, 330), text(size: 6.6pt)[#rotate(84deg, reflow: true)[Technology & environment]], anchor: "center")

  // Patient factors（最左前）
  cheese(270, 430, 490, 380, 26, 320, 40, -18,
    ((70, 68, 24, 34), (120, 32, 20, 28), (160, 196, 22, 30), (84, 268, 20, 28)),
    ((12, 120, 9, 28), (12, 240, 8, 22)))
  draw.content(P(524, 468), text(size: 6.6pt)[#rotate(84deg, reflow: true)[Patient factors]], anchor: "center")

  // 立体孔洞（红粉色带内壁，位于奶酪表面/侧面）
  hole3d(700, 360, 28, 36)
  hole3d(884, 372, 20, 26)
  hole3d(1072, 318, 12, 16)
  hole3d(1128, 434, 11, 16)

  // ---------- 红色 Hazard 箭头（穿过孔洞指向左下） ----------
  draw.line(P(1112, 306), P(286, 600), stroke: (paint: rgb("#e11d2e"), thickness: 4pt))
  draw.line(P(256, 612), P(316, 560), P(334, 596), fill: rgb("#e11d2e"), stroke: none, close: true)
  draw.content(P(1172, 258), text(size: 8.0pt, weight: "bold", style: "italic", fill: rgb("#d80f24"))[Hazard], anchor: "center")
  draw.content(P(184, 644), text(size: 8.4pt, weight: "bold")[Losses], anchor: "center")

  // ---------- System defences 斜标签 ----------
  draw.content(P(668, 280), rotate(-20deg, reflow: true, text(size: 7.8pt)[System defences]), anchor: "center")

  // ---------- 前方医生插画（矢量示意近似） ----------
  // 蓝色背景板
  draw.rect(P(352, 505), P(552, 690), fill: rgb("#1e4d6b"), stroke: none)
  // 医生：腿、白大褂、头、头发、听诊器、病历夹
  draw.rect(P(415, 640), P(452, 742), fill: rgb("#cfd6dc"), stroke: none)
  draw.rect(P(458, 640), P(492, 742), fill: rgb("#b9c2ca"), stroke: none)
  draw.line(P(395, 482), P(468, 482), P(482, 690), P(386, 690), close: true, fill: rgb("#f8f8f4"), stroke: (paint: rgb("#333333"), thickness: 1.2pt))
  // 白大褂 V 领与红色领带
  draw.line(P(422, 482), P(431, 530), P(441, 482), close: true, fill: rgb("#e7b4ab"), stroke: none)
  draw.line(P(431, 500), P(431, 560), stroke: (paint: rgb("#b8323d"), thickness: 4pt))
  // 颈与头
  draw.rect(P(420, 455), P(444, 492), fill: rgb("#e9b794"), stroke: none)
  draw.circle(P(431, 430), radius: 30 * u, fill: rgb("#edc09f"), stroke: none)
  // 棕色头发
  draw.line(P(400, 425), P(404, 395), P(435, 386), P(463, 400), P(462, 430), P(448, 410), P(420, 408), P(404, 425),
    close: true, fill: rgb("#6b4226"), stroke: none)
  // 五官（简化）
  draw.circle(P(421, 430), radius: 2.5 * u, fill: rgb("#3a2a22"), stroke: none)
  draw.circle(P(441, 430), radius: 2.5 * u, fill: rgb("#3a2a22"), stroke: none)
  draw.line(P(420, 448), P(431, 452), P(442, 448), stroke: (paint: rgb("#8a4a3a"), thickness: 1.6pt))
  // 听诊器
  draw.line(P(414, 485), P(416, 545), P(452, 560), P(470, 540), stroke: (paint: rgb("#2b3c4a"), thickness: 2.2pt))
  draw.circle(P(470, 536), radius: 7 * u, fill: rgb("#c9ced4"), stroke: (paint: rgb("#2b3c4a"), thickness: 1.6pt))
  // 手臂与病历夹
  draw.line(P(468, 495), P(502, 540), stroke: (paint: rgb("#f8f8f4"), thickness: 13pt))
  draw.line(P(495, 520), P(532, 566), stroke: (paint: rgb("#f8f8f4"), thickness: 11pt))
  draw.rect(P(478, 500), P(522, 562), fill: rgb("#1b2c47"), stroke: (paint: rgb("#101a2b"), thickness: 1.2pt))
  draw.line(P(492, 512), P(492, 548), stroke: (paint: rgb("#8a9ab0"), thickness: 2pt))
  draw.line(P(502, 512), P(502, 548), stroke: (paint: rgb("#8a9ab0"), thickness: 2pt))
})
