// =====================================================================
// 图 9.11 —— 滚印印痕：山峦、跃起人物与野山羊/公羊群
// 原图：figures/fig_9.11.jpg（908×585）
// 上方为多层同心山丘与流星/弯月，右上有双手高举的跃起人物
// （穿豹纹短裙）与八角星、月牙；下方左侧两只大角野山羊相对，
// 右侧一只野山羊，中间跪姿小兽；山间有树木。本图为线描摹本。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 908
#let H = 585
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#d0d0d0")
#let thin = (paint: ink, thickness: 0.7pt)
#let lw = (paint: ink, thickness: 1.3pt)

// 同心山丘（层层拱线）
#let mountain(cx, base, w, h, layers: 6) = {
  for k in range(layers) {
    let hh = h * (1 - k * 0.13)
    let ww = w * (1 - k * 0.11)
    let pts = ()
    let n = 9
    for i in range(n + 1) {
      let t = i / n
      let xx = cx - ww / 2 + ww * t
      let yy = base - hh * calc.sin(t * 180deg) * (0.75 + 0.25 * calc.sin(t * 540deg))
      pts.push((xx, yy))
    }
    draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: ink, thickness: if k == 0 { 1.3pt } else { 0.7pt }))
  }
}
// 波浪带
#let wavy(pts, amp: 10, n: 10, th: 0.8) = {
  let full = ()
  for i in range(pts.len() - 1) {
    let (x1, y1) = pts.at(i); let (x2, y2) = pts.at(i + 1)
    for j in range(n) {
      let t = j / n
      let xx = x1 + (x2 - x1) * t
      let yy = y1 + (y2 - y1) * t + amp * calc.sin(t * 360deg * 2)
      full.push((xx, yy))
    }
  }
  full.push(pts.last())
  draw.line(..full.map(((x, y)) => P(x, y)), stroke: (paint: ink, thickness: th * 1pt))
}
// 八角星
#let star8(cx, cy, r1, r2) = {
  let pts = ()
  for i in range(16) { let a = i * 22.5deg; let r = if calc.even(i) { r1 } else { r2 }; pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a))) }
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: lw, close: true, fill: white)
}
// 月牙
#let crescent(cx, cy, r) = {
  draw.line(P(cx - r, cy), P(cx - r * 0.3, cy - r * 0.8), P(cx + r * 0.5, cy - r * 0.7), P(cx + r, cy - r * 0.1), P(cx + r * 0.5, cy + r * 0.6), P(cx - r * 0.4, cy + r * 0.6), P(cx - r * 0.8, cy + r * 0.2), stroke: lw)
  draw.line(P(cx - r * 0.2, cy + r * 0.5), P(cx + r * 0.45, cy + r * 0.35), P(cx + r * 0.7, cy - r * 0.1), stroke: lw)
}
// 卷曲毛（野山羊颈部/胸前）
#let curls(x, y, w, h, n: 20, seed: 1) = {
  let st = seed
  for i in range(n) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fx = calc.rem(st, 1000) / 1000
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fy = calc.rem(st, 1000) / 1000
    draw.circle(P(x + w * fx, y + h * fy), radius: 4 * u, stroke: (paint: ink, thickness: 0.6pt))
  }
}
// 野山羊（侧面）
#let ibex(cx, cy, s: 1, flip: false) = {
  let X(dx) = cx + dx * s * (if flip { -1 } else { 1 })
  let Y(dy) = cy + dy * s
  // 身体
  draw.line(P(X(-70), Y(-10)), P(X(-30), Y(-42)), P(X(30), Y(-40)), P(X(70), Y(-14)), P(X(74), Y(20)), P(X(44), Y(34)), P(X(-10), Y(32)), P(X(-48), Y(24)), P(X(-68), Y(12)), close: true, fill: white, stroke: lw)
  // 四条腿
  draw.line(P(X(-50), Y(20)), P(X(-58), Y(82)), P(X(-46), Y(96)), P(X(-34), Y(94)), P(X(-38), Y(80)), P(X(-36), Y(24)), stroke: lw)
  draw.line(P(X(-20), Y(26)), P(X(-14), Y(88)), P(X(-2), Y(96)), P(X(8), Y(92)), P(X(2), Y(80)), P(X(4), Y(28)), stroke: lw)
  draw.line(P(X(38), Y(24)), P(X(40), Y(88)), P(X(52), Y(98)), P(X(62), Y(94)), P(X(56), Y(80)), P(X(56), Y(16)), stroke: lw)
  draw.line(P(X(60), Y(16)), P(X(64), Y(78)), P(X(76), Y(92)), P(X(84), Y(86)), P(X(78), Y(72)), P(X(72), Y(10)), stroke: lw)
  // 蹄/毛
  for i in range(4) { draw.line(P(X(-58 + i * 42), Y(94)), P(X(-50 + i * 42), Y(96)), stroke: (paint: ink, thickness: 2.4pt)) }
  // 尾
  draw.line(P(X(-70), Y(-6)), P(X(-88), Y(10)), P(X(-86), Y(30)), stroke: lw)
  draw.line(P(X(-86), Y(30)), P(X(-78), Y(42)), stroke: thin)
  // 颈与头
  draw.line(P(X(-30), Y(-42)), P(X(-52), Y(-64)), P(X(-50), Y(-92)), P(X(-34), Y(-108)), P(X(-12), Y(-106)), P(X(8), Y(-92)), P(X(6), Y(-70)), P(X(14), Y(-50)), stroke: lw)
  // 大卷角（后弯）
  draw.line(P(X(-34), Y(-108)), P(X(-22), Y(-132)), P(X(8), Y(-146)), P(X(38), Y(-140)), P(X(56), Y(-120)), P(X(58), Y(-96)), P(X(46), Y(-80)), stroke: lw)
  draw.line(P(X(-26), Y(-112)), P(X(-10), Y(-130)), P(X(16), Y(-136)), P(X(38), Y(-126)), P(X(46), Y(-106)), P(X(44), Y(-90)), stroke: (paint: ink, thickness: 3.2pt))
  // 角横纹
  for i in range(5) { draw.line(P(X(-18 + i * 12), Y(-138 + i * 8)), P(X(-8 + i * 12), Y(-128 + i * 8)), stroke: thin) }
  // 眼/嘴/须
  draw.circle(P(X(2), Y(-92)), radius: 4 * u, stroke: lw)
  draw.line(P(X(8), Y(-80)), P(X(22), Y(-76)), stroke: lw)
  draw.line(P(X(0), Y(-78)), P(X(-4), Y(-60)), P(X(4), Y(-52)), stroke: thin)
  // 颈毛
  curls(X(-56), Y(-58), 40 * s, 54 * s, n: 34, seed: int(cx))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 背景：同心山丘 =================
  mountain(190, 330, 300, 210, layers: 7)
  mountain(330, 320, 300, 250, layers: 8)
  mountain(470, 330, 310, 220, layers: 7)
  mountain(620, 360, 240, 170, layers: 6)
  mountain(760, 360, 230, 190, layers: 6)
  mountain(100, 340, 190, 130, layers: 5)
  // 山底波浪带
  wavy(((20, 330), (160, 320), (280, 340), (420, 330), (560, 350), (700, 340), (880, 360)), amp: 14, n: 12, th: 0.9)
  wavy(((30, 360), (170, 350), (300, 370), (450, 360), (600, 380), (740, 372), (890, 390)), amp: 12, n: 12, th: 0.7)
  // 右侧卷云/水波
  for i in range(3) {
    wavy(((650, 400 + i * 14), (760, 390 + i * 14), (870, 410 + i * 14)), amp: 10, n: 8, th: 0.7)
  }

  // ================= 左上：树木/小径 =================
  // 两株小树
  for (x, y, sc) in ((78, 96, 1), (96, 150, 0.8)) {
    draw.line(P(x, y + 40), P(x, y), stroke: lw)
    for i in range(4) { draw.line(P(x, y + i * 8), P(x - 16 * sc, y - 18 + i * 10), stroke: thin); draw.line(P(x, y + i * 8), P(x + 16 * sc, y - 18 + i * 10), stroke: thin) }
    draw.line(P(x - 14 * sc, y - 34), P(x, y - 20), P(x + 14 * sc, y - 34), stroke: lw)
  }
  // 树枝/小径
  draw.line(P(30, 176), P(70, 150), P(110, 170), P(150, 160), P(190, 180), stroke: lw)
  draw.line(P(60, 186), P(62, 204), stroke: thin); draw.line(P(84, 162), P(70, 142), stroke: thin)
  // 山坡上攀爬的动物/小兽（两条）
  draw.line(P(104, 78), P(130, 70), P(150, 82), P(176, 76), P(190, 60), stroke: lw)
  draw.line(P(186, 60), P(196, 50), P(200, 64), stroke: lw)

  // ================= 右上：跃起人物 =================
  // 头（侧脸朝左）
  draw.circle(P(656, 82), radius: 26 * u, fill: white, stroke: lw)
  // 鼻/口/眼
  draw.line(P(636, 78), P(628, 88), P(636, 94), stroke: lw)
  draw.line(P(640, 72), P(650, 72), stroke: lw)
  draw.circle(P(648, 78), radius: 2.5 * u, fill: ink, stroke: none)
  // 长发/辫
  draw.line(P(662, 64), P(684, 76), P(690, 104), P(676, 126), stroke: (paint: ink, thickness: 5pt))
  for i in range(4) { draw.line(P(676 + i * 3, 88 + i * 8), P(694 + i * 2, 96 + i * 8), stroke: thin) }
  // 双臂高举（左/右）
  draw.line(P(640, 112), P(600, 100), P(560, 70), P(548, 56), stroke: lw)
  draw.line(P(560, 70), P(548, 82), stroke: lw); draw.line(P(596, 98), P(590, 112), stroke: thin)
  draw.line(P(684, 104), P(740, 86), P(780, 60), P(796, 48), stroke: lw)
  draw.line(P(780, 60), P(790, 74), stroke: lw)
  // 手
  draw.circle(P(548, 54), radius: 12 * u, fill: gray, stroke: lw)
  draw.circle(P(798, 46), radius: 12 * u, fill: gray, stroke: lw)
  // 躯干（穿豹纹短裙）
  draw.line(P(636, 112), P(630, 150), P(640, 186), P(668, 196), P(700, 190), P(718, 160), P(704, 126), P(684, 108), close: true, fill: white, stroke: lw)
  // 裙（豹纹）
  draw.line(P(636, 172), P(706, 160), P(724, 196), P(690, 226), P(646, 224), P(632, 198), close: true, fill: gray, stroke: lw)
  for i in range(8) { draw.circle(P(648 + calc.rem(i, 4) * 16, 182 + int(i / 4) * 16), radius: 3 * u, fill: ink, stroke: none) }
  // 双腿（跃起）
  draw.line(P(646, 224), P(632, 260), P(624, 286), P(636, 298), P(650, 292), P(654, 260), P(664, 230), stroke: lw)
  draw.line(P(690, 222), P(700, 260), P(694, 292), P(706, 302), P(720, 294), P(720, 258), P(712, 214), stroke: lw)
  // 脚
  draw.line(P(624, 286), P(610, 296), P(618, 304), P(634, 300), stroke: lw)
  draw.line(P(700, 290), P(722, 306), P(736, 300), P(728, 290), stroke: lw)
  // 项圈/肩带
  draw.line(P(646, 110), P(662, 122), P(678, 108), stroke: thin)
  draw.line(P(668, 124), P(688, 176), stroke: thin)

  // ================= 星与月牙 =================
  star8(520, 214, 38, 12)
  crescent(520, 260, 22)
  // 右侧大月牙
  crescent(842, 196, 30)
  // 右侧树/植物
  draw.line(P(812, 402), P(818, 338), stroke: lw)
  draw.line(P(818, 338), P(838, 356), P(844, 390), P(826, 360), close: true, fill: gray, stroke: lw)
  for i in range(4) { draw.line(P(816, 360 + i * 10), P(796, 350 + i * 12), stroke: thin) }

  // ================= 下方动物群 =================
  // 左一野山羊（面向右）
  ibex(170, 470, s: 1.0, flip: false)
  // 中间左大角野山羊（面向右）
  ibex(330, 486, s: 1.05, flip: false)
  // 中间右大角野山羊（面向左）
  ibex(460, 490, s: 1.05, flip: true)
  // 中间跪姿小兽（在人脚下）
  draw.line(P(370, 494), P(410, 470), P(444, 488), P(450, 540), P(420, 560), P(380, 564), P(356, 540), close: true, fill: gray, stroke: lw)
  draw.circle(P(408, 488), radius: 18 * u, fill: white, stroke: lw)
  draw.line(P(400, 484), P(416, 494), stroke: lw); draw.line(P(416, 482), P(400, 494), stroke: lw)
  // 身体斑点
  for i in range(8) { draw.line(P(374 + calc.rem(i, 4) * 16, 510 + int(i / 4) * 18), P(380 + calc.rem(i, 4) * 16, 524 + int(i / 4) * 18), stroke: (paint: ink, thickness: 2.4pt)) }
  // 右侧野山羊（面向左）
  ibex(760, 462, s: 1.0, flip: true)
  // 蹄下地面/毛
  for i in range(8) { draw.line(P(120 + i * 40, 566), P(140 + i * 40, 558), P(160 + i * 40, 566), stroke: thin) }
  for i in range(5) { draw.line(P(700 + i * 36, 566), P(720 + i * 36, 558), P(740 + i * 36, 566), stroke: thin) }

  // ================= 比例尺 0–2 cm =================
  draw.line(P(790, 566), P(868, 566), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(790, 560), P(790, 572), stroke: thin); draw.line(P(868, 560), P(868, 572), stroke: thin)
  draw.content(P(790, 552), text(size: 6.0pt)[0], anchor: "center")
  draw.content(P(868, 552), text(size: 6.0pt)[2 cm], anchor: "center")
})