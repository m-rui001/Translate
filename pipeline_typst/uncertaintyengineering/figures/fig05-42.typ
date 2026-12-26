// =====================================================================
// 图 5.42 —— 带涡流传感器的轴承座剖切实物照片（灰度矢量示意近似）
// 原图：figures/fig05-42.png（658×424）
// 说明：机壳/轴承盖/轴/法兰用灰阶块面与椭圆近似；左侧标注与右侧/底部尺寸原样保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 658
#let H = 424
#let wcm = 13.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.87 * 1cm + 0.47 * 1cm, height: H * u * 1cm + 0.87 * 1cm + 0.47 * 1cm, margin: 0.67cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
// 标注：文字在左侧，引线末端为白点
#let label(x, y, s, pt) = {
  txt(x, y, s, size: 11pt, anchor: "west", style: "italic")
  draw.line(P(x + 96, y), P(..pt), stroke: st(0.8pt, black))
  draw.circle(P(..pt), radius: 3.6 * u, fill: rgb("#3a3a3a"), stroke: st(1.2pt, white))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 机壳（三维块体）----------
  // 顶面
  draw.line(P(196, 74), P(270, 22), P(492, 22), P(420, 74), close: true, fill: rgb("#dedede"), stroke: none)
  // 前面（浅灰，带渐变条）
  for k in range(12) {
    let t = k / 11
    let x0 = 196 + t * 224
    let g = int(196 + 34 * calc.sin(t * 180deg))
    draw.rect(P(x0, 74), P(x0 + 20, 398), fill: rgb(g, g, g), stroke: none)
  }
  // 右侧面（较深）
  draw.line(P(420, 74), P(492, 22), P(492, 340), P(420, 398), close: true, fill: rgb("#a8a8a8"), stroke: none)
  for k in range(6) {
    let t = k / 5
    let g = int(190 - t * 40)
    draw.line(P(420 + t * 72, 74 - t * 52), P(420 + t * 72, 398 - t * 58), stroke: st(11pt, rgb(g, g, g)))
  }
  // 前面上沿与下沿倒角
  draw.line(P(196, 74), P(420, 74), stroke: st(1pt, rgb("#bdbdbd")))
  draw.line(P(196, 74), P(196, 398), stroke: st(1pt, rgb("#c4c4c4")))

  // ---------- 轴承盖（深色圆盘，装在右侧面）----------
  draw.circle(P(470, 190), radius: (62 * u, 88 * u), fill: rgb("#5a5a5a"), stroke: none)
  draw.circle(P(466, 190), radius: (54 * u, 78 * u), fill: rgb("#444444"), stroke: none)
  for a in range(0, 360, step: 60) {
    draw.circle(P(470 + 50 * calc.cos(a * 1deg), 190 + 74 * calc.sin(a * 1deg)), radius: 5 * u, fill: rgb("#8a8a8a"), stroke: none)
  }
  // 法兰/轴承壳（亮银环）
  draw.circle(P(430, 214), radius: (42 * u, 58 * u), fill: rgb("#c8c8c8"), stroke: st(1pt, rgb("#888888")))
  draw.circle(P(428, 214), radius: (33 * u, 46 * u), fill: rgb("#e6e6e6"), stroke: st(0.8pt, rgb("#999999")))
  // 滚动轴承（深色环）
  draw.circle(P(418, 214), radius: (28 * u, 40 * u), fill: rgb("#3f3f3f"), stroke: none)
  draw.circle(P(414, 216), radius: (18 * u, 27 * u), fill: rgb("#8a8a8a"), stroke: none)

  // ---------- 轴（伸出的圆柱）----------
  // 轴体（水平略向下）用分段灰色矩形模拟圆柱
  let n = 14
  for k in range(n) {
    let t = k / (n - 1)
    let yy = 176 + t * 78
    let g = int(175 + 65 * calc.sin(t * 180deg))
    draw.rect(P(430, yy), P(590 + (1 - t) * 12, yy + 7.5), fill: rgb(g, g, g), stroke: none)
  }
  // 轴端椭圆（白色高光）
  draw.circle(P(596, 226), radius: (15 * u, 42 * u), fill: rgb("#e8e8e8"), stroke: st(0.8pt, rgb("#b0b0b0")))
  draw.circle(P(592, 226), radius: (9 * u, 30 * u), fill: rgb("#f6f6f6"), stroke: none)
  // 轴与轴承配合处阴影
  draw.line(P(430, 178), P(444, 180), P(444, 254), P(430, 256), close: true, fill: rgb("#9a9a9a"), stroke: none)
  draw.circle(P(390, 214), radius: (20 * u, 30 * u), fill: rgb("#7a7a7a"), stroke: none)

  // ---------- 顶部涡流传感器（圆柱探头 + 电缆）----------
  draw.rect(P(288, 42), P(322, 76), fill: rgb("#4a4a4a"), stroke: none, radius: 3pt)
  draw.circle(P(305, 40), radius: (17 * u, 6 * u), fill: rgb("#3a3a3a"), stroke: none)
  draw.line(P(302, 76), P(298, 150), stroke: st(4pt, rgb("#3f3f3f")))
  draw.circle(P(296, 152), radius: 6 * u, fill: rgb("#333333"), stroke: none)
  // 顶部安装座（法兰）
  draw.line(P(268, 82), P(332, 82), P(344, 96), P(258, 96), close: true, fill: rgb("#b0b0b0"), stroke: none)

  // 润滑入口接头（左上斜的油嘴）
  draw.line(P(286, 96), P(278, 132), stroke: st(15pt, rgb("#c4c4c4")))
  draw.line(P(286, 100), P(280, 128), stroke: st(9pt, rgb("#e2e2e2")))
  draw.rect(P(266, 128), P(294, 144), fill: rgb("#8a8a8a"), stroke: none, radius: 2pt)

  // 前面下部涡流传感器接口（黑色小方块 + 电缆）
  draw.rect(P(250, 278), P(282, 312), fill: rgb("#2f2f2f"), stroke: none)
  draw.line(P(266, 312), P(266, 356), stroke: st(5pt, rgb("#333333")))
  draw.line(P(266, 356), P(276, 380), stroke: st(5pt, rgb("#333333")))
  // 侧面小传感器（轴下方）
  draw.line(P(452, 338), P(490, 338), stroke: st(9pt, rgb("#555555")))
  draw.rect(P(452, 330), P(472, 348), fill: rgb("#444444"), stroke: none)

  // ---------- 左侧文字标注与引线 ----------
  label(10, 34, [电涡流传感器], (305, 36))
  label(10, 70, [轴承端盖], (350, 76))
  label(10, 108, [润滑油入口], (286, 118))
  label(10, 150, [滚动轴承], (448, 162))
  label(10, 190, [轴承轴瓦], (420, 206))
  label(10, 226, [轴], (446, 244))
  label(10, 266, [电涡流传感器], (265, 296))
  label(10, 356, [壳体], (250, 362))

  // ---------- 尺寸标注 ----------
  // 右侧竖直 140 mm
  draw.line(P(612, 66), P(612, 340), stroke: st(0.8pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45))
  draw.line(P(600, 66), P(612, 66), stroke: st(0.6pt, black))
  draw.line(P(600, 340), P(612, 340), stroke: st(0.6pt, black))
  // 原图为水平文字，位于尺寸线左侧
  txt(602, 84, [140 mm], size: 11.5pt, anchor: "east")
  // 底部 100 mm（沿左前缘）
  draw.line(P(210, 404), P(360, 438), stroke: st(0.8pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45))
  draw.line(P(202, 396), P(210, 404), stroke: st(0.6pt, black))
  draw.line(P(352, 430), P(360, 438), stroke: st(0.6pt, black))
  draw.content(P(296, 441), text(size: 11.5pt, rotate(-12deg, reflow: true)[100 mm]), anchor: "center", padding: 0pt)
  // 底部 120 mm（沿右前缘向右上）
  draw.line(P(430, 408), P(572, 340), stroke: st(0.8pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45))
  draw.line(P(422, 404), P(430, 408), stroke: st(0.6pt, black))
  draw.line(P(564, 336), P(572, 340), stroke: st(0.6pt, black))
  draw.content(P(510, 390), text(size: 11.5pt, rotate(-26deg, reflow: true)[120 mm]), anchor: "center", padding: 0pt)
})
