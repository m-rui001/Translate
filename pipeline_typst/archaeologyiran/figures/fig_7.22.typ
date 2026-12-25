// =====================================================================
// 图 7.22 —— 印痕、刻划与泥板照片（a–j 共 10 幅）
// 原图：figures/fig_7.22.jpg（1041×409）
// 说明：a、b 为长条印痕（兽群、羚羊行进行列）；c 为长方形印痕（持柱
//       人物与鸟）；d 为不规则石片上的羚羊/星树纹（灰阶示意）；
//       e 为两位有翼人物与角兽线描；f 为散列线性符号；g、h 为泥板照片
//       （灰阶矢量示意：g 为多行楔形字符，h 为三道竖划）；i 为两段兽纹
//       印痕；j 为两件圆角印泥上的场景。无文字标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 409
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)

#let ink = rgb("#151515")
#let ln = (paint: ink, thickness: 0.7pt)
#let thin = (paint: ink, thickness: 0.45pt)
#let bold = (paint: ink, thickness: 1.4pt)

// 简笔兽（侧视）：cx,cy 身中心，s 尺度，flip 朝向，tail 上卷尾
#let beast(cx, cy, s: 1, flip: 1, horns: true, tail: false) = {
  draw.line(P(cx - 18 * s * flip, cy - 4 * s), P(cx - 2 * s * flip, cy - 12 * s), P(cx + 18 * s * flip, cy - 6 * s),
    P(cx + 24 * s * flip, cy + 4 * s), P(cx + 12 * s * flip, cy + 8 * s), P(cx - 14 * s * flip, cy + 8 * s),
    close: true, fill: white, stroke: ln)
  for dx in (-14, -6, 6, 14) {
    draw.line(P(cx + dx * s * flip, cy + 8 * s), P(cx + (dx - 3) * s * flip, cy + 22 * s), stroke: ln)
  }
  draw.line(P(cx + 22 * s * flip, cy), P(cx + 32 * s * flip, cy - 8 * s), stroke: ln)
  if horns {
    draw.hobby(P(cx + 28 * s * flip, cy - 10 * s), P(cx + 22 * s * flip, cy - 26 * s),
      P(cx + 6 * s * flip, cy - 30 * s), P(cx - 4 * s * flip, cy - 22 * s), stroke: ln)
  }
  if tail {
    draw.hobby(P(cx - 18 * s * flip, cy - 4 * s), P(cx - 30 * s * flip, cy - 16 * s),
      P(cx - 26 * s * flip, cy - 34 * s), stroke: ln)
  }
  draw.circle(P(cx + 27 * s * flip, cy - 6 * s), radius: 1.3 * s * u, fill: ink, stroke: none)
  // 斑纹（短线）
  for k in range(3) { draw.line(P(cx - 8 * s + k * 6 * s, cy - 4 * s), P(cx - 4 * s + k * 6 * s, cy + 4 * s), stroke: thin) }
}
// 简笔人物
#let person(cx, cy, s: 1, raise: false, wing: false) = {
  draw.circle(P(cx, cy - 16 * s), radius: 6 * s * u, fill: white, stroke: ln)
  draw.line(P(cx, cy - 10 * s), P(cx, cy + 12 * s), stroke: ln)
  if raise {
    draw.line(P(cx, cy - 8 * s), P(cx - 10 * s, cy - 22 * s), stroke: ln)
    draw.line(P(cx, cy - 8 * s), P(cx + 10 * s, cy - 22 * s), stroke: ln)
  } else {
    draw.line(P(cx, cy - 8 * s), P(cx - 10 * s, cy + 2 * s), stroke: ln)
    draw.line(P(cx, cy - 8 * s), P(cx + 10 * s, cy + 2 * s), stroke: ln)
  }
  draw.line(P(cx, cy + 12 * s), P(cx - 7 * s, cy + 28 * s), stroke: ln)
  draw.line(P(cx, cy + 12 * s), P(cx + 7 * s, cy + 28 * s), stroke: ln)
  if wing {
    draw.line(P(cx - 6 * s, cy - 4 * s), P(cx - 24 * s, cy - 18 * s), P(cx - 20 * s, cy + 4 * s), stroke: ln)
  }
}
// 星/花形（放射线）
#let star(cx, cy, r, n: 8) = {
  for k in range(n) {
    let a = k * 360deg / n
    draw.line(P(cx + r * 0.25 * calc.cos(a), cy + r * 0.25 * calc.sin(a)),
      P(cx + r * calc.cos(a), cy + r * calc.sin(a)), stroke: ln)
    draw.circle(P(cx + r * calc.cos(a), cy + r * calc.sin(a)), radius: 2 * u, fill: ink, stroke: none)
  }
  draw.circle(P(cx, cy), radius: r * 0.25 * u, fill: white, stroke: ln)
}
// 楔形字符（短线+三角头）
#let wedge(x, y, len: 10, ang: 0deg) = {
  let dx = len * calc.cos(ang)
  let dy = len * calc.sin(ang)
  draw.line(P(x, y), P(x + dx, y + dy), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(x - 3, y - 2), P(x + 3, y + 2), P(x - 3, y + 5), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a：长条印痕（兽群、人物列） =================
  draw.rect(P(18, 28), P(240, 94), fill: white, stroke: ln)
  // 上行：人物与兽交替
  for k in range(5) {
    let x = 42 + k * 42
    if calc.even(k) {
      beast(x, 50, s: 0.85, flip: 1, horns: false, tail: true)
    } else {
      person(x, 52, s: 0.75, raise: true)
      beast(x + 2, 52, s: 0.7, flip: 1, horns: false)
    }
  }
  // 下行：小型动物列与鸟
  for k in range(8) { beast(32 + k * 26, 78, s: 0.5, flip: 1, horns: false) }

  // ================= b：长条印痕（羚羊行进 + 鸟） =================
  draw.rect(P(278, 16), P(520, 104), fill: white, stroke: ln)
  // 上排：羚羊（大角）
  for k in range(3) { beast(320 + k * 70, 40, s: 1.15, flip: 1, horns: true) }
  // 下排：人物、羚羊与小羊
  person(300, 86, s: 0.85, raise: true)
  beast(350, 84, s: 0.95, flip: 1, horns: true)
  beast(404, 82, s: 0.9, flip: 1, horns: true)
  // 鸟（右上）
  draw.line(P(486, 28), P(500, 22), P(512, 30), P(500, 38), close: true, fill: white, stroke: ln)
  draw.line(P(510, 28), P(520, 32), stroke: ln)
  draw.line(P(494, 38), P(490, 48), stroke: ln)
  draw.line(P(504, 38), P(508, 48), stroke: ln)
  beast(470, 86, s: 0.8, flip: -1, horns: true)

  // ================= c：长方形印痕（持柱人物 + 鸟） =================
  draw.rect(P(546, 70), P(744, 154), fill: white, stroke: ln)
  // 中央立杆（长柱），两侧人物
  draw.line(P(642, 80), P(644, 148), stroke: bold)
  draw.line(P(632, 96), P(654, 96), stroke: ln)
  person(596, 118, s: 0.95, raise: true)
  person(688, 118, s: 0.95, raise: true)
  // 上方横置器物/兽
  beast(620, 86, s: 0.7, flip: 1, horns: false, tail: true)
  beast(666, 86, s: 0.7, flip: 1, horns: true)
  // 右侧鸟
  draw.line(P(720, 88), P(734, 82), P(740, 92), P(726, 100), close: true, fill: white, stroke: ln)
  draw.line(P(738, 90), P(746, 94), stroke: ln)

  // ================= d：不规则石片上的羚羊与星树纹 =================
  let stoneD = ((770, 56), (810, 26), (900, 16), (990, 40), (1036, 84), (1020, 132),
    (1002, 160), (960, 160), (980, 200), (950, 250), (900, 260), (846, 228), (812, 246),
    (770, 226), (752, 160), (742, 100))
  draw.line(..stoneD.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e4e2dc"), stroke: ln)
  // 石片上的羚羊（中央，朝左）与树/台阶
  // 中央放射星/树
  star(908, 112, 34, n: 10)
  draw.line(P(908, 146), P(908, 206), stroke: bold)
  draw.line(P(886, 168), P(930, 168), stroke: (paint: ink, thickness: 2.4pt))
  draw.line(P(892, 186), P(924, 186), stroke: ln)
  // 左上羚羊（朝右）+ 右上羚羊（朝左）
  beast(838, 84, s: 1.1, flip: 1, horns: true)
  beast(986, 74, s: 1.05, flip: -1, horns: true)
  // 下方台阶/柱座
  draw.line(P(792, 206), P(840, 206), P(840, 232), P(794, 234), close: true, fill: white, stroke: ln)
  draw.line(P(800, 210), P(800, 228), stroke: thin)
  draw.line(P(812, 210), P(812, 228), stroke: thin)
  draw.line(P(824, 210), P(824, 228), stroke: thin)
  // 下部圆点与短线
  for k in range(4) { draw.circle(P(850 + k * 12, 190), radius: 2.5 * u, fill: ink, stroke: none) }

  // ================= e：两位有翼人物与角兽线描 =================
  // 左翼人（举手持枝）
  person(62, 186, s: 1.5, raise: true, wing: true)
  // 右翼人（弯腰）
  person(120, 184, s: 1.4, raise: true, wing: true)
  // 角兽（朝右，长角）
  beast(168, 198, s: 1.25, flip: 1, horns: true)
  // 枝/符号
  draw.line(P(36, 132), P(44, 108), P(56, 116), stroke: ln)
  draw.line(P(44, 108), P(64, 100), stroke: ln)
  draw.line(P(140, 150), P(158, 128), P(176, 136), stroke: ln)

  // ================= f：散列线性符号 =================
  // 小簇（短棒/楔形/点）
  for (sx, sy, ang) in ((300, 178, 70deg), (310, 186, 40deg), (322, 170, 110deg), (330, 192, 20deg),
      (344, 176, 75deg), (358, 188, 95deg), (372, 174, 50deg), (386, 190, 15deg),
      (300, 210, 80deg), (314, 216, 60deg), (332, 208, 100deg), (350, 218, 45deg),
      (368, 210, 70deg), (388, 212, 30deg), (404, 200, 90deg), (410, 190, 60deg)) {
    draw.line(P(sx, sy), P(sx + 16 * calc.cos(ang), sy + 16 * calc.sin(ang)), stroke: (paint: ink, thickness: 2.2pt))
  }
  for k in range(7) { draw.circle(P(306 + k * 14, 168 + calc.rem(k, 3) * 24), radius: 2 * u, fill: ink, stroke: none) }

  // ================= g：泥板照片（灰阶示意，多行楔形字符） =================
  draw.rect(P(526, 200), P(742, 372), fill: rgb("#1e1e1e"), stroke: none)
  // 泥板外形（浅灰不规则）
  draw.line(P(542, 208), P(566, 204), P(700, 210), P(734, 226), P(736, 350), P(720, 364),
    P(560, 360), P(542, 344), close: true, fill: rgb("#c2c2c2"), stroke: rgb("#6e6e6e"))
  // 上部圆形印痕 + 竖管
  draw.circle(P(628, 236), radius: 18 * u, fill: rgb("#d8d8d8"), stroke: rgb("#6a6a6a"))
  draw.rect(P(628, 232), P(672, 244), fill: rgb("#d8d8d8"), stroke: rgb("#6a6a6a"))
  draw.rect(P(676, 216), P(690, 262), fill: rgb("#d8d8d8"), stroke: rgb("#6a6a6a"))
  // 三列竖划
  for k in range(3) { draw.line(P(560 + k * 14, 236), P(560 + k * 14, 322), stroke: (paint: rgb("#4a4a4a"), thickness: 3pt)) }
  // 两排楔形符号（横划 + 竖划）
  for r in range(3) {
    for c in range(3) {
      let x = 600 + c * 38
      let y = 288 + r * 24
      draw.line(P(x, y), P(x + 22, y), stroke: (paint: rgb("#3e3e3e"), thickness: 2.4pt))
      draw.line(P(x + 4, y), P(x + 4, y + 12), stroke: (paint: rgb("#3e3e3e"), thickness: 2pt))
    }
  }
  // 底部阴影
  draw.line(P(548, 344), P(700, 352), P(730, 348), stroke: rgb("#8a8a8a"))
  // 白点小污
  for k in range(10) { draw.circle(P(560 + calc.rem(k * 37, 160), 212 + calc.rem(k * 17, 130)), radius: 1.4 * u, fill: rgb("#9a9a9a"), stroke: none) }

  // ================= h：泥板照片（灰阶示意，三道竖划） =================
  draw.rect(P(768, 224), P(1030, 372), fill: rgb("#1e1e1e"), stroke: none)
  draw.line(P(784, 236), P(820, 230), P(1010, 240), P(1024, 262), P(1016, 358), P(820, 364),
    P(786, 350), close: true, fill: rgb("#c6c4be"), stroke: rgb("#6e6e6e"))
  // 右上三道竖划（刻槽）
  for k in range(3) {
    draw.line(P(956 + k * 12, 246), P(954 + k * 12, 300), stroke: (paint: rgb("#5a5a5a"), thickness: 4pt))
    draw.line(P(960 + k * 12, 248), P(958 + k * 12, 296), stroke: (paint: rgb("#e2e0da"), thickness: 1pt))
  }
  // 表面质感斑
  for k in range(18) {
    draw.circle(P(806 + calc.rem(k * 47, 200), 262 + calc.rem(k * 23, 80)), radius: 2 * u, fill: rgb("#a8a6a0"), stroke: none)
  }

  // ================= i：两段兽纹印痕 =================
  // 左段（长条 + 兽）
  draw.rect(P(20, 280), P(118, 354), fill: white, stroke: ln)
  beast(50, 312, s: 0.85, flip: 1, horns: true)
  beast(92, 316, s: 0.85, flip: 1, horns: true)
  // 右段（较宽，带几何纹）
  draw.line(P(128, 280), P(236, 284), P(242, 350), P(132, 356), close: true, fill: white, stroke: ln)
  // 内部折线/菱形
  for k in range(3) {
    draw.line(P(148 + k * 28, 292), P(162 + k * 28, 316), P(148 + k * 28, 342), stroke: ln)
  }
  beast(168, 330, s: 0.7, flip: 1, horns: true)

  // ================= j：两件圆角印泥上的场景 =================
  // 左印泥（椭圆，内有兽群）
  let jl = ((270, 302), (292, 286), (346, 282), (390, 292), (402, 314), (392, 344),
    (348, 356), (300, 352), (272, 332))
  draw.line(..jl.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  beast(306, 316, s: 0.75, flip: 1, horns: true)
  beast(350, 318, s: 0.75, flip: 1, horns: true)
  // 下排小符
  for k in range(4) { draw.rect(P(286 + k * 22, 334), P(298 + k * 22, 346), fill: none, stroke: thin) }
  // 右印泥（较大，场景：人物 + 建筑/台 + 兽）
  let jr = ((404, 300), (432, 284), (490, 286), (520, 302), (524, 336), (504, 360),
    (450, 366), (414, 354), (398, 330))
  draw.line(..jr.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  // 建筑（拱门/塔）
  draw.rect(P(426, 296), P(446, 340), fill: white, stroke: ln)
  draw.line(P(430, 306), P(442, 306), stroke: thin); draw.line(P(430, 318), P(442, 318), stroke: thin)
  // 人物与台案
  person(462, 322, s: 0.9, raise: true)
  draw.rect(P(476, 310), P(510, 326), fill: white, stroke: ln)
  beast(490, 344, s: 0.75, flip: -1, horns: true)
  star(410, 330, 14, n: 6)
  // 下排小格纹
  for k in range(5) { draw.line(P(420 + k * 16, 348), P(420 + k * 16, 360), stroke: thin) }
})
