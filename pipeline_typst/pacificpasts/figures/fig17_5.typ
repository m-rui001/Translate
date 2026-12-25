// 图 17.5　卡莫希奥遗址出土的雕刻棘皮动物棘刺（原图 948×679 px）
// 语义：三件雕刻海胆棘刺的考古墨线图：左件顶端雕有人头（长 0.8 英寸），
// 中、右两件仅上部有刻槽；下方为英寸比例尺，底部保留原书英文图注。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9.48cm, height: 6.79cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let W = 948
#let H = 679
#let u = 0.01cm
#let P(x, y) = (x * u, -y * u)

#let ink = rgb(25, 25, 25)
#let bg = rgb(246, 246, 244)

// 点描阴影：在指定条带内按抖动点阵铺点
#let stipple(x0, y0, x1, y1, step: 5.0, r: 0.42, prob: 0.55) = {
  let nx = int((x1 - x0) / step) + 1
  let ny = int((y1 - y0) / step) + 1
  for i in range(nx) {
    for j in range(ny) {
      let h = calc.sin(i * 12.9898 + j * 78.233) * 43758.5453
      let f = h - calc.floor(h)
      if f < prob {
        let px = x0 + i * step + (calc.sin(i * 2.1 + j * 3.3) * 0.5 + 0.5) * 2.4
        let py = y0 + j * step + (calc.sin(i * 1.7 + j * 5.1) * 0.5 + 0.5) * 2.4
        if px < x1 and py < y1 {
          draw.circle(P(px, py), radius: r * u, fill: ink, stroke: none)
        }
      }
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // ---------------- 左件：顶部雕人头 ----------------
  // 头部外轮廓（侧脸朝左）
  draw.line(
    P(76, 14), P(88, 14), P(96, 22), P(98, 38), P(106, 50), P(108, 66),
    P(106, 88), P(112, 102), P(110, 118), P(104, 130), P(98, 140),
    P(74, 144), P(62, 134), P(56, 122), P(46, 116), P(42, 108),
    P(50, 102), P(46, 94), P(54, 86), P(48, 78), P(50, 66),
    P(44, 60), P(46, 48), P(54, 40), P(58, 26), P(66, 18), close: true,
    stroke: (paint: ink, thickness: 1.2pt),
  )
  // 五官与头饰刻线
  draw.line(P(58, 56), P(72, 52), P(84, 56), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(62, 64), P(68, 70), P(76, 68), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(54, 92), P(68, 96), P(78, 92), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(56, 104), P(68, 108), P(76, 104), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(70, 46), P(80, 52), P(88, 50), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(78, 80), P(86, 90), P(90, 108), stroke: (paint: ink, thickness: 0.8pt))
  for k in range(7) {
    draw.line(P(86 + k * 2, 22 + k * 3), P(96 + k * 1.2, 30 + k * 3), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 头部点描
  stipple(72, 20, 104, 136, step: 4.2, r: 0.38, prob: 0.42)

  // 长柄（上宽下尖）
  draw.line(
    P(58, 148), P(108, 148), P(110, 190), P(112, 280), P(112, 370),
    P(108, 450), P(100, 510), P(90, 548), P(82, 558), P(74, 546),
    P(66, 508), P(62, 450), P(60, 370), P(58, 280), P(56, 200), close: true,
    fill: bg, stroke: (paint: ink, thickness: 1.2pt),
  )
  // 长柄右侧点描与纵向刻线
  stipple(92, 152, 110, 500, step: 4.6, r: 0.36, prob: 0.38)
  draw.line(P(88, 152), P(94, 260), P(98, 400), P(96, 500), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(74, 150), P(78, 300), P(80, 460), P(82, 548), stroke: (paint: ink, thickness: 0.45pt))

  // ---------------- 中件：上部刻槽 ----------------
  draw.line(
    P(455, 128), P(472, 122), P(488, 130), P(490, 160), P(486, 195),
    P(492, 240), P(494, 300), P(492, 360), P(490, 420), P(486, 470),
    P(478, 512), P(470, 532), P(456, 538), P(444, 530), P(438, 508),
    P(436, 470), P(436, 410), P(434, 350), P(432, 290), P(430, 240),
    P(432, 200), P(438, 170), P(446, 145), close: true,
    fill: bg, stroke: (paint: ink, thickness: 1.1pt),
  )
  // 左侧刻槽
  for (a, b, c, d) in (
    (452, 150, 486, 160), (438, 178, 480, 190), (438, 222, 478, 214),
    (432, 245, 472, 232), (446, 272, 478, 260), (440, 288, 470, 276),
  ) {
    draw.line(P(a, b), P(c, d), stroke: (paint: ink, thickness: 0.9pt))
  }
  stipple(450, 132, 486, 320, step: 4.6, r: 0.36, prob: 0.42)
  stipple(462, 330, 486, 500, step: 5.0, r: 0.34, prob: 0.35)

  // ---------------- 右件：上部刻槽 ----------------
  draw.line(
    P(818, 128), P(834, 122), P(850, 128), P(860, 160), P(862, 220),
    P(860, 290), P(858, 360), P(856, 420), P(852, 470), P(844, 502),
    P(832, 518), P(818, 516), P(806, 500), P(798, 470), P(795, 420),
    P(792, 360), P(790, 290), P(790, 230), P(794, 180), P(804, 148), close: true,
    fill: bg, stroke: (paint: ink, thickness: 1.1pt),
  )
  for (a, b, c, d) in (
    (806, 158, 846, 150), (812, 190, 846, 196), (794, 248, 834, 240),
    (796, 282, 838, 274),
  ) {
    draw.line(P(a, b), P(c, d), stroke: (paint: ink, thickness: 0.9pt))
  }
  stipple(806, 132, 850, 300, step: 4.6, r: 0.36, prob: 0.42)
  stipple(814, 310, 848, 480, step: 5.0, r: 0.34, prob: 0.35)

  // ---------------- 比例尺 ----------------
  draw.line(P(268, 572), P(570, 572), stroke: (paint: ink, thickness: 2.0pt))
  for x in (268, 418, 568) {
    draw.line(P(x, 558), P(x, 586), stroke: (paint: ink, thickness: 1.4pt))
  }
  draw.content(P(266, 542), text(size: 6.4pt, fill: ink)[0], anchor: "center")
  draw.content(P(420, 542), text(size: 6.4pt, fill: ink)[1], anchor: "center")
  draw.content(P(568, 542), text(size: 6.4pt, fill: ink)[2], anchor: "center")
  draw.content(P(590, 556), text(size: 6.4pt, fill: ink)[英寸], anchor: "west")

  // ---------------- 原书英文图注 ----------------
  draw.content(P(40, 620), text(size: 5.8pt, fill: ink)[图 15　雕刻海胆棘。精雕的头部约 0.8 英寸长。], anchor: "west")
})
