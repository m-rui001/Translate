// =====================================================================
// 图 4.10 —— 双手弯折金属薄片（CeTZ 灰阶矢量示意近似）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_10.png（1118×207 px）
//
// 双手握住一条薄金属片两端并向下弯成弓形（中央上凸）。照片类图像用
// 灰度色块与轮廓线示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1118
#let H = 207
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 弯曲的薄片（弓形，白色带灰边） ----------
  let top = ()
  let bot = ()
  for i in range(0, 151) {
    let x = 92 + (1040 - 92) * i / 150
    let t = (x - 566) / 474
    let yc = 8 + 112 * t * t
    top.push(P(x, yc - 6))
    bot.push(P(x, yc + 10))
  }
  draw.line(..(top + bot.rev()), close: true, fill: rgb("#eeeeee"), stroke: stroke(paint: rgb("#555555"), thickness: 2pt))

  // ---------- 左手（握持端，灰阶） ----------
  // 手掌
  let lh = ((0, 118), (62, 105), (100, 112), (106, 150), (84, 196), (30, 205), (0, 190))
  draw.line(..lh.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b8b8b8"), stroke: stroke(paint: rgb("#444444"), thickness: 1.5pt))
  // 四指（弯曲的灰条）
  for i in range(0, 4) {
    let yy = 118 + i * 19
    let f = ((66, yy), (112, yy + 4), (118, yy + 15), (72, yy + 14))
    draw.line(..f.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#d6d6d6"), stroke: stroke(paint: rgb("#555555"), thickness: 1.2pt))
  }
  // 拇指
  let lthumb = ((28, 128), (78, 136), (86, 158), (52, 168), (22, 156))
  draw.line(..lthumb.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#cfcfcf"), stroke: stroke(paint: rgb("#555555"), thickness: 1.2pt))

  // ---------- 右手（对称） ----------
  let rh = ((1118, 118), (1056, 105), (1018, 112), (1012, 150), (1034, 196), (1088, 205), (1118, 190))
  draw.line(..rh.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b8b8b8"), stroke: stroke(paint: rgb("#444444"), thickness: 1.5pt))
  for i in range(0, 4) {
    let yy = 118 + i * 19
    let f = ((1052, yy), (1006, yy + 4), (1000, yy + 15), (1046, yy + 14))
    draw.line(..f.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#d6d6d6"), stroke: stroke(paint: rgb("#555555"), thickness: 1.2pt))
  }
  let rthumb = ((1090, 128), (1040, 136), (1032, 158), (1066, 168), (1096, 156))
  draw.line(..rthumb.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#cfcfcf"), stroke: stroke(paint: rgb("#555555"), thickness: 1.2pt))
})
