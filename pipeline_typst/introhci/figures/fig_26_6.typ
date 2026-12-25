// ============================================================
// 图 26.6 —— 智能手机上大拇指输入与自动补全/候选条的三步照片（矢量示意）：
//   (a) 竖起拇指遮住文本、出现候选“cool”；
//   (b) 回车/候选“Cook”键与补全词“cool”；
//   (c) 键盘上方补全词与手指位置
// 原图：figures/fig_26_6.png（1518×642 px）；坐标系沿用原图像素（y 向下）
// 手机与手指为简化矢量插画，保留界面文字与高亮
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1518
#let H = 642
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let skin = rgb("#d9a273")
#let skin2 = rgb("#c98f60")
#let cool = rgb("#2f9e8f")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 8.2pt)

// 手机外框 + 屏幕
#let phone(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 34 * u, fill: rgb("#e9e9e9"),
    stroke: (paint: rgb("#8a8a8a"), thickness: 3pt))
  draw.rect(P(x0 + 8, y0 + 8), P(x1 - 8, y1 - 8), radius: 28 * u, fill: white,
    stroke: (paint: rgb("#c8c8c8"), thickness: 1pt))
}
// 子图编号圆标
#let badge(cx, cy, s) = {
  draw.circle(P(cx, cy), radius: 27 * u, fill: white, stroke: (paint: rgb("#7a9ac8"), thickness: 2pt))
  draw.content(P(cx, cy), anchor: "center", text(size: 18pt)[#s])
}
// 手指：多边形 + 指甲
#let finger(pts, nailx, naily, nrx, nry, ang: 0deg) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: skin,
    stroke: (paint: skin2, thickness: 1.5pt), close: true)
  let np = ()
  for i in range(17) {
    let a = i / 16 * 360deg
    let dx = nrx * calc.cos(a)
    let dy = nry * calc.sin(a)
    let ca = calc.cos(ang)
    let sa = calc.sin(ang)
    np.push(P(nailx + dx * ca - dy * sa, naily + dx * sa + dy * ca))
  }
  draw.line(..np, fill: rgb("#f2c9a8"), stroke: (paint: rgb("#bb8a60"), thickness: 1.2pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== (a) ====================
  phone(44, 42, 544, 600)
  // 候选词“cool”
  draw.rect(P(210, 58), P(306, 100), fill: rgb("#e8e8e8"), stroke: none)
  draw.content(P(258, 80), anchor: "center", text(size: 6.8pt, fill: cool)[cool])
  // 第一行文本：s [novel] in
  draw.content(P(215, 116), anchor: "west", text(size: 10.5pt)[s])
  draw.rect(P(238, 92), P(336, 126), fill: rgb("#ffe86a"), stroke: none)
  draw.content(P(242, 112), anchor: "west", text(size: 10.5pt)[novel])
  draw.content(P(344, 112), anchor: "west", text(size: 10.5pt)[in])
  // 第二行被手指遮住一部分
  draw.content(P(82, 162), anchor: "west", text(size: 8.2pt)[Everybody li])
  draw.content(P(400, 162), anchor: "west", text(size: 8.2pt)[ctions. cool |])
  // 大拇指（从右下斜指向左上）
  finger(
    ((530, 600), (470, 420), (400, 255), (300, 135), (250, 112), (212, 140),
     (226, 190), (290, 250), (350, 380), (382, 600)),
    255, 150, 24, 34, ang: -32deg,
  )
  badge(92, 558, [a])

  // ==================== (b) ====================
  phone(560, 40, 1028, 600)
  draw.content(P(570, 92), anchor: "west", text(size: 6.8pt)[Everybody likes novel interactions. cool|])
  // 补全浮窗“cool”
  draw.rect(P(768, 258), P(832, 294), fill: rgb("#dcdcdc"), stroke: none)
  draw.content(P(800, 276), anchor: "center", text(size: 6.8pt, fill: cool)[cool])
  // 键盘区背景
  draw.rect(P(563, 330), P(1022, 598), fill: rgb("#e8edf2"), stroke: none)
  // 候选条
  draw.rect(P(563, 330), P(1022, 356), fill: rgb("#c8c8c8"), stroke: none)
  draw.content(P(640, 342), anchor: "center", text(size: 6.8pt)[Cook])
  // 撤销图标
  draw.line(P(990, 340), P(978, 340), stroke: (paint: rgb("#555555"), thickness: 1.8pt))
  draw.line(P(978, 340), P(982, 335), stroke: (paint: rgb("#555555"), thickness: 1.8pt))
  // 键盘行
  let row1 = ("q", "w", "e", "r", "t", "y", "u", "i", "o", "p")
  for (i, ch) in row1.enumerate() {
    let xx = 572 + i * 44
    draw.content(P(xx, 370), anchor: "center", text(size: 7.6pt)[#ch])
    draw.content(P(xx + 12, 354), anchor: "center", text(size: 5.4pt)[#(if i == 9 { "0" } else { str(i + 1) })])
  }
  for (i, ch) in ("a", "s", "d", "f", "g", "h", "j", "k", "l").enumerate() {
    draw.content(P(590 + i * 45, 426), anchor: "center", text(size: 7.6pt)[#ch])
  }
  for (i, ch) in ("z", "x", "c", "v", "b", "n", "m").enumerate() {
    draw.content(P(618 + i * 45, 482), anchor: "center", text(size: 7.6pt)[#ch])
  }
  draw.content(P(585, 530), anchor: "west", text(size: 7.6pt)[123])
  draw.circle(P(710, 530), radius: 12 * u, stroke: (paint: rgb("#666666"), thickness: 1.2pt))
  draw.rect(P(740, 520), P(900, 540), radius: 6 * u, fill: rgb("#f6f6f6"), stroke: none)
  // 大拇指（从右下指向补全词下方）
  finger(
    ((940, 600), (930, 470), (890, 370), (840, 330), (805, 322), (785, 350),
     (800, 392), (835, 430), (850, 530), (856, 600)),
    838, 350, 18, 26, ang: -35deg,
  )
  badge(602, 562, [b])

  // ==================== (c) ====================
  phone(1030, 42, 1476, 600)
  draw.content(P(1038, 88), anchor: "west", text(size: 6.6pt)[Everybody likes])
  draw.rect(P(1180, 76), P(1234, 100), fill: rgb("#ffe86a"), stroke: none)
  draw.content(P(1184, 88), anchor: "west", text(size: 6.6pt)[novel])
  draw.content(P(1240, 88), anchor: "west", text(size: 6.6pt)[interactions. cool])
  // 键盘背景
  draw.rect(P(1034, 240), P(1472, 598), fill: rgb("#e8edf2"), stroke: none)
  // 符号条
  for (i, ch) in ("!", "?", ".", ":", ";").enumerate() {
    draw.content(P(1108 + i * 68, 256), anchor: "center", text(size: 8.2pt)[#ch])
  }
  // 撤销图标
  draw.line(P(1446, 262), P(1432, 262), stroke: (paint: rgb("#555555"), thickness: 1.8pt))
  draw.line(P(1432, 262), P(1437, 256), stroke: (paint: rgb("#555555"), thickness: 1.8pt))
  draw.line(P(1446, 262), P(1470, 262), stroke: (paint: rgb("#dcdcdc"), thickness: 0.8pt))
  // qwerty 行
  for (i, ch) in ("q", "w", "e", "r", "t", "y", "u", "i", "o", "p").enumerate() {
    let xx = 1044 + i * 46
    draw.content(P(xx, 290), anchor: "center", text(size: 7.6pt)[#ch])
    draw.content(P(xx + 10, 272), anchor: "center", text(size: 5.4pt)[#(if i == 9 { "0" } else { str(i + 1) })])
  }
  for (i, ch) in ("a", "s", "d", "f", "g", "h", "j", "k", "l").enumerate() {
    draw.content(P(1064 + i * 46, 344), anchor: "center", text(size: 7.6pt)[#ch])
  }
  // shift、z 行、退格
  draw.line(P(1050, 400), P(1050, 386), P(1062, 386), P(1062, 400),
    fill: rgb("#555555"), stroke: none, close: true)
  for (i, ch) in ("z", "x", "c", "v", "b", "n", "m").enumerate() {
    draw.content(P(1100 + i * 46, 396), anchor: "center", text(size: 7.6pt)[#ch])
  }
  draw.rect(P(1432, 382), P(1468, 410), radius: 4 * u, fill: rgb("#5a5a5a"), stroke: none)
  draw.line(P(1442, 390), P(1458, 402), stroke: (paint: white, thickness: 1.6pt))
  draw.line(P(1458, 390), P(1442, 402), stroke: (paint: white, thickness: 1.6pt))
  // 底行
  draw.content(P(1052, 456), anchor: "west", text(size: 7.6pt)[123])
  draw.circle(P(1124, 452), radius: 13 * u, fill: rgb("#dcdcdc"), stroke: none)
  draw.content(P(1124, 452), anchor: "center", text(size: 6.8pt)[☺])
  draw.rect(P(1156, 444), P(1370, 464), radius: 5 * u, fill: rgb("#f7f7f7"), stroke: none)
  draw.circle(P(1420, 452), radius: 18 * u, fill: rgb("#37b6a6"), stroke: none)
  draw.line(P(1410, 452), P(1428, 452), stroke: (paint: white, thickness: 2pt))
  draw.line(P(1428, 452), P(1421, 446), stroke: (paint: white, thickness: 2pt))
  draw.line(P(1428, 452), P(1421, 458), stroke: (paint: white, thickness: 2pt))
  // 手指（从底部伸入键盘下方）
  finger(
    ((1150, 600), (1142, 550), (1156, 522), (1188, 510), (1218, 520), (1240, 555), (1256, 600)),
    1182, 532, 22, 16, ang: -8deg,
  )
  badge(1052, 562, [c])
}, length: 1cm)
