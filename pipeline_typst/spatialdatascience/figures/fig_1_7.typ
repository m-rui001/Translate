// =====================================================================
// 图 1.7 —— sf 及其依赖关系（CeTZ 手工重绘）
// 原图：pipeline_typst/spatialdatascience/figures/fig_1_7.png（1143×794 px）
//
// 画面构成：
//   * 上层 R 包（黄色）：CRAN 包、stars、DBI、tidyverse、units、RNetCDF、
//     ncmmeta、lwgeom、s2；中间粉色框为 sf；绿色框为空间数据库；
//   * 下层青绿色框（蓝边框内）为 C/C++ 库：netcdf、liblwgeom、GEOS、
//     s2geometry、udunits2、GDAL、PROJ 及 100+ 库堆叠；
//   * 黑色箭头：包之间的依赖（实线强依赖、虚线弱依赖）；
//   * 红色箭头：sf 及各 R 包对 C/C++ 库的调用关系。
// 坐标沿用原图像素（左上原点、y 向下），由 P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1143×794，宽 18 cm
#let u = 18 / 1143
#set page(width: 18cm, height: 794 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.2pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-yellow = rgb("#ffcc00") // R 包
#let c-green  = rgb("#99cc00") // 空间数据库
#let c-teal   = rgb("#33cccc") // C/C++ 库
#let c-pink   = rgb("#ffcc99") // sf
#let c-red    = rgb("#ed1c24") // 调用/依赖箭头
#let c-cyan   = rgb("#33b5c4") // 蓝色外框与底部说明

// 线型
#let boxline = stroke(paint: black, thickness: 1.1pt)
#let arrb = stroke(paint: black, thickness: 1.1pt)
#let arrd = (paint: black, thickness: 1.1pt, dash: "dashed")
#let arrr = stroke(paint: c-red, thickness: 1.1pt)

// 矩形框 + 居中文字（两行文本用 "\n" 分行）
#let boxit(x0, x1, y0, y1, fill, body, size: 9.2pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: boxline)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2),
    text(size: size, fill: black, body))
}

// 箭头线（可折线）；dash: true 用虚线；red: true 用红色
#let arrow(pts, dash: false, red: false, scale: 0.62) = {
  let st = if red { arrr } else if dash { arrd } else { arrb }
  let coords = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..coords, stroke: st, mark: (end: "stealth", scale: scale))
}

