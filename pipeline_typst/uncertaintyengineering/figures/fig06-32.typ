// =====================================================================
// 图 6.32 —— 试验台照片：车身/上限结构、FDVA、车轮/下结构、影响板与 150 mm 比例尺
// 原图：figures/fig06-32.png（657×706）
// 说明：照片以灰度色块/线框示意近似；左侧花括号、引线文字与比例尺保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 657
#let H = 706
#let wcm = 12.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
// 花括号（竖直，开口向右）
#let brace(x, y0, y1, w: 18) = {
  let ym = (y0 + y1) / 2
  draw.line(
    P(x + w, y0), P(x + w * 0.4, y0 + 6), P(x, y0 + 18), P(x, ym - 12),
    P(x - 6, ym), P(x, ym + 12), P(x, y1 - 18), P(x + w * 0.4, y1 - 6), P(x + w, y1),
    stroke: st(1.2pt, black),
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 照片区域（x 220..650，y 8..648）============
  draw.rect(P(220, 8), P(650, 648), fill: rgb("#e4e4e4"), stroke: none)
  // 顶部横梁/车身结构（浅灰带）
  draw.rect(P(220, 8), P(650, 100), fill: rgb("#bcbcbc"), stroke: none)
  for k in range(9) {
    draw.line(P(220, 22 + k * 9), P(650, 22 + k * 9), stroke: st(0.6pt, rgb("#9a9a9a")))
  }
  draw.rect(P(368, 8), P(520, 34), fill: rgb("#a8a8a8"), stroke: none)
  draw.rect(P(300, 58), P(590, 76), fill: rgb("#c8c8c8"), stroke: none)
  // 上部斜撑（细灰杆，交叉）
  let strut(a, b, w: 4) = {
    ln(a, b, t: w, paint: rgb("#8f8f8f"))
    ln(a, b, t: w * 0.4, paint: rgb("#c8c8c8"))
  }
  strut((280, 76), (420, 250))
  strut((560, 76), (420, 250))
  strut((330, 76), (470, 250))
  strut((510, 76), (370, 250))
  strut((270, 76), (340, 290))
  strut((570, 76), (500, 290))
  // 右侧竖直立柱（深灰）
  draw.rect(P(596, 76), P(650, 648), fill: rgb("#8a8a8a"), stroke: none)
  draw.rect(P(604, 86), P(640, 470), fill: rgb("#a0a0a0"), stroke: none)
  for k in range(14) {
    draw.circle(P(622, 110 + k * 24), radius: 3 * u, fill: rgb("#666666"), stroke: none)
  }
  // 顶部中央菱形连接件
  draw.line(P(420, 36), P(432, 74), P(420, 112), P(408, 74), close: true, fill: rgb("#9a9a9a"), stroke: st(0.5pt, rgb("#666666")))
  // 中部 FDVA（环形凸轮 + 中央深色作动器）
  draw.circle(P(420, 232), radius: (78 * u, 58 * u), fill: rgb("#c4c4c4"), stroke: st(1pt, rgb("#777777")))
  draw.circle(P(420, 232), radius: (56 * u, 40 * u), fill: rgb("#d8d8d8"), stroke: st(0.8pt, rgb("#888888")))
  draw.rect(P(388, 208), P(452, 372), fill: rgb("#6e6e6e"), stroke: st(0.8pt, rgb("#444444")))
  draw.rect(P(398, 236), P(442, 300), fill: rgb("#cfcfcf"), stroke: none)
  draw.rect(P(404, 304), P(436, 360), fill: rgb("#3f3f3f"), stroke: none)
  // 两侧摆臂（浅灰 V 形）
  for sgn in (-1, 1) {
    let x0 = 420 + sgn * 66
    draw.line(P(x0, 208), P(x0 + sgn * 26, 260), P(x0 + sgn * 8, 350), P(x0 + sgn * 24, 388),
      stroke: st(8pt, rgb("#b0b0b0")))
    draw.line(P(x0, 208), P(x0 + sgn * 26, 260), P(x0 + sgn * 8, 350), P(x0 + sgn * 24, 388),
      stroke: st(4pt, rgb("#d4d4d4")))
    draw.circle(P(x0, 208), radius: 9 * u, fill: rgb("#777777"), stroke: none)
  }
  // 下部结构：竖杆、万向节、车轮
  draw.rect(P(410, 372), P(430, 470), fill: rgb("#b8b8b8"), stroke: none)
  draw.circle(P(420, 400), radius: 14 * u, fill: rgb("#8a8a8a"), stroke: st(0.8pt, rgb("#555555")))
  // 斜撑到下方
  strut((392, 384), (350, 520))
  strut((448, 384), (490, 520))
  strut((380, 420), (460, 520))
  strut((460, 420), (380, 520))
  // 底座框架
  draw.rect(P(220, 520), P(650, 560), fill: rgb("#9a9a9a"), stroke: none)
  draw.rect(P(240, 528), P(620, 552), fill: rgb("#c0c0c0"), stroke: none)
  // 车轮/下结构（环形支座）
  draw.circle(P(420, 552), radius: (44 * u, 22 * u), fill: rgb("#bdbdbd"), stroke: st(0.8pt, rgb("#666666")))
  draw.circle(P(420, 552), radius: (26 * u, 12 * u), fill: rgb("#8a8a8a"), stroke: none)
  // 影响板（底部水平深色板）
  draw.rect(P(280, 596), P(620, 632), fill: rgb("#6e6e6e"), stroke: none)
  draw.rect(P(300, 588), P(600, 602), fill: rgb("#9a9a9a"), stroke: none)
  // 地面/台面（深灰）
  draw.rect(P(220, 632), P(650, 648), fill: rgb("#7a7a7a"), stroke: none)

  // ============ 左侧标注 ============
  // 车身/上限结构
  brace(148, 36, 256)
  txt(94, 96, [车身/], size: 15pt)
  txt(94, 138, [上限], size: 15pt)
  txt(94, 180, [结构], size: 15pt)
  // FDVA 引线
  txt(72, 288, [FDVA], size: 15pt)
  draw.line(P(132, 290), P(386, 290), stroke: st(1pt, black))
  draw.circle(P(386, 290), radius: 3.5 * u, fill: black, stroke: none)
  // 车轮/下结构
  brace(148, 300, 560)
  txt(94, 364, [车轮/], size: 15pt)
  txt(94, 406, [下], size: 15pt)
  txt(94, 448, [结构], size: 15pt)
  // 影响板 引线
  txt(60, 600, [影响], size: 15pt)
  txt(60, 644, [板], size: 15pt)
  draw.line(P(132, 622), P(330, 622), stroke: st(1pt, black))
  draw.circle(P(330, 622), radius: 3.5 * u, fill: black, stroke: none)

  // ============ 比例尺 150 mm ============
  draw.line(P(520, 556), P(572, 556), stroke: st(1.2pt, black))
  draw.line(P(520, 550), P(520, 562), stroke: st(1.2pt, black))
  draw.line(P(572, 550), P(572, 562), stroke: st(1.2pt, black))
  txt(546, 578, [150 mm], size: 13pt)
})
