// ============================================================
//  图：下行痛觉调制（FoN_OER_27-10_Descending-Pain-Modulation，1281x754）
//  脊髓背角切面：中脑导水管周围灰质（PAG）神经元经延髓 5-羟色胺/
//  去甲肾上腺素能神经元下行，激活脑啡肽中间神经元，抑制投射神经元；
//  C 纤维伤害性传入自左侧进入背角。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 754 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 星形细胞
#let star-cell(cx, cy, col, r: 26, dark: false) = {
  let pts = ()
  for i in range(12) {
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.5 }
    let a = i * 30deg - 90deg
    pts.push(P(cx + calc.cos(a) * rr, cy + calc.sin(a) * rr))
  }
  draw.line(..pts, close: true, fill: col, stroke: 1.4pt + black)
  draw.circle(P(cx, cy), radius: 0.05, fill: if dark { white } else { black }, stroke: none)
}
#let PAG = rgb("#9a7ac0")
#let SER = rgb("#f2a03a")
#let ENK = rgb("#5a9a9a")
#let PROJ = rgb("#4a8a5a")
#let NOC = rgb("#e05a2a")
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 754), fill: white, stroke: none)

  // ---------- 脊髓背角切面（左半） ----------
  // 楔形区域：顶弧 + 左右边界 + 底部
  draw.bezier(P(240, 470), P(300, 250), P(250, 380), P(270, 300), stroke: 2pt + black)
  draw.bezier(P(300, 250), P(600, 160), P(430, 190), P(520, 165), stroke: 2pt + black)
  draw.bezier(P(600, 160), P(860, 280), P(760, 190), P(830, 240), stroke: 2pt + black)
  draw.bezier(P(860, 280), P(880, 520), P(880, 380), P(884, 460), stroke: 2pt + black)
  draw.line(P(880, 520), P(240, 690), stroke: 2pt + black)
  draw.bezier(P(240, 690), P(200, 560), P(215, 620), P(205, 590), stroke: 2pt + black)
  draw.bezier(P(200, 560), P(240, 470), P(215, 510), P(225, 490), stroke: 2pt + black)
  // 内部灰质分区（浅灰）
  draw.bezier(P(430, 520), P(520, 300), P(450, 440), P(490, 350), stroke: 1.4pt + DGRAY)
  draw.bezier(P(520, 300), P(680, 280), P(590, 280), P(640, 275), stroke: 1.4pt + DGRAY)
  draw.bezier(P(680, 280), P(760, 420), P(730, 330), P(755, 385), stroke: 1.4pt + DGRAY)
  draw.bezier(P(760, 420), P(660, 530), P(720, 480), P(690, 515), stroke: 1.4pt + DGRAY)
  draw.bezier(P(660, 530), P(500, 520), P(580, 535), P(540, 530), stroke: 1.4pt + DGRAY)
  draw.bezier(P(500, 520), P(430, 520), P(465, 525), P(445, 520), stroke: 1.4pt + DGRAY)

  // ---------- 神经元 ----------
  // 顶部：PAG 神经元（紫）与 5-HT 神经元（橙），下行纤维虚线穿过背角
  star-cell(600, 70, PAG, r: 24)
  star-cell(600, 160, SER, r: 22)
  draw.line(P(600, 185), P(600, 300), stroke: (paint: black, thickness: 1.8pt, dash: (4pt, 3pt)))
  // 下行纤维终末
  draw.line(P(600, 300), P(640, 380), stroke: 1.8pt + SER)
  // 背角内：脑啡肽中间神经元（青绿）两个
  star-cell(510, 420, ENK, r: 22)
  star-cell(620, 460, ENK, r: 22)
  // 投射神经元（绿色）
  star-cell(560, 560, PROJ, r: 26)
  draw.line(P(560, 586), P(560, 640), stroke: 2.4pt + PROJ)
  // 突触连接（小箭头）
  ARR(P(630, 380), P(545, 430), stroke: 1.4pt + black, scale: 0.35)
  ARR(P(545, 470), P(620, 515), stroke: 1.4pt + black, scale: 0.35)
  ARR(P(600, 500), P(575, 540), stroke: 1.4pt + black, scale: 0.35)
  // 抑制性突触（黑色小方块 + “-”）
  T(P(660, 420), [-], size: 10pt)
  // C 纤维伤害性感受器（橙色星形）进入左侧
  star-cell(310, 380, NOC, r: 22)
  draw.bezier(P(310, 395), P(380, 470), P(340, 430), P(365, 455), stroke: 2pt + NOC)
  // 伤害性传入小箭头
  ARR(P(240, 395), P(280, 395), stroke: 1.4pt + black, scale: 0.4)

  // ---------- 箭头与文字 ----------
  T(P(680, 130), [来自], size: 11pt)
  T(P(680, 160), [延髓], size: 11pt)
  ARR(P(670, 160), P(610, 165), stroke: 1.4pt + black, scale: 0.4)
  T(P(60, 430), [C 纤维], size: 11pt)
  T(P(60, 462), [伤害感受器], size: 11pt)
  T(P(600, 690), [至脊髓丘脑], size: 11pt)
  T(P(600, 722), [束], size: 11pt)

  // ---------- 右侧图例 ----------
  star-cell(830, 180, NOC, r: 20)
  T(P(870, 170), [伤害感受器（痛觉）], size: 11pt, anchor: "start")
  star-cell(830, 255, SER, r: 20)
  T(P(870, 235), [5-羟色胺- 或去甲肾上腺素-], size: 11pt, anchor: "start")
  T(P(870, 265), [释放延髓神经元], size: 11pt, anchor: "start")
  star-cell(830, 340, ENK, r: 20)
  T(P(870, 340), [脑啡肽神经元], size: 11pt, anchor: "start")
  star-cell(830, 420, PAG, r: 20)
  T(P(870, 420), [导水管周围灰神经元], size: 11pt, anchor: "start")
  star-cell(830, 500, PROJ, r: 20)
  T(P(870, 500), [投射神经元], size: 11pt, anchor: "start")
})
