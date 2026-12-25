// ChIP-seq 实验流程示意图（7 步）。依据原图 708×862 重绘。
#set page(width: 10cm, height: 12.175cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 10.0 / 708
#let P(x, y) = (x * u, -y * u)

#let blue = rgb("#5b86e5")
#let red = rgb("#e53935")
#let dblack = rgb("#111111")

// 蓝色蛋白（圆角团块，近似原图不规则形状）
#let protein(cx, cy, s: 1, rot: 0.0) = {
  // 用椭圆叠加近似原图的不规则蛋白轮廓
  draw.circle(P(cx - 28 * s, cy - 6 * s), radius: 22 * s * u, fill: blue, stroke: 0.6pt + rgb("#2f4f9e"))
  draw.circle(P(cx + 4 * s, cy - 10 * s), radius: 24 * s * u, fill: blue, stroke: 0.6pt + rgb("#2f4f9e"))
  draw.circle(P(cx + 30 * s, cy + 2 * s), radius: 20 * s * u, fill: blue, stroke: 0.6pt + rgb("#2f4f9e"))
  draw.circle(P(cx - 8 * s, cy + 10 * s), radius: 20 * s * u, fill: blue, stroke: 0.6pt + rgb("#2f4f9e"))
}

// 小分子（红/黑圆点对）
#let mol(x, y, r: 5) = {
  draw.circle(P(x - r * 0.7, y), radius: r * 0.55 * u, fill: red)
  draw.circle(P(x + r * 0.7, y + r * 0.2), radius: r * 0.55 * u, fill: dblack)
}

// 抗体 Y 形
#let antibody(x, y, rot: 0.0) = {
  let ang = rot
  draw.line(P(x, y), P(x + 14 * calc.cos(ang), y - 14 * calc.sin(ang)), stroke: 1.4pt + red)
  draw.line(P(x, y), P(x + 20 * calc.cos(ang + 0.6), y - 20 * calc.sin(ang + 0.6)), stroke: 1.4pt + red)
  draw.line(P(x, y), P(x + 20 * calc.cos(ang - 0.6), y - 20 * calc.sin(ang - 0.6)), stroke: 1.4pt + red)
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(708, 862), fill: white, stroke: none)

  // 标题
  draw.content(P(354, 48), text(size: 7.6pt)[ChIP-seq 协议], anchor: "center")
  draw.content(P(354, 96), text(size: 7.6pt)[实验步骤], anchor: "center")

  // 1. Crosslink
  draw.content(P(30, 140), text(size: 6.0pt)[1. 交联], anchor: "west")
  // DNA 横线
  draw.line(P(62, 232), P(285, 232), stroke: 3.2pt + dblack)
  protein(118, 178, s: 0.9)
  protein(230, 176, s: 0.9)
  // 交联小分子散布
  for (x, y) in ((110, 118), (160, 120), (212, 118), (258, 122), (132, 252), (182, 258), (236, 250), (126, 300), (176, 305), (232, 300), (282, 296)) {
    mol(x, y)
  }

  // 2. Shear DNA
  draw.content(P(355, 140), text(size: 6.0pt)[2. 打断 DNA], anchor: "west")
  // 断裂的 DNA 斜线片段
  let segs = (
    ((364, 245), (425, 178)), ((445, 170), (510, 240)),
    ((438, 160), (452, 195)), ((470, 205), (520, 190)),
    ((480, 160), (496, 205)),
  )
  for (a, b) in segs { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 3.2pt + dblack) }
  protein(408, 190, s: 0.72)
  protein(575, 175, s: 0.72)
  // 小分子
  for (x, y) in ((443, 155), (462, 140), (608, 150), (616, 205)) { mol(x, y, r: 4) }

  // 3. ChIP
  draw.content(P(22, 285), text(size: 6.0pt)[3. ChIP], anchor: "west")
  let dna3 = (((92, 368), (218, 325)), ((230, 325), (330, 360)))
  for (a, b) in dna3 { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 3.2pt + dblack) }
  protein(155, 330, s: 0.72)
  protein(285, 330, s: 0.72)
  // 抗体结合在蛋白上
  antibody(90, 300, rot: 0.6)
  antibody(135, 296, rot: 0.9)
  antibody(305, 290, rot: 0.4)
  antibody(320, 335, rot: -0.5)
  antibody(70, 352, rot: 1.2)

  // 4. Reversal
  draw.content(P(350, 285), text(size: 6.0pt)[4. 解交联], anchor: "west")
  draw.line(P(355, 405), P(490, 362), stroke: 3.2pt + dblack)
  draw.line(P(600, 350), P(692, 392), stroke: 3.2pt + dblack)
  protein(440, 375, s: 0.72)
  protein(570, 372, s: 0.72)
  antibody(452, 340, rot: 1.1)
  antibody(490, 325, rot: 1.0)
  antibody(560, 330, rot: 0.8)
  antibody(592, 345, rot: 0.7)
  for (x, y) in ((530, 418), (550, 430), (660, 322), (625, 448)) { mol(x, y, r: 4) }

  // 5. Selection
  draw.content(P(22, 470), text(size: 6.0pt)[5. 筛选], anchor: "west")
  for (i, w) in ((0, 80), (1, 130), (2, 160), (3, 190), (4, 200)) {
    let y = 510 + i * 17
    draw.line(P(128, y), P(128 + w, y), stroke: 3.0pt + dblack)
  }
  draw.rect(P(115, 500), P(285, 580), stroke: 1.6pt + red)

  // 6. Amplification
  draw.content(P(350, 470), text(size: 6.0pt)[6. 扩增], anchor: "west")
  // 左侧多条平行双链/条带
  for i in range(5) {
    draw.line(P(362, 498 + i * 12), P(462, 498 + i * 12), stroke: 2.6pt + dblack)
    draw.line(P(362, 560 + i * 12), P(492, 560 + i * 12), stroke: 2.6pt + dblack)
  }
  for i in range(5) {
    draw.line(P(518, 498 + i * 12), P(618, 498 + i * 12), stroke: 2.6pt + dblack)
    draw.line(P(518, 560 + i * 12), P(648, 560 + i * 12), stroke: 2.6pt + dblack)
  }

  // 7. Sequence
  draw.content(P(22, 660), text(size: 6.0pt)[7. 测序], anchor: "west")
  for (i, w) in ((0, 75), (1, 110), (2, 150), (3, 135), (4, 60)) {
    let y = 690 + i * 22
    draw.line(P(126, y), P(126 + w, y), stroke: 3.2pt + dblack)
    // 序列信号短条（橙色）
    draw.line(P(126 + 8, y - 3), P(126 + 30, y - 3), stroke: 2.0pt + rgb("#e07b39"))
  }
})
