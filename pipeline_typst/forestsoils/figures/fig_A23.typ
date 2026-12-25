// =====================================================================
// 图 A.23 —— 夏威夷某岛（Kauai/考艾岛）土壤纲分布图
// 原图：figures/fig_A23.png（1162×544 px）
// 绿色 Mollisols、紫色 Andisols、褐色 Histosols、黄色 Entisols、红色
// Oxisols；右侧 "Soil Orders" 图例与指北针。注：为简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1162
#let H = 544
#let u = 15.0 / W
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let poly(..pts, fill: none, stroke: none) = draw.line(..pts, close: true, fill: fill, stroke: stroke)
#let ell(x, y, rx, ry, fill) = draw.circle(P(x, y), radius: ((rx + ry) / 2) * u, fill: fill, stroke: none)

#let ink = rgb("#1a1a1a")
#let andi = rgb("#7a2a8a")
#let enti = rgb("#f0e070")
#let hist = rgb("#8a7a4a")
#let moll = rgb("#8ab89a")
#let oxi = rgb("#e03030")
#let isl = (paint: rgb("#3a3a3a"), thickness: 0.7pt)
#let T(x, y, body, anchor: "west", size: 10pt, fill: ink, weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ---------- 岛屿轮廓（简化） ----------
  let main = ((8, 330), (40, 300), (80, 280), (120, 290), (160, 270), (220, 250), (280, 230), (330, 230), (390, 220), (450, 230), (510, 220), (560, 200), (620, 190), (680, 170), (720, 150), (760, 140), (820, 130), (860, 110), (900, 100), (940, 80), (980, 90), (1000, 120), (990, 160), (960, 190), (930, 220), (900, 250), (880, 290), (840, 320), (810, 360), (770, 390), (730, 410), (690, 430), (650, 450), (600, 460), (550, 450), (500, 470), (450, 480), (390, 490), (340, 480), (290, 490), (250, 480), (200, 470), (160, 450), (120, 440), (80, 420), (50, 390), (25, 360))
  poly(..main.map(p => P(p.at(0), p.at(1))), fill: moll, stroke: isl)
  // 紫色 Andisols（南部/东南部）
  let purp = ((210, 300), (260, 280), (320, 290), (360, 320), (420, 330), (490, 330), (560, 350), (600, 390), (580, 430), (540, 460), (490, 470), (450, 480), (390, 490), (340, 480), (290, 490), (250, 480), (220, 450), (190, 420), (180, 370), (190, 330))
  poly(..purp.map(p => P(p.at(0), p.at(1))), fill: andi, stroke: isl)
  // 褐色 Histosols 斑块
  for (x, y, w, h) in ((400, 310, 80, 40), (310, 290, 60, 34), (520, 350, 70, 36), (470, 390, 60, 40), (250, 400, 50, 34)) {
    ell(x + w / 2, y + h / 2, w / 2, h / 2, hist)
  }
  // 黄色 Entisols 斑块（东北部与中部）
  for (x, y, w, h) in ((840, 150, 70, 44), (900, 120, 60, 36), (760, 190, 60, 36), (660, 220, 60, 36), (560, 280, 60, 40), (600, 310, 56, 34)) {
    ell(x + w / 2, y + h / 2, w / 2, h / 2, enti)
  }
  // 东北部绿色带
  for (x, y, w, h) in ((960, 140, 60, 40), (990, 180, 50, 36), (920, 250, 60, 40), (860, 320, 60, 40), (800, 370, 60, 36)) {
    ell(x + w / 2, y + h / 2, w / 2, h / 2, moll)
  }
  // 东端红色 Oxisols 小岛
  ell(1080, 190, 26, 18, oxi)
  ell(1100, 180, 14, 12, enti)
  // 海岸描边
  draw.line(..main.map(p => P(p.at(0), p.at(1))), close: true, stroke: isl)

  // ---------- 图例 ----------
  T(755, 308, [土壤纲], size: 13pt, weight: "bold")
  let leg = ((andi, [火山灰土]), (enti, [新成土]), (hist, [有机土]), (moll, [软土]), (oxi, [氧化土]))
  for (i, (c, lab)) in leg.enumerate() {
    let yy = 342 + i * 38
    draw.rect(P(758, yy - 15), P(802, yy + 15), fill: c, stroke: (paint: rgb("#555555"), thickness: 0.5pt))
    T(814, yy, lab, size: 12pt)
  }
  // ---------- 指北针 ----------
  let cx = 990; let cy = 475
  poly(P(cx, cy - 36), P(cx + 8, cy - 8), P(cx + 34, cy - 18), P(cx + 10, cy + 2), P(cx + 28, cy + 30), P(cx, cy + 10), P(cx - 28, cy + 30), P(cx - 10, cy + 2), P(cx - 34, cy - 18), P(cx - 8, cy - 8), fill: ink)
  T(cx, cy - 52, [北], anchor: "center", size: 10pt, weight: "bold")
  T(cx, cy + 50, [南], anchor: "center", size: 10pt, weight: "bold")
  T(cx - 48, cy, [西], anchor: "center", size: 10pt, weight: "bold")
  T(cx + 48, cy, [东], anchor: "center", size: 10pt, weight: "bold")
})
