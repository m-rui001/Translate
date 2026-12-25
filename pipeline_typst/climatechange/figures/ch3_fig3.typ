// =====================================================================
// 图 3-3 —— 北美冬季厄尔尼诺（上）与拉尼娜（下）型天气格局
// 原图：figures/ch3_fig3.png（1200×1613）
// 灰阶北美底图（含简化州界）；橙色=偏暖、绿色=偏湿、紫色=偏干；
// 红色/蓝色粗箭头分别表示伸展的太平洋急流与多变的极地急流。
// 地图为矢量示意近似（原图为 NOAA 灰阶地形渲染）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 1613
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, ellipse, curve) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse, kit.curve)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

#let c-land = rgb("#d5d5d5")
#let c-edge = rgb("#8f8f8f")
#let c-state = rgb("#f2f2f2")
#let c-orange = rgb("#e59a3c")
#let c-green = rgb("#5cae4e")
#let c-purple = rgb("#8b5a9e")
#let c-blue = rgb("#4a8fc4")
#let c-red = rgb("#d94f45")
#let c-bluarrow = rgb("#2f7fc1")

// 北美大陆轮廓（像素坐标，原图 1200 宽）
#let namerica = ((18, 128), (110, 96), (230, 52), (390, 34), (500, 22), (640, 16), (760, 40), (850, 100), (892, 160), (930, 108), (1012, 140), (1052, 200), (1080, 300), (1010, 362), (980, 432), (930, 500), (880, 468), (902, 420), (940, 380), (902, 320), (852, 330), (820, 380), (840, 440), (822, 520), (800, 620), (782, 720), (742, 742), (720, 680), (700, 600), (640, 560), (560, 560), (500, 520), (460, 560), (400, 600), (360, 680), (320, 742), (280, 720), (260, 650), (240, 580), (210, 520), (160, 480), (130, 400), (120, 330), (80, 280), (40, 220))

// 各面板共用的底图绘制（dy 为纵向偏移）
#let basemap(dy) = {
  let shift(p) = (p.at(0), p.at(1) + dy)
  pl(namerica.map(shift), fill: c-land, stroke: st(c-edge, 1.1pt), close: true)
  // 阿拉斯加西侧小岛与加拿大北极群岛（简化）
  for isl in (((60, 70), (120, 55), (160, 78), (120, 100)), ((620, 6), (720, 0), (800, 12), (720, 26)), ((820, 30), (900, 20), (960, 42), (880, 58))) {
    pl(isl.map(shift), fill: c-land, stroke: st(c-edge, 0.8pt), close: true)
  }
  // 美加边界与美墨边界（浅色）
  curve(((360, 300 + dy), (520, 318 + dy), (700, 310 + dy), (880, 300 + dy)), stroke: st(c-state, 1.6pt))
  curve(((390, 560 + dy), (520, 580 + dy), (660, 590 + dy), (800, 600 + dy)), stroke: st(c-state, 1.6pt))
  // 简化州界：纵向
  for (x0, x1) in ((430, 418), (500, 490), (570, 562), (640, 635), (710, 708), (770, 765)) {
    curve(((x0, 322 + dy), (x0 - 4, 430 + dy), (x1, 560 + dy)), stroke: st(c-state, 1.1pt))
  }
  // 横向州界
  for (y0, y1) in ((380, 385), (440, 445), (495, 498)) {
    curve(((390, y0 + dy), (540, y0 - 3 + dy), (700, y1 + dy), (860, y1 - 2 + dy)), stroke: st(c-state, 1.1pt))
  }
  // 大湖区（白色小水体，示意）
  curve(((690, 330 + dy), (710, 300 + dy), (750, 305 + dy), (760, 335 + dy), (735, 350 + dy), (700, 348 + dy)), stroke: st(c-state, 2.0pt), close: true)
}

