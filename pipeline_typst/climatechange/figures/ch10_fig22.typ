// =====================================================================
// 图 10-22 —— 2040–2070 年美国中西部平均降水百分比变化
// 原图：figures/ch10_fig22.png（1063×956）
// 五级蓝色色阶（3–5%、5–7%、7–8%、8–11%、11–15%）；
// 州界与州名保留，右下指北针与比例尺，右上图例。
// 州轮廓为矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_midwest.typ": mw-states

#let W = 1063
#let H = 956
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt, pl, ellipse) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse)
#let u = kit.u

#set page(width: 16.25cm, height: 12.65cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let ox = 55
#let oy = 45
#let sx = (855 - 55) / 500.0
#let sy = (870 - 45) / 520.0
#let M(p) = (ox + p.at(0) * sx, oy + p.at(1) * sy)
#let MX(x) = ox + x * sx
#let MY(y) = oy + y * sy

// 五级色阶
#let c3 = rgb("#cfe4e8")
#let c5 = rgb("#a9c8d4")
#let c7 = rgb("#7fa8bd")
#let c8 = rgb("#4f7f9f")
#let c11 = rgb("#2f5f80")
#let col = c8

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 州底色（中深蓝 8–11）
  for s in mw-states {
    pl(s.at(1).map(M), fill: col, stroke: st(rgb("#1a2a3a"), 1.1pt), close: true)
  }
  // 覆盖色块（按原图分布：北部深、南部浅）
  // 明尼苏达北部深色 11–15
  ellipse(MX(65), MY(60), 55 * sx, 60 * sy, fill: c11.transparentize(10%), stroke: none)
  ellipse(MX(140), MY(40), 55 * sx, 42 * sy, fill: c11.transparentize(15%), stroke: none)
  // 威斯康星中北部深色
  ellipse(MX(225), MY(130), 68 * sx, 70 * sy, fill: c11.transparentize(12%), stroke: none)
  // 密歇根下半岛深色
  ellipse(MX(435), MY(195), 55 * sx, 70 * sy, fill: c11.transparentize(18%), stroke: none)
  // 爱荷华大部中等偏深
  ellipse(MX(80), MY(250), 85 * sx, 65 * sy, fill: c7.transparentize(25%), stroke: none)
  ellipse(MX(50), MY(220), 40 * sx, 35 * sy, fill: c8.transparentize(10%), stroke: none)
  // 伊利诺伊/印第安纳浅色 3–7
  ellipse(MX(220), MY(320), 80 * sx, 80 * sy, fill: c3.transparentize(15%), stroke: none)
  ellipse(MX(330), MY(320), 75 * sx, 70 * sy, fill: c3.transparentize(20%), stroke: none)
  ellipse(MX(300), MY(245), 65 * sx, 40 * sy, fill: c5.transparentize(20%), stroke: none)
  // 俄亥俄北部浅色
  ellipse(MX(440), MY(285), 68 * sx, 55 * sy, fill: c3.transparentize(25%), stroke: none)
  // 密苏里中北部浅色
  ellipse(MX(100), MY(360), 85 * sx, 55 * sy, fill: c5.transparentize(15%), stroke: none)
  ellipse(MX(140), MY(440), 70 * sx, 45 * sy, fill: c3.transparentize(20%), stroke: none)
  // 肯塔基中北部浅色
  ellipse(MX(330), MY(430), 95 * sx, 42 * sy, fill: c5.transparentize(15%), stroke: none)
  ellipse(MX(430), MY(390), 50 * sx, 30 * sy, fill: c3.transparentize(20%), stroke: none)

  // 重新描州界与州名
  for s in mw-states {
    pl(s.at(1).map(M), fill: none, stroke: st(rgb("#1a2a3a"), 1.1pt), close: true)
  }
  for s in mw-states {
    let lp = s.at(2)
    let fullname = s.at(0)
    txt(MX(lp.at(0)), MY(lp.at(1)), fullname, size: 13pt)
  }
  // 用完整州名替代缩写
  let names = (("明尼苏达州", 75, 105), ("威斯康星州", 210, 140), ("密歇根州", 345, 96), ("密歇根州", 430, 205), ("艾奥瓦州", 82, 245), ("伊利诺伊州", 222, 300), ("印第安纳州", 326, 298), ("俄亥俄州", 432, 295), ("密苏里州", 105, 395), ("肯塔基州", 335, 428))
  // 重绘白色遮罩（把缩写盖掉，写全名）
  for n in names {
    let x = MX(n.at(1))
    let y = MY(n.at(2))
    let w = if n.at(0) == "明尼苏达州" or n.at(0) == "威斯康星州" or n.at(0) == "伊利诺伊州" or n.at(0) == "密苏里州" or n.at(0) == "肯塔基州" { 80 } else { 60 }
    rect(x - w / 2 - 4, y - 11, x + w / 2 + 4, y + 12, fill: white.transparentize(72%), stroke: none)
    txt(x, y, n.at(0), size: 12.5pt)
  }

  // 图例（右上）
  txt(852, 92, [平均值的百分比变化], size: 12.5pt, anchor: "west")
  txt(852, 118, [降水（2040—2070 年）], size: 12.5pt, anchor: "west")
  let leg = ((c3, "3 - 5"), (c5, "5 - 7"), (c7, "7 - 8"), (c8, "8 - 11"), (c11, "11 - 15"))
  for i in range(leg.len()) {
    let y = 160 + i * 46
    rect(852, y, 910, y + 36, fill: leg.at(i).at(0), stroke: st(luma(120), 0.8pt))
    txt(922, y + 18, leg.at(i).at(1), size: 12.5pt, anchor: "west")
  }

  // 指北针
  txt(925, 705, [N], size: 18pt)
  pl(((925, 722), (895, 790), (925, 778)), fill: ink, stroke: none, close: true)
  pl(((925, 722), (955, 790), (925, 778)), fill: white, stroke: st(ink, 1.2pt), close: true)

  // 比例尺
  let bx0 = 585
  let bx1 = 855
  let by = 905
  for i in range(4) {
    let xa = bx0 + i * (bx1 - bx0) / 4.0
    let xb = bx0 + (i + 1) * (bx1 - bx0) / 4.0
    rect(xa, by, xb, by + 9, fill: if calc.rem(i, 2) == 0 { ink } else { white }, stroke: st(ink, 0.8pt))
  }
  txt(bx0, by + 26, [0], size: 9pt)
  txt(bx0 + (bx1 - bx0) / 4.0, by + 26, [125], size: 9pt)
  txt(bx0 + 2 * (bx1 - bx0) / 4.0, by + 26, [250], size: 9pt)
  txt(bx1, by + 26, [500], size: 9pt)
  txt(bx1 + 16, by + 6, [公里], size: 9pt, anchor: "west")
})
