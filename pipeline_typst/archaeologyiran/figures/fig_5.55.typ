// =====================================================================
// 图 5.55 —— 早期陶器与雕像/骨器、印章（A–F）
// 原图：figures/fig_5.55.jpg（572×757）
// 说明：A 陶碗照片；B 两只彩绘陶罐线图（0–10 cm）；C 点纹陶片线图（0–10 cm）；
//       D 骨/石雕小件（0–5 cm）；E 长条形雕刻器照片；F 四枚印章（1–4，0–5 cm）。
//       照片以灰阶矢量示意，线图逐一描摹并保留比例尺与编号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 572
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.7pt)
#let ln2 = (paint: ink, thickness: 0.5pt)
#let panel(x, y, s) = draw.content(P(x, y), text(size: 10pt, weight: "bold")[#s], anchor: "north-west")

// 比例尺：x0..x1，标注单位文字
#let scalebar(x0, x1, y, ticks: 5, label: "10 cm") = {
  draw.line(P(x0, y), P(x1, y), stroke: ln)
  for k in range(ticks + 1) {
    let xx = x0 + (x1 - x0) * k / ticks
    draw.line(P(xx, y), P(xx, y + 5), stroke: ln2)
  }
  draw.content(P(x0, y + 14), text(size: 6pt)[0], anchor: "center")
  draw.content(P(x1, y + 14), text(size: 6pt)[#label], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= A：陶碗照片（灰阶示意） =================
  panel(8, 10, "A")
  draw.rect(P(40, 40), P(300, 130), fill: rgb("#c8c8c8"), stroke: none)
  // 碗体：口沿椭圆 + 弧底
  draw.line(P(70, 82), P(90, 112), P(140, 124), P(210, 124), P(262, 112), P(280, 82),
    stroke: (paint: rgb("#555555"), thickness: 0.7pt))
  draw.line(P(70, 82), P(280, 82), stroke: (paint: rgb("#444444"), thickness: 0.9pt))
  draw.line(P(70, 82), P(100, 74), P(175, 72), P(250, 74), P(280, 82), P(250, 90), P(175, 92), P(100, 90),
    close: true, fill: rgb("#888888"), stroke: none)
  // 表面交错划纹示意
  for k in range(9) {
    let x = 92 + k * 20
    draw.line(P(x, 90), P(x + 10, 120), stroke: (paint: rgb("#777777"), thickness: 0.35pt))
    draw.line(P(x + 10, 90), P(x, 120), stroke: (paint: rgb("#999999"), thickness: 0.35pt))
  }
  // 碗底阴影
  draw.line(P(95, 128), P(140, 122), P(175, 121), P(210, 122), P(255, 128), P(210, 134), P(175, 135), P(140, 134),
    close: true, fill: rgb("#9a9a9a"), stroke: none)

  // ================= B：两只彩绘陶罐 =================
  panel(8, 150, "B")
  draw.rect(P(16, 164), P(286, 282), fill: none, stroke: ln2)
  // 左罐（横向条纹）
  let p1 = ((44, 180), (108, 178), (104, 268), (62, 270), (42, 256))
  draw.line(..p1.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  draw.line(P(44, 180), P(108, 178), stroke: ln)
  draw.line(P(106, 196), P(104, 268), stroke: ln)
  for k in range(6) { draw.line(P(46, 190 + k * 13), P(76, 189 + k * 13), stroke: ln2) }
  draw.line(P(48, 186), P(60, 264), stroke: ln2)
  draw.line(P(66, 186), P(78, 264), stroke: ln2)
  // 右罐（斜线/条纹）
  let p2 = ((150, 180), (212, 180), (208, 268), (156, 268))
  draw.line(..p2.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  draw.rect(P(150, 180), P(212, 200), fill: none, stroke: ln)
  draw.line(P(180, 200), P(180, 268), stroke: ln)
  for k in range(3) { draw.line(P(156, 206 + k * 14), P(178, 204 + k * 14), stroke: ln2) }
  for k in range(4) { draw.line(P(184 + k * 6, 204), P(184 + k * 6, 266), stroke: ln2) }
  for k in range(3) { draw.line(P(184, 230 + k * 12), P(208, 228 + k * 12), stroke: ln2) }
  scalebar(100, 190, 300, ticks: 4, label: "10 cm")

  // ================= C：点纹陶片线图 =================
  panel(330, 8, "C")
  // 上：点纹口沿片
  let c1 = ((350, 30), (430, 40), (470, 52), (500, 70), (500, 104), (440, 100), (360, 72))
  draw.line(..c1.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  for (dx, dy) in ((365, 42), (382, 50), (400, 46), (418, 54), (436, 60), (380, 64), (402, 68),
      (424, 72), (446, 78), (462, 86), (368, 56), (410, 80), (438, 90)) {
    draw.circle(P(dx, dy), radius: 2.2 * u, fill: ink, stroke: none)
  }
  // 下：点纹罐体片
  let c2 = ((350, 120), (420, 112), (450, 128), (480, 160), (490, 200), (478, 232),
    (438, 236), (400, 228), (424, 206), (430, 180), (412, 156), (350, 150))
  draw.line(..c2.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  draw.line(P(430, 128), P(482, 168), P(492, 202), P(480, 234), stroke: ln)
  for (dx, dy) in ((360, 134), (380, 140), (400, 136), (418, 146), (360, 150), (384, 162),
      (404, 156), (420, 170), (386, 186), (408, 190), (428, 200), (398, 206), (416, 218),
      (440, 216), (458, 224), (366, 174)) {
    draw.circle(P(dx, dy), radius: 2.4 * u, fill: ink, stroke: none)
  }
  scalebar(400, 470, 252, ticks: 4, label: "10 cm")

  // ================= D：骨/石雕小件 =================
  panel(8, 330, "D")
  let dpts = ((74, 360), (90, 350), (108, 356), (114, 372), (132, 378), (150, 372),
    (162, 380), (156, 392), (138, 396), (120, 390), (108, 398), (92, 392), (82, 378))
  draw.line(..dpts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e8e8e8"), stroke: ln)
  draw.circle(P(84, 366), radius: 4 * u, fill: white, stroke: ln2)
  draw.circle(P(84, 366), radius: 1.5 * u, fill: ink, stroke: none)
  draw.line(P(96, 366), P(110, 374), P(128, 382), stroke: ln2)
  scalebar(74, 160, 412, ticks: 5, label: "5 cm.")

  // ================= E：长条形雕刻器照片 =================
  panel(8, 560, "E")
  draw.rect(P(20, 578), P(510, 704), fill: rgb("#c4c4c4"), stroke: none)
  // 长条形骨骼/象牙器：左端稍尖，右端上卷
  let epts = ((44, 660), (110, 640), (200, 646), (290, 652), (360, 650), (420, 640),
    (452, 620), (462, 592), (452, 580), (434, 584), (430, 604), (410, 620), (360, 628),
    (280, 634), (190, 628), (110, 622), (56, 640))
  draw.line(..epts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e6e6e6"), stroke: rgb("#666666"))
  draw.line(P(190, 630), P(194, 650), stroke: rgb("#888888"))
  draw.line(P(300, 636), P(302, 652), stroke: rgb("#888888"))
  draw.line(P(60, 646), P(190, 634), stroke: rgb("#aaaaaa"), thickness: 0.4pt)
  draw.line(P(50, 682), P(120, 670), P(250, 668), P(380, 670), P(450, 682), P(380, 694), P(250, 696), P(120, 694),
    close: true, fill: rgb("#a8a8a8"), stroke: none)

  // ================= F：四枚印章（1–4） =================
  panel(350, 288, "F")
  // 1：方形印章正面与侧面剖面
  draw.rect(P(372, 330), P(436, 390), fill: white, stroke: ln)
  draw.circle(P(404, 360), radius: 9 * u, fill: white, stroke: ln2)
  draw.line(P(404, 352), P(404, 368), stroke: ln2)
  draw.line(P(396, 360), P(412, 360), stroke: ln2)
  draw.line(P(372, 398), P(436, 398), stroke: ln)
  draw.line(P(372, 398), P(380, 408), P(428, 408), P(436, 398), stroke: ln)
  draw.content(P(404, 422), text(size: 7pt)[1], anchor: "center")
  // 2：圆形印章
  draw.circle(P(476, 360), radius: 32 * u, fill: white, stroke: ln)
  draw.circle(P(476, 360), radius: 22 * u, fill: none, stroke: ln2)
  draw.circle(P(476, 360), radius: 5 * u, fill: white, stroke: ln2)
  for k in range(8) {
    let a = k * 45deg
    draw.line(P(476 + 8 * calc.cos(a), 360 + 8 * calc.sin(a)), P(476 + 20 * calc.cos(a), 360 + 20 * calc.sin(a)), stroke: ln2)
  }
  draw.circle(P(476, 400), radius: 14 * u, fill: rgb("#888888"), stroke: ln)
  draw.content(P(476, 422), text(size: 7pt)[2], anchor: "center")
  // 3：方形印章（角部有饰）
  let sq = ((368, 470), (410, 452), (448, 470), (432, 520), (386, 530), (360, 506))
  draw.line(..sq.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  draw.circle(P(404, 492), radius: 14 * u, fill: none, stroke: ln2)
  draw.circle(P(404, 492), radius: 4 * u, fill: ink, stroke: none)
  draw.line(P(360, 540), P(386, 546), P(432, 536), P(448, 530), stroke: ln)
  draw.content(P(404, 560), text(size: 7pt)[3], anchor: "center")
  // 4：小方块印章
  draw.line(P(474, 470), P(508, 466), P(512, 492), P(478, 496), close: true, fill: white, stroke: ln)
  draw.line(P(482, 476), P(504, 488), stroke: ln2)
  draw.line(P(474, 508), P(512, 506), stroke: ln)
  draw.content(P(492, 524), text(size: 7pt)[4], anchor: "center")
  scalebar(480, 540, 546, ticks: 5, label: "5cm")
})