// 粗箭头头部（三角形）
#let head(x, y, ang, size, col) = {
  let a = ang * 1deg
  let p1 = (x - size * calc.cos(a) + size * 0.45 * calc.sin(a), y - size * calc.sin(a) - size * 0.45 * calc.cos(a))
  let p2 = (x - size * calc.cos(a) - size * 0.45 * calc.sin(a), y - size * calc.sin(a) + size * 0.45 * calc.cos(a))
  pl(((x, y), p1, p2), fill: col, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 上面板：厄尔尼诺型 ============
  basemap(0)
  // 偏暖区（阿拉斯加—加拿大西部—五大湖）
  ellipse(400, 170, 250, 70, fill: c-orange.transparentize(45%), stroke: none)
  ellipse(560, 235, 255, 88, fill: c-orange.transparentize(45%), stroke: none)
  ellipse(730, 315, 160, 62, fill: c-orange.transparentize(45%), stroke: none)
  // 偏湿区（美国南部带状）
  ellipse(650, 485, 230, 34, fill: c-green.transparentize(35%), stroke: none)
  ellipse(430, 505, 95, 24, fill: c-green.transparentize(35%), stroke: none)
  // 偏干区（美国东南部）
  ellipse(760, 430, 115, 42, fill: c-purple.transparentize(35%), stroke: none)

  // 伸展的太平洋急流（红色粗曲线 + 箭头）
  curve(((0, 465), (200, 440), (430, 420), (650, 450), (880, 470), (1048, 440)), stroke: st(c-red, 7pt))
  head(1095, 410, 155, 58, c-red)

  txt(112, 330, [L], size: 22pt, fill: rgb("#6f6f6f"))
  txt(95, 378, [低压], size: 8.4pt, fill: rgb("#6f6f6f"))
  txt(570, 222, [更暖], size: 9.6pt, weight: "bold")
  txt(650, 490, [更湿], size: 9.6pt, weight: "bold")
  txt(872, 432, [更干], size: 9.6pt, weight: "bold")
  txt(280, 480, [延伸], size: 9.6pt, fill: c-red)
  txt(280, 512, [太平洋急流，], size: 9.6pt, fill: c-red)
  txt(280, 544, [增强的风暴], size: 9.6pt, fill: c-red)
  txt(280, 576, [路径], size: 9.6pt, fill: c-red)
  txt(8, 790, [冬季厄尔尼诺型], size: 6.8pt, fill: luma(120), anchor: "west")
  txt(1140, 790, [NOAA Climate.gov], size: 6.8pt, fill: luma(120), anchor: "east")

  // ============ 下面板：拉尼娜型 ============
  basemap(800)
  // 偏冷区（阿拉斯加—加拿大）
  ellipse(430, 960, 290, 95, fill: c-blue.transparentize(45%), stroke: none)
  ellipse(640, 1030, 240, 92, fill: c-blue.transparentize(45%), stroke: none)
  // 偏湿区（太平洋西北 + 大湖区—东北部）
  ellipse(450, 1280, 75, 95, fill: c-green.transparentize(35%), stroke: none)
  ellipse(880, 1310, 90, 42, fill: c-green.transparentize(35%), stroke: none)
  // 偏干区（美国南部 + 东南部）
  ellipse(610, 1400, 180, 48, fill: c-purple.transparentize(35%), stroke: none)
  ellipse(880, 1455, 110, 42, fill: c-purple.transparentize(35%), stroke: none)
  // 偏暖区（大西洋沿岸）
  ellipse(980, 1390, 110, 55, fill: c-orange.transparentize(45%), stroke: none)

  // 多变的极地急流（蓝色粗曲线 + 箭头）
  curve(((0, 1230), (220, 1160), (480, 1170), (680, 1280), (880, 1350), (1055, 1340)), stroke: st(c-bluarrow, 7pt))
  head(1090, 1334, -8, 58, c-bluarrow)

  txt(132, 1285, [H], size: 22pt, fill: rgb("#6f6f6f"))
  txt(110, 1330, [阻塞], size: 8.4pt, fill: rgb("#6f6f6f"))
  txt(110, 1356, [高压], size: 8.4pt, fill: rgb("#6f6f6f"))
  txt(235, 1208, [变量], size: 9.6pt, fill: c-bluarrow)
  txt(235, 1238, [极地急流], size: 9.6pt, fill: c-bluarrow)
  txt(650, 1215, [更冷], size: 9.6pt, weight: "bold")
  txt(500, 1278, [更湿], size: 9.6pt, weight: "bold")
  txt(770, 1318, [更湿], size: 9.6pt, weight: "bold")
  txt(590, 1400, [更干], size: 9.6pt, weight: "bold")
  txt(880, 1450, [更干], size: 9.6pt, weight: "bold")
  txt(930, 1368, [更暖], size: 9.4pt, weight: "bold")
  txt(8, 1598, [冬季拉尼娜型], size: 6.8pt, fill: luma(120), anchor: "west")
  txt(1140, 1598, [NOAA Climate.gov], size: 6.8pt, fill: luma(120), anchor: "east")
})
