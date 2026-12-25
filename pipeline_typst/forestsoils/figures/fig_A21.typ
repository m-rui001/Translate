// =====================================================================
// 图 A.21 —— 帕劳（Palau）岛屿土壤纲（Soil Orders）分布图
// 原图：figures/fig_A21.png（681×864 px）
// 左上小图：Babeldaob、Rock Islands、Peleliu、Anguar 及指北针；
// 左下小图：Peleliu 岛土壤纲；右侧主图：Babeldaob 岛；右下角图例
//   Soil Orders：Oxisols、Inceptisols、Histosols、Mollisols、
//   Entisols、Ultisols、Unclassified、Water。
// 注：岛屿轮廓与土壤纲分布为简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 681
#let H = 864
#let u = 11.0 / W
#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let poly(..pts, fill: none, stroke: none) = draw.line(..pts, close: true, fill: fill, stroke: stroke)
#let ell(x, y, rx, ry, fill) = draw.circle(P(x, y), radius: ((rx + ry) / 2) * u, fill: fill, stroke: none)

#let ink = rgb("#1a1a1a")
#let T(x, y, body, anchor: "west", size: 9.5pt, fill: ink, weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let oxi = rgb("#d84a4a")
#let incep = rgb("#d8e8f0")
#let hist = rgb("#a08a5a")
#let moll = rgb("#8ab89a")
#let enti = rgb("#f0e8a8")
#let ulti = rgb("#e8c050")
#let uncl = rgb("#a890a0")
#let water = rgb("#6a9ac0")
#let island-st = (paint: rgb("#4a4a4a"), thickness: 0.6pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左上小图框 =================
  draw.rect(P(8, 10), P(264, 388), stroke: (paint: ink, thickness: 1.4pt), fill: white)
  // Babeldaob 小岛（红色为主）
  let bab_small = ((190, 260), (210, 250), (222, 215), (218, 180), (228, 150), (222, 115), (230, 85), (225, 55), (210, 70), (200, 100), (190, 125), (178, 150), (182, 190), (188, 225))
  poly(..bab_small.map(p => P(p.at(0), p.at(1))), fill: oxi, stroke: island-st)
  // Rock Islands 小点
  for (x, y, r) in ((150, 215, 5), (160, 225, 4), (135, 235, 4), (120, 250, 5), (105, 265, 4), (95, 280, 4), (145, 240, 3), (170, 230, 3)) {
    ell(x, y, r, r * 0.7, moll)
  }
  // Peleliu
  poly(P(70, 330), P(86, 320), P(98, 332), P(82, 345), fill: moll, stroke: island-st)
  // Anguar
  poly(P(18, 352), P(36, 345), P(42, 360), P(24, 368), fill: moll, stroke: island-st)
  T(290, 24, [Babeldaob], size: 11pt, weight: "bold")
  T(110, 78, [Babeldaob], anchor: "center", size: 10pt, weight: "bold")
  T(136, 226, [Rock Islands], anchor: "center", size: 10pt, weight: "bold")
  T(84, 360, [Peleliu], anchor: "center", size: 9pt, weight: "bold")
  T(30, 380, [Anguar], anchor: "center", size: 9pt, weight: "bold")
  // 指北针（简化星形）
  let cx = 232; let cy = 330
  poly(P(cx, cy - 30), P(cx + 6, cy - 6), P(cx + 26, cy - 14), P(cx + 8, cy + 2), P(cx + 22, cy + 22), P(cx, cy + 8), P(cx - 22, cy + 22), P(cx - 8, cy + 2), P(cx - 26, cy - 14), P(cx - 6, cy - 6), fill: ink)
  T(cx, cy - 44, [北], anchor: "center", size: 9pt, weight: "bold")
  T(cx, cy + 46, [南], anchor: "center", size: 9pt, weight: "bold")
  T(cx - 40, cy, [西], anchor: "center", size: 9pt, weight: "bold")
  T(cx + 40, cy, [东], anchor: "center", size: 9pt, weight: "bold")

  // ================= 左下小图框：Peleliu =================
  draw.rect(P(8, 392), P(264, 860), stroke: (paint: ink, thickness: 1.4pt), fill: white)
  T(18, 412, [Peleliu], size: 13pt, weight: "bold")
  // 小岛轮廓（黄绿/棕/绿/蓝混合）
  let pel = ((70, 795), (90, 760), (105, 720), (140, 680), (176, 640), (200, 590), (214, 550), (232, 520), (244, 540), (228, 580), (218, 620), (206, 660), (186, 700), (160, 740), (140, 780), (120, 812), (98, 822))
  poly(..pel.map(p => P(p.at(0), p.at(1))), fill: moll, stroke: island-st)
  poly(P(214, 550), P(214, 500), P(238, 488), P(252, 500), P(240, 520), P(228, 540), fill: enti, stroke: island-st)
  poly(P(176, 640), P(200, 590), P(214, 550), P(232, 560), P(222, 610), P(208, 660), fill: hist, stroke: island-st)
  poly(P(105, 720), P(140, 680), P(176, 640), P(196, 660), P(160, 710), P(130, 740), fill: ulti, stroke: island-st)
  poly(P(70, 795), P(90, 760), P(105, 720), P(130, 700), P(140, 740), P(120, 790), P(98, 815), fill: moll, stroke: island-st)
  poly(P(140, 680), P(176, 640), P(200, 670), P(180, 710), P(150, 720), fill: moll, stroke: island-st)
  ell(150, 700, 8, 14, hist)
  poly(P(130, 680), P(150, 660), P(170, 680), P(150, 700), fill: incep, stroke: island-st)

  // ================= 右侧主图：Babeldaob 大岛 =================
  let bab = ((612, 60), (620, 95), (628, 140), (640, 180), (638, 220), (640, 260), (652, 250), (650, 285), (630, 300), (600, 300), (580, 320), (560, 340), (575, 380), (540, 410), (520, 420), (500, 450), (480, 430), (455, 440), (440, 470), (460, 500), (430, 520), (450, 550), (420, 580), (432, 620), (470, 630), (490, 670), (472, 700), (500, 740), (540, 750), (560, 780), (600, 790), (640, 780), (650, 740), (650, 680), (652, 610), (630, 560), (612, 540), (620, 500), (650, 470), (660, 430), (668, 390), (648, 360), (648, 320), (632, 300), (640, 260), (632, 210), (628, 160), (620, 110), (612, 60))
  poly(..bab.map(p => P(p.at(0), p.at(1))), fill: oxi, stroke: island-st)
  // 边缘与内部其他土壤纲斑块（简化）
  for (x, y, w, h, c) in ((600, 80, 30, 45, oxi), (590, 150, 40, 50, oxi), (610, 220, 34, 50, oxi), (600, 300, 36, 44, incep), (560, 330, 34, 40, oxi), (470, 440, 36, 44, moll), (450, 520, 34, 34, incep), (460, 580, 32, 40, oxi), (480, 660, 40, 44, oxi), (520, 720, 40, 44, oxi), (400, 690, 34, 26, oxi), (360, 700, 28, 22, hist), (560, 770, 34, 24, moll), (600, 780, 36, 26, ulti), (630, 560, 24, 36, oxi), (640, 450, 26, 40, incep), (620, 380, 26, 30, oxi), (560, 180, 30, 50, incep)) {
    ell(x + w / 2, y + h / 2, w / 2, h / 2, c)
  }
  // 海岸线描边
  draw.line(..bab.map(p => P(p.at(0), p.at(1))), close: true, stroke: island-st)
  // 西南小岛（Peleliu 等）
  ell(310, 700, 30, 22, moll)
  ell(280, 720, 20, 16, oxi)
  ell(340, 740, 22, 14, moll)
  ell(370, 760, 22, 16, hist)
  ell(400, 780, 26, 18, moll)

  // ================= 右下角图例 =================
  T(522, 622, [土壤纲], size: 9.5pt, weight: "bold")
  let leg = ((oxi, [氧化土]), (incep, [始成土]), (hist, [有机土]), (moll, [软土]), (enti, [新成土]), (ulti, [老成土]), (uncl, [未分类]), (water, [水体]))
  for (i, (c, lab)) in leg.enumerate() {
    let yy = 646 + i * 24
    draw.rect(P(524, yy - 8), P(556, yy + 8), fill: c, stroke: (paint: rgb("#777777"), thickness: 0.4pt))
    T(564, yy, lab, size: 8pt)
  }
})
