// =====================================================================
// p303_0 —— 三种胃肠道线虫的牧草感染性幼虫与羔羊虫负荷季节动态，
//            以及平均气温、平均降雨量（全年季节变化）
// 原图：p303_0.jpg（978×774）
// 内容：自上而下 5 个面板：
//       Haemonchus（实线=牧草感染性幼虫，虚线=羔羊虫负荷；含 Lambing 标记）、
//       Teladorsagia、Trichostrongylus、Average temperature (°C)（max/min）、
//       Average rainfall (mm)（柱状图，蓝/橙网纹交替）。
// 说明：曲线与柱高按原图像素位置近似描点；网纹柱简化为填色柱。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 978
#let H = 774
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")

#let c-blue = rgb("#3f6fb0")
#let c-orange = rgb("#d08a40")
#let c-dash = rgb("#222222")

#let g1s = ((245, 150), (270, 148), (295, 140), (315, 115), (332, 65), (343, 40), (352, 38), (365, 55), (380, 95), (400, 122), (430, 132), (470, 140), (510, 148), (550, 150), (565, 143), (580, 135), (600, 122), (620, 125), (640, 130))
#let g1d = ((245, 150), (280, 148), (310, 135), (340, 105), (358, 65), (370, 40), (382, 50), (395, 85), (415, 105), (450, 115), (480, 100), (500, 78), (515, 68), (530, 75), (545, 100), (560, 125), (580, 140), (600, 148), (630, 150))
#let g2s = ((270, 300), (278, 250), (290, 205), (302, 178), (312, 185), (322, 220), (335, 260), (355, 288), (385, 296), (415, 300), (430, 285), (450, 245), (470, 220), (490, 235), (510, 265), (530, 285), (550, 295), (565, 280), (580, 225), (592, 200), (602, 215), (615, 255), (630, 285), (640, 298))
#let g2d = ((280, 285), (300, 240), (315, 205), (330, 200), (345, 225), (360, 260), (385, 290), (410, 298), (430, 260), (450, 225), (470, 215), (490, 240), (510, 270), (530, 285), (555, 275), (575, 245), (595, 215), (610, 235), (625, 270), (640, 295))
#let g3s = ((345, 340), (370, 352), (400, 365), (430, 382), (460, 410), (480, 430), (500, 428), (520, 412), (540, 415), (560, 435), (580, 400), (600, 355), (615, 325), (630, 345), (640, 390))
#let g3d = ((370, 440), (390, 420), (410, 398), (430, 385), (450, 380), (470, 382), (490, 375), (510, 360), (530, 342), (550, 332), (570, 330), (590, 340), (610, 370), (630, 410), (640, 435))
#let tmax = ((285, 520), (320, 495), (360, 486), (400, 488), (440, 500), (480, 507), (520, 500), (560, 488), (600, 480), (612, 478))
#let tmin = ((285, 542), (330, 530), (380, 522), (430, 528), (480, 540), (530, 538), (580, 525), (615, 520))
#let rain = (52, 98, 95, 130, 100, 52, 42, 38, 55, 62, 72, 65, 48, 58, 105, 100, 85, 110, 80, 95, 100, 132, 125, 98)
#let rain-col = (0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 1, 0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 面板边框 / 轴线 ----------------
  draw.line(P(210, 30), P(640, 30), stroke: st(ink, 1.2pt))
  draw.line(P(210, 150), P(640, 150), stroke: st(ink, 1.2pt))
  draw.line(P(210, 305), P(640, 305), stroke: st(ink, 1.2pt))
  draw.line(P(210, 458), P(640, 458), stroke: st(ink, 1.2pt))
  draw.line(P(210, 555), P(640, 555), stroke: st(ink, 1pt))
  draw.line(P(210, 700), P(640, 700), stroke: st(ink, 1.2pt))

  // ---------------- 1) Haemonchus ----------------
  txt(240, 42, [Haemonchus], size: 7.6pt, weight: "bold", style: "italic", anchor: "west")
  txt(240, 96, [产羔], size: 7.2pt, anchor: "west")
  draw.rect(P(237, 105), P(275, 111), fill: rgb("#222222"), stroke: none)
  pl(g1s, stroke: st(c-blue, 1.8pt))
  pl(g1d, stroke: st(c-dash, 1.6pt, dash: (array: (4pt, 2.6pt))))

  // ---------------- 2) Teladorsagia ----------------
  txt(235, 192, [Teladorsagia], size: 7.6pt, weight: "bold", style: "italic", anchor: "west")
  pl(g2s, stroke: st(c-blue, 1.8pt))
  pl(g2d, stroke: st(c-dash, 1.6pt, dash: (array: (4pt, 2.6pt))))
  // 图例（右侧）
  draw.line(P(720, 210), P(790, 210), stroke: st(c-blue, 1.8pt))
  txt(798, 210, [牧场感染性幼虫], size: 6.8pt, anchor: "west")
  draw.line(P(720, 242), P(790, 242), stroke: st(c-dash, 1.6pt, dash: (array: (4pt, 2.6pt))))
  txt(798, 242, [羔羊虫负荷], size: 6.8pt, anchor: "west")

  // ---------------- 3) Trichostrongylus ----------------
  txt(232, 340, [Trichostrongylus], size: 7.6pt, weight: "bold", style: "italic", anchor: "west")
  pl(g3s, stroke: st(c-blue, 1.8pt))
  pl(g3d, stroke: st(c-dash, 1.6pt, dash: (array: (4pt, 2.6pt))))

  // ---------------- 4) 气温 ----------------
  txt(35, 495, [平均气温], size: 7.8pt, weight: "bold")
  txt(78, 515, [(°C)], size: 7.8pt, weight: "bold")
  for v in (0, 10, 20, 30) {
    let y = 555 - v * 2.4
    draw.line(P(200, y), P(210, y), stroke: st(ink, 0.9pt))
    txt(195, y, str(v), size: 6.8pt, anchor: "east")
  }
  pl(tmax, stroke: st(c-blue, 1.7pt))
  pl(tmin, stroke: st(c-dash, 1.7pt))
  txt(610, tmax.at(9).at(1) - 10, [最高], size: 7pt)
  txt(610, tmin.at(7).at(1) + 10, [最低], size: 7pt)

  // ---------------- 5) 降雨量（柱状） ----------------
  txt(60, 640, [平均降雨量], size: 7.8pt, weight: "bold")
  txt(88, 660, [（mm）], size: 7.8pt, weight: "bold")
  for v in (0, 50, 100, 150) {
    let y = 700 - v * 0.6
    draw.line(P(200, y), P(210, y), stroke: st(ink, 0.9pt))
    txt(195, y, str(v), size: 6.8pt, anchor: "east")
  }
  for i in range(0, 24) {
    let x = 238 + i * 16.4
    let h = rain.at(i) * 0.6
    let col = if rain-col.at(i) == 0 { rgb("#b8cce4") } else { rgb("#f0c090") }
    rect(x, 700 - h, x + 13, 700, fill: col, stroke: st(rgb("#555555"), 0.4pt))
  }

  // ---------------- 季节标签 ----------------
  let seasons = ((268, [春季]), (343, [夏季]), (435, [秋季]), (520, [冬季]), (585, [春季]), (642, [夏季]))
  for s in seasons {
    txt(s.at(0), 722, s.at(1), size: 7.4pt)
  }
})