#context canvas({
  import draw: *
  // 白色满幅底板
  rect(P(0, 0), P(1143, 794), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 蓝色外框（C/C++ 库区域）与底部说明
  // -------------------------------------------------------------------
  rect(P(9, 344), P(1133, 784), fill: none, stroke: 1.3pt + c-cyan)
  content(P(1112, 741), anchor: "east", text(size: 11.5pt, fill: c-cyan)[C/C++ 库])
  content(P(1112, 771), anchor: "east", text(size: 11.5pt, fill: c-cyan)[由更大的社区使用和维护])

  // -------------------------------------------------------------------
  // 2. 下层 C/C++ 库（青绿色框）
  // -------------------------------------------------------------------
  boxit(70, 169, 375, 431, c-teal, "netcdf")
  boxit(394, 540, 374, 430, c-teal, "liblwgeom")
  boxit(600, 698, 375, 431, c-teal, "GEOS")
  boxit(745, 905, 374, 430, c-teal, "s2geometry")
  boxit(950, 1096, 374, 430, c-teal, "udunits2")
  boxit(185, 283, 495, 551, c-teal, "GDAL")
  boxit(374, 472, 495, 551, c-teal, "PROJ")

  // 100+ 库堆叠（三张卡片错位叠放，最前一张居中写省略号）
  boxit(185, 283, 604, 660, c-teal, "s", size: 10pt)
  boxit(205, 304, 623, 679, c-teal, "s", size: 10pt)
  boxit(228, 326, 640, 696, c-teal, "…", size: 10pt)
  content(P(258, 723), text(size: 11pt, align(center)[100+\
libraries]))

  // 库旁说明文字（左对齐）
  content(P(213, 378), anchor: "west", text(size: 9.6pt)[n-D ST\
arrays])
  content(P(28, 527), anchor: "west", text(size: 9.6pt)[I/O: files,\
webservices,\
databases;\
reprojection])
  content(P(560, 470), anchor: "west", text(size: 9pt)[PostGIS\
extras])
  content(P(657, 473), anchor: "west", text(size: 9pt)[R2\
geometry])
  content(P(747, 470), anchor: "west", text(size: 9pt)[S2\
geometry])
  content(P(952, 470), anchor: "west", text(size: 9.6pt)[units of\
measurement,\
units database])
  content(P(372, 597), anchor: "west", text(size: 9.6pt)[reprojection,\
datum transformation,\
CRS database])

  // -------------------------------------------------------------------
  // 3. 上层 R 包（黄色）与 sf（粉色）、空间数据库（绿色）
  // -------------------------------------------------------------------
  boxit(247, 393, 11, 100, c-yellow)[\~800\
CRAN pkgs]
  boxit(97, 221, 122, 178, c-yellow, "stars")
  boxit(517, 585, 44, 100, c-yellow, "DBI")
  boxit(642, 775, 44, 100, c-green)[spatial\
databases]
  boxit(961, 1085, 179, 235, c-yellow, "units")
  boxit(47, 171, 267, 323, c-yellow, "RNetCDF")
  boxit(216, 314, 267, 323, c-yellow, "ncmmeta")
  boxit(451, 576, 267, 323, c-yellow, "lwgeom")
  boxit(762, 886, 267, 323, c-yellow, "s2")

  // tidyverse 卡片堆叠（4 张错位叠放，最前一张写名称）
  draw.rect(P(825, 44), P(949, 100), fill: c-yellow, stroke: boxline)
  draw.rect(P(839, 59), P(963, 115), fill: c-yellow, stroke: boxline)
  draw.rect(P(856, 72), P(980, 128), fill: c-yellow, stroke: boxline)
  boxit(876, 1000, 84, 140, c-yellow, "tidyverse")

  // sf 框（粉色填充、红色边框）
  draw.rect(P(384, 177), P(444, 237), fill: c-pink, stroke: 1.1pt + c-red)
  content(P(414, 207), text(size: 11pt, fill: black)[sf])

  // -------------------------------------------------------------------
  // 4. 黑色依赖箭头
  // -------------------------------------------------------------------
  // CRAN → sf（从 CRAN 底部斜向下到 sf 顶部）
  arrow(((348, 100), (394, 177)))
  // stars → sf（实线强依赖）
  arrow(((221, 152), (384, 205)))
  // stars ⇢ RNetCDF、ncmmeta（虚线弱依赖）
  arrow(((150, 178), (120, 267)), dash: true)
  arrow(((196, 178), (258, 267)), dash: true)
  // ncmmeta → RNetCDF（实线）
  arrow(((216, 295), (171, 295)))
  // sf → DBI（实线）
  arrow(((423, 177), (551, 100)))
  // DBI ⇢ spatial databases（虚线）
  arrow(((585, 72), (642, 72)), dash: true)
  // sf ⇢ tidyverse（虚线）
  arrow(((444, 195), (825, 112)), dash: true)
  // sf → units（实线）
  arrow(((444, 205), (961, 207)))
  // sf ⇢ lwgeom（虚线）
  arrow(((436, 237), (468, 267)), dash: true)
  // sf → s2（实线）
  arrow(((444, 216), (762, 291)))

  // -------------------------------------------------------------------
  // 5. 红色调用箭头（R 包 → C/C++ 库）
  // -------------------------------------------------------------------
  // RNetCDF → netcdf
  arrow(((114, 323), (114, 375)), red: true)
  // sf → netcdf? 实际图中为 sf 斜向 netcdf 的左线：sf→GDAL 与 sf→PROJ
  arrow(((399, 237), (251, 495)), red: true)
  arrow(((388, 237), (350, 410), (402, 495)), red: true)
  // sf → lwgeom 下方 liblwgeom：经 lwgeom 传递（红色在 lwgeom 底）
  arrow(((495, 323), (489, 374)), red: true)
  // sf → GEOS（折线：斜向右下，再竖直向下）
  arrow(((444, 216), (638, 272), (643, 375)), red: true)
  // liblwgeom → GEOS（红色水平）
  arrow(((540, 404), (600, 404)), red: true)
  // liblwgeom → PROJ（红色斜向下）
  arrow(((445, 430), (445, 495)), red: true)
  // GDAL → netcdf（红色斜向上）
  arrow(((205, 495), (149, 431)), red: true)
  // GDAL → PROJ（红色水平）
  arrow(((283, 523), (374, 523)), red: true)
  // GDAL → 100+ 库（红色竖直向下）
  arrow(((241, 551), (241, 604)), red: true)
  // units → udunits2
  arrow(((1023, 235), (1023, 374)), red: true)
  // s2 → s2geometry
  arrow(((825, 323), (825, 374)), red: true)
})
