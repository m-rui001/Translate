// =====================================================================
// 图 9.34 —— 印章与封泥印面摹本（a–f）
// 原图：figures/fig_9.34.jpg（1092×363）
// 上排：a 花纹方形印、b 十字形花瓣印、c 楔形文字长印、d 方形几何印；
// 下排：e 兽面圆印、f 人物/动物纹长印及其侧面。附比例短线。
// 本图为黑白线描，阴影/交错纹以排线示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1092
#let H = 363
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#c9c9c9")
#let thin = (paint: ink, thickness: 0.6pt)
#let lw = (paint: ink, thickness: 1.3pt)

// 六瓣花
#let flower(cx, cy, r) = {
  for i in range(6) {
    let a = i * 60deg
    let x = cx + r * 0.55 * calc.cos(a); let y = cy + r * 0.55 * calc.sin(a)
    draw.circle(P(x, y), radius: r * 0.34 * u, stroke: thin)
    draw.line(P(cx, cy), P(cx + r * calc.cos(a), cy + r * calc.sin(a)), stroke: thin)
  }
  draw.circle(P(cx, cy), radius: r * 0.35 * u, stroke: lw)
}
// 弯月/侧面
#let crescent(cx, cy, r) = {
  draw.line(P(cx - r, cy), P(cx - r * 0.4, cy - r * 0.7), P(cx + r * 0.2, cy - r * 0.8), P(cx + r * 0.8, cy - r * 0.4), stroke: lw)
  draw.line(P(cx - r, cy), P(cx - r * 0.4, cy + r * 0.7), P(cx + r * 0.2, cy + r * 0.8), P(cx + r * 0.8, cy + r * 0.4), stroke: lw)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a：方形花纹印 =================
  // 印面
  draw.rect(P(34, 16), P(124, 118), fill: rgb("#fafafa"), stroke: lw)
  flower(79, 66, 30)
  // 侧面（下方）
  draw.line(P(34, 300), P(56, 290), P(104, 290), P(124, 300), stroke: lw)
  draw.line(P(34, 300), P(36, 338), P(58, 330), P(60, 298), stroke: lw)
  draw.line(P(60, 298), P(104, 298), P(102, 330), P(56, 330), stroke: lw)
  draw.line(P(102, 330), P(124, 342), stroke: lw)
  draw.line(P(104, 290), P(122, 300), P(124, 342), P(102, 330), stroke: lw)
  draw.content(P(80, 352), text(size: 7.0pt)[a], anchor: "center")

  // ================= b：十字花瓣印 =================
  // 印面（大圆）
  draw.circle(P(396, 84), radius: 66 * u, fill: rgb("#fafafa"), stroke: lw)
  // 外围花瓣（8 个）
  for i in range(8) { let a = i * 45deg; draw.circle(P(396 + 54 * calc.cos(a), 84 + 54 * calc.sin(a)), radius: 16 * u, stroke: lw) }
  draw.circle(P(396, 84), radius: 40 * u, stroke: lw)
  // 内部十字/放射
  for i in range(8) { let a = (i * 45 + 22.5) * 1deg; draw.line(P(396 + 14 * calc.cos(a), 84 + 14 * calc.sin(a)), P(396 + 38 * calc.cos(a), 84 + 38 * calc.sin(a)), stroke: (paint: ink, thickness: 3pt)) }
  draw.circle(P(396, 84), radius: 14 * u, fill: ink, stroke: none)
  // 侧面
  draw.line(P(300, 300), P(490, 300), stroke: lw)
  draw.line(P(300, 300), P(304, 316), P(486, 316), P(490, 300), stroke: lw)
  draw.line(P(370, 300), P(380, 270), P(396, 260), P(412, 270), P(422, 300), stroke: lw)
  draw.content(P(396, 340), text(size: 7.0pt)[b], anchor: "center")

  // ================= c：楔形文字长印 =================
  draw.rect(P(530, 16), P(930, 92), fill: rgb("#fafafa"), stroke: lw)
  draw.rect(P(536, 22), P(924, 86), stroke: thin)
  // 楔形文字/符号条带（简化：三角、竖线、菱形）
  for i in range(14) {
    let x = 548 + i * 26
    if calc.rem(i, 3) == 0 { draw.line(P(x, 68), P(x + 8, 34), P(x + 16, 68), close: true, stroke: lw) }
    else if calc.rem(i, 3) == 1 { draw.line(P(x, 40), P(x, 70), stroke: (paint: ink, thickness: 3pt)); draw.line(P(x - 6, 44), P(x + 6, 38), stroke: lw) }
    else { draw.line(P(x, 46), P(x + 8, 54), P(x, 62), P(x - 8, 54), close: true, stroke: lw) }
  }
  // 侧面（右）
  draw.rect(P(960, 20), P(1016, 86), fill: rgb("#fafafa"), stroke: lw)
  draw.line(P(970, 36), P(1004, 36), stroke: thin); draw.line(P(970, 50), P(1004, 50), stroke: thin); draw.line(P(970, 64), P(1004, 64), stroke: thin)
  draw.line(P(980, 36), P(980, 64), stroke: thin)
  draw.content(P(700, 106), text(size: 7.0pt)[c], anchor: "center")

  // ================= d：方形几何印 =================
  draw.rect(P(960, 120), P(1040, 200), fill: rgb("#fafafa"), stroke: lw)
  draw.rect(P(966, 126), P(1034, 194), stroke: thin)
  draw.line(P(966, 150), P(1034, 150), stroke: thin); draw.line(P(966, 170), P(1034, 170), stroke: thin)
  draw.line(P(990, 126), P(990, 194), stroke: thin); draw.line(P(1010, 126), P(1010, 194), stroke: thin)
  draw.circle(P(1000, 160), radius: 12 * u, stroke: lw)
  draw.content(P(1000, 214), text(size: 7.0pt)[d], anchor: "center")

  // ================= e：兽面圆印 =================
  draw.line(P(40, 196), P(170, 190), P(240, 204), P(232, 250), P(160, 262), P(60, 256), P(36, 236), close: true, fill: rgb("#fafafa"), stroke: lw)
  // 怪兽/人物组合（简化）
  draw.circle(P(78, 224), radius: 12 * u, stroke: lw); draw.line(P(70, 220), P(76, 228), stroke: thin); draw.line(P(76, 220), P(70, 228), stroke: thin)
  draw.line(P(90, 226), P(130, 212), P(160, 222), P(190, 208), P(216, 220), stroke: lw)
  draw.line(P(130, 212), P(136, 240), stroke: lw); draw.line(P(160, 222), P(158, 246), stroke: lw)
  // 卷曲纹
  for i in range(4) { draw.line(P(96 + i * 26, 246), P(104 + i * 26, 232), P(112 + i * 26, 246), stroke: thin) }
  // 侧面（右）
  draw.rect(P(250, 200), P(286, 260), fill: rgb("#fafafa"), stroke: lw)
  for i in range(4) { draw.line(P(256, 210 + i * 10), P(280, 210 + i * 10), stroke: thin) }
  draw.content(P(140, 278), text(size: 7.0pt)[e], anchor: "center")

  // ================= f：人物/动物长印 =================
  draw.line(P(310, 200), P(890, 196), P(894, 320), P(500, 328), P(314, 322), close: true, fill: rgb("#fafafa"), stroke: lw)
  draw.line(P(320, 210), P(884, 206), stroke: thin); draw.line(P(320, 312), P(888, 310), stroke: thin)
  // 左侧花草/卷枝
  for i in range(4) { draw.line(P(350 + i * 22, 300), P(360 + i * 22, 250), P(350 + i * 22, 220), stroke: lw); draw.line(P(360 + i * 22, 250), P(372 + i * 22, 240), stroke: thin) }
  // 中央人物（坐/站，举手）
  draw.circle(P(450, 248), radius: 14 * u, stroke: lw)
  draw.line(P(450, 262), P(438, 300), P(470, 306), P(466, 264), stroke: lw)
  draw.line(P(442, 274), P(416, 250), stroke: lw); draw.line(P(462, 274), P(486, 248), stroke: lw)
  // 右侧第二位人物（蛇/角）
  draw.circle(P(560, 232), radius: 13 * u, stroke: lw)
  draw.line(P(550, 214), P(536, 196), P(556, 204), stroke: lw); draw.line(P(568, 214), P(582, 194), P(566, 204), stroke: lw)
  draw.line(P(560, 246), P(548, 300), P(580, 304), P(574, 246), stroke: lw)
  // 动物（羊/牛）
  draw.line(P(620, 276), P(650, 260), P(690, 262), P(712, 280), P(696, 296), P(656, 298), P(628, 292), close: true, stroke: lw)
  draw.line(P(650, 296), P(644, 320), stroke: lw); draw.line(P(684, 298), P(686, 320), stroke: lw)
  draw.line(P(710, 272), P(730, 246), stroke: lw); draw.line(P(730, 246), P(722, 236), stroke: thin)
  // 右侧树/花
  for i in range(3) { draw.line(P(760 + i * 26, 300), P(766 + i * 26, 230), stroke: lw); draw.circle(P(766 + i * 26, 222), radius: 8 * u, stroke: thin); draw.line(P(766 + i * 26, 260), P(748 + i * 26, 244), stroke: thin); draw.line(P(766 + i * 26, 270), P(784 + i * 26, 254), stroke: thin) }
  // 侧面（右）
  draw.rect(P(920, 190), P(980, 320), fill: rgb("#fafafa"), stroke: lw)
  draw.line(P(930, 220), P(970, 214), stroke: lw); draw.line(P(944, 214), P(936, 270), P(968, 274), P(966, 220), stroke: lw)
  draw.line(P(930, 300), P(970, 292), stroke: thin)
  draw.content(P(600, 342), text(size: 7.0pt)[f], anchor: "center")

  // 比例短线
  draw.line(P(180, 356), P(220, 356), stroke: lw)
  draw.line(P(180, 350), P(180, 362), stroke: thin); draw.line(P(220, 350), P(220, 362), stroke: thin)
})