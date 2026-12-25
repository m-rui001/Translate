// 图 18.1　拉帕努伊（复活节岛）地图（原图 1119×779 px）
// 语义：岛屿轮廓、西部区/东部区、主要遗址点（彩色点标示奥龙戈、拉诺考、特雷瓦卡等）。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11.19cm, height: 7.79cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 4.8pt, lang: "zh", region: "cn")

#let W = 1119
#let H = 779
#let u = 0.01cm
#let P(x, y) = (x * u, -y * u)

#let sea = rgb(227, 241, 245)
#let land = rgb(238, 242, 226)
#let coast = rgb(80, 112, 78)
#let ink = rgb(40, 40, 40)
#let gridc = rgb(203, 224, 233)

#let island = (
  ((241,544), (277,565), (313,559), (351,534), (382,497), (435,479), (456,475), (490,474), (530,465), (567,438), (569,433), (576,429), (571,429), (572,425), (580,426), (598,414), (596,413), (597,397), (605,397), (608,400), (605,406), (607,409), (615,404), (611,405), (612,401), (618,402), (650,390), (677,384), (742,380), (775,375), (776,367), (781,364), (787,366), (791,372), (854,337), (959,315), (1018,278), (1023,268), (1023,256), (1029,255), (1031,251), (1031,236), (1035,236), (1035,243), (1039,234), (1002,193), (999,194), (997,191), (969,186), (934,194), (899,209), (874,215), (836,208), (761,176), (720,166), (534,85), (488,78), (442,104), (440,120), (437,120), (431,111), (429,120), (426,119), (426,115), (372,166), (339,213), (338,217), (342,220), (342,224), (335,226), (340,226), (341,229), (333,231), (287,372), (292,376), (292,385), (283,386), (258,463), (241,496), (240,501), (245,503), (241,506), (241,513), (238,514), (237,509), (234,521)),
)

#let dots = (
  (555, 130, ink), (452, 180, rgb(140, 90, 40)), (765, 265, ink), (835, 330, ink),
  (785, 368, ink), (870, 387, ink), (350, 406, ink), (305, 465, ink),
  (414, 459, ink), (515, 484, ink), (622, 463, ink), (285, 519, rgb(195, 60, 55)),
  (255, 558, rgb(85, 135, 85)), (231, 649, ink),
)

#let labels = (
  (287, 82, "西部区", 6.8pt, ink, "center", "bold"),
  (285, 110, "Ko Tu 'u Koto te Mata Nui", 4.8pt, ink, "center", "normal"),
  (600, 85, "阿纳克纳（'Anakena）", 4.8pt, ink, "west", "normal"),
  (280, 220, "马乌纳阿罗伊（Terevaka）", 4.8pt, ink, "center", "normal"),
  (180, 378, "汉加罗阿（Hanga Roa）", 4.8pt, ink, "center", "normal"),
  (135, 481, "奥龙戈（'Orongo）", 4.8pt, rgb(195, 60, 55), "center", "normal"),
  (135, 505, "马塔维里（Mataveri）", 4.8pt, ink, "center", "normal"),
  (110, 573, "拉诺考（Rano Kau）", 4.8pt, rgb(60, 115, 60), "center", "normal"),
  (955, 242, "普卡莆基（Pu 'u Ka Tiki）", 4.8pt, ink, "center", "normal"),
  (948, 266, "汤加里基（Tongariki）", 4.8pt, ink, "center", "normal"),
  (950, 340, "波伊克（Poike）", 4.8pt, ink, "center", "normal"),
  (590, 408, "拉诺拉拉库（Rano Raraku）", 4.8pt, ink, "center", "normal"),
  (715, 412, "东部区", 6.8pt, ink, "center", "bold"),
  (535, 430, "汉加皮科（Hanga Piko）", 4.8pt, ink, "center", "normal"),
  (585, 447, "Ko Tu 'u Hotu Iti te Mata Iti", 4.8pt, ink, "center", "normal"),
  (845, 456, "阿卡汉加（Akahanga）", 4.8pt, ink, "center", "normal"),
  (750, 472, "瓦伊胡（Vaihu）", 4.8pt, ink, "center", "normal"),
  (635, 525, "维纳普（Vinapu）", 4.8pt, ink, "center", "normal"),
  (385, 671, "莫图努伊（Motu Nui）", 4.8pt, ink, "center", "normal"),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: sea, stroke: none)

  // 经纬网格
  for x in range(0, 12) {
    draw.line(P(x * 100, 0), P(x * 100, H), stroke: (paint: gridc, thickness: 0.3pt))
  }
  for y in range(0, 8) {
    draw.line(P(0, y * 100), P(W, y * 100), stroke: (paint: gridc, thickness: 0.3pt))
  }

  // 岛屿陆地
  for poly in island {
    draw.line(..poly.map(p => P(p.at(0), p.at(1))), close: true, fill: land, stroke: (paint: coast, thickness: 1.0pt))
  }

  // 遗址圆点
  for (x, y, col) in dots {
    draw.circle(P(x, y), radius: 5.0 * u, fill: col, stroke: none)
  }

  // 名称标注
  for (x, y, txt, sz, col, anchor, weight) in labels {
    draw.content(P(x, y), text(size: sz, fill: col, weight: if weight == "bold" { "bold" } else { "regular" }, txt), anchor: anchor)
  }

  // 指北针
  draw.line(P(1000, 160), P(1000, 122), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(994, 136), P(1000, 122), P(1006, 136), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(1000, 82), text(size: 7pt, weight: "bold", fill: ink)[N], anchor: "center")

  // 比例尺
  draw.line(P(153, 721), P(263, 721), stroke: (paint: ink, thickness: 2.5pt))
  draw.line(P(153, 714), P(153, 728), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(263, 714), P(263, 728), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(158, 696), text(size: 5pt, fill: ink)[0], anchor: "center")
  draw.content(P(212, 688), text(size: 5.5pt, fill: ink)[5 千米], anchor: "center")
})
