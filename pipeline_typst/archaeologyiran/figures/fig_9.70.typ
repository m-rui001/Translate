// =====================================================================
// 图 9.70 —— 泥塑人像与残件（1–11）照片示意
// 原图：figures/fig_9.70.jpg（1055×740）
// 说明：浅褐陶土人像及残件，白底：
//   1 立姿女性像（正面/侧面，双手抚胸）；2 立姿女性像（正面/侧面）；
//   3 男性/人像（正面/侧面，戴项饰、细长腿）；4 上身残片；
//   5 两件弯曲肢段残片（一横一斜）；6 一件竖向弯曲残肢；
//   7 灰陶展臂人像（正面/侧面）；8 两件面具/脸部残片；9 躯干残片与小片；
//   10 两件细长肢/腿段；11 一件粗弯肢段。左下附 5 cm 黑白比例尺。
//   编号 1–11 注于各组下方或侧旁。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1055
#let H = 740
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let c0 = rgb("#c8a274")
#let c1 = rgb("#a8784a")
#let c2 = rgb("#e0c090")
#let c3 = rgb("#8a5e38")
#let cd = rgb("#6a4a28")
#let grey = rgb("#b0b4ac")
#let greyd = rgb("#6a6e66")

#let no(x, y, s) = draw.content(P(x, y), text(size: 11pt)[#s], anchor: "center")
// 陶土表面斑驳
#let claySpots(pts, col1: c1, col2: c2, n: 30, seed: 0.1) = {
  let xs = pts.map(p => p.at(0))
  let ys = pts.map(p => p.at(1))
  let x0 = calc.min(..xs)
  let x1 = calc.max(..xs)
  let y0 = calc.min(..ys)
  let y1 = calc.max(..ys)
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + seed)
    let fy = calc.fract(i * 0.7548776 + seed * 1.9)
    draw.circle(P(x0 + (x1 - x0) * fx, y0 + (y1 - y0) * fy), radius: (1.2 + 2.4 * calc.fract(i * 0.37)) * u,
      fill: if calc.even(i) { col1 } else { col2 }, stroke: none)
  }
}
// 站立人像（正面）：cx 中心 x、y0 头顶、h 身高、female 体型
#let figureFront(cx, y0, h, tone: c0, tone2: c1, female: true, gray: false, arms: "chest") = {
  let w = h * 0.26
  // 头（椭圆 + 发型边）
  draw.line(P(cx - w * 0.16, y0 + h * 0.03), P(cx, y0), P(cx + w * 0.16, y0 + h * 0.03), P(cx + w * 0.15, y0 + h * 0.11),
    P(cx, y0 + h * 0.14), P(cx - w * 0.15, y0 + h * 0.11), close: true, fill: tone, stroke: (paint: cd, thickness: 0.7pt))
  // 发饰/帽
  draw.hobby(P(cx - w * 0.17, y0 + h * 0.04), P(cx, y0 - h * 0.005), P(cx + w * 0.17, y0 + h * 0.04),
    stroke: (paint: tone2, thickness: 3pt))
  // 眼/鼻/口
  draw.circle(P(cx - w * 0.05, y0 + h * 0.06), radius: 1.6 * u, fill: cd, stroke: none)
  draw.circle(P(cx + w * 0.05, y0 + h * 0.06), radius: 1.6 * u, fill: cd, stroke: none)
  draw.line(P(cx, y0 + h * 0.06), P(cx - 1, y0 + h * 0.09), stroke: (paint: cd, thickness: 0.6pt))
  draw.line(P(cx - w * 0.04, y0 + h * 0.105), P(cx + w * 0.04, y0 + h * 0.105), stroke: (paint: cd, thickness: 0.7pt))
  // 颈
  draw.rect(P(cx - w * 0.07, y0 + h * 0.135), P(cx + w * 0.07, y0 + h * 0.17), fill: tone, stroke: none)
  // 躯干（肩→腰→胯→腿）
  let sw = if female { w * 0.5 } else { w * 0.52 }
  let waist = if female { w * 0.3 } else { w * 0.36 }
  let hip = if female { w * 0.48 } else { w * 0.38 }
  draw.line(P(cx - sw, y0 + h * 0.18), P(cx - waist, y0 + h * 0.36), P(cx - hip, y0 + h * 0.5),
    P(cx - hip * 0.82, y0 + h * 0.72), P(cx - hip * 0.58, y0 + h * 0.97), P(cx - hip * 0.16, y0 + h * 0.97),
    P(cx - hip * 0.08, y0 + h * 0.72), P(cx, y0 + h * 0.6), P(cx + hip * 0.08, y0 + h * 0.72),
    P(cx + hip * 0.16, y0 + h * 0.97), P(cx + hip * 0.58, y0 + h * 0.97), P(cx + hip * 0.82, y0 + h * 0.72),
    P(cx + hip, y0 + h * 0.5), P(cx + waist, y0 + h * 0.36), P(cx + sw, y0 + h * 0.18), close: true,
    fill: tone, stroke: (paint: cd, thickness: 0.7pt))
  // 乳/腹线
  if female {
    draw.circle(P(cx - w * 0.15, y0 + h * 0.24), radius: w * 0.08 * u, fill: tone2, stroke: none)
    draw.circle(P(cx + w * 0.15, y0 + h * 0.24), radius: w * 0.08 * u, fill: tone2, stroke: none)
  }
  // 耻骨三角/刻线
  draw.line(P(cx - w * 0.07, y0 + h * 0.47), P(cx, y0 + h * 0.52), P(cx + w * 0.07, y0 + h * 0.47), stroke: (paint: cd, thickness: 0.6pt))
  // 双臂
  if arms == "chest" {
    // 前臂抬起抚胸
    draw.line(P(cx - sw, y0 + h * 0.19), P(cx - sw * 1.08, y0 + h * 0.30), P(cx - w * 0.2, y0 + h * 0.29),
      P(cx - w * 0.2, y0 + h * 0.25), P(cx - w * 0.34, y0 + h * 0.2), P(cx - sw * 0.7, y0 + h * 0.19), close: true,
      fill: tone, stroke: (paint: cd, thickness: 0.7pt))
    draw.line(P(cx + sw, y0 + h * 0.19), P(cx + sw * 1.08, y0 + h * 0.30), P(cx + w * 0.2, y0 + h * 0.29),
      P(cx + w * 0.2, y0 + h * 0.25), P(cx + w * 0.34, y0 + h * 0.2), P(cx + sw * 0.7, y0 + h * 0.19), close: true,
      fill: tone, stroke: (paint: cd, thickness: 0.7pt))
  } else if arms == "out" {
    // 展臂（水平伸出）
    draw.line(P(cx - sw, y0 + h * 0.19), P(cx - w * 1.0, y0 + h * 0.17), P(cx - w * 1.0, y0 + h * 0.2),
      P(cx - sw * 1.02, y0 + h * 0.24), close: true, fill: tone, stroke: (paint: cd, thickness: 0.7pt))
    draw.line(P(cx + sw, y0 + h * 0.19), P(cx + w * 1.0, y0 + h * 0.17), P(cx + w * 1.0, y0 + h * 0.2),
      P(cx + sw * 1.02, y0 + h * 0.24), close: true, fill: tone, stroke: (paint: cd, thickness: 0.7pt))
  } else {
    // 垂臂
    draw.line(P(cx - sw, y0 + h * 0.19), P(cx - sw * 1.15, y0 + h * 0.36), P(cx - sw * 1.02, y0 + h * 0.5),
      P(cx - sw * 0.86, y0 + h * 0.5), P(cx - sw * 0.78, y0 + h * 0.36), close: true, fill: tone, stroke: (paint: cd, thickness: 0.7pt))
    draw.line(P(cx + sw, y0 + h * 0.19), P(cx + sw * 1.15, y0 + h * 0.36), P(cx + sw * 1.02, y0 + h * 0.5),
      P(cx + sw * 0.86, y0 + h * 0.5), P(cx + sw * 0.78, y0 + h * 0.36), close: true, fill: tone, stroke: (paint: cd, thickness: 0.7pt))
  }
  // 表面斑驳
  claySpots(((cx - hip, y0 + h * 0.15), (cx + hip, y0 + h * 0.15), (cx - hip, y0 + h * 0.97), (cx + hip, y0 + h * 0.97)),
    col1: tone2, col2: c2, n: 26, seed: 0.15)
}
// 侧面人像（极简轮廓，胸/臀外凸，脚前伸）
#let figureSide(cx, y0, h, tone: c0, tone2: c1, female: true, gray: false) = {
  let w = h * 0.16
  let prof = (
    (cx - w * 0.1, y0 + h * 0.02), (cx + w * 0.22, y0 + h * 0.02), (cx + w * 0.3, y0 + h * 0.08),
    (cx + w * 0.22, y0 + h * 0.14), (cx + w * 0.1, y0 + h * 0.18),
    (cx + w * (if female { 0.72 } else { 0.5 }), y0 + h * 0.26),
    (cx + w * 0.4, y0 + h * 0.38), (cx + w * (if female { 0.72 } else { 0.5 }), y0 + h * 0.52),
    (cx + w * 0.36, y0 + h * 0.74), (cx + w * 0.34, y0 + h * 0.95),
    (cx + w * 0.42, y0 + h * 0.985), (cx - w * 0.2, y0 + h * 0.985), (cx - w * 0.26, y0 + h * 0.95),
    (cx - w * 0.1, y0 + h * 0.74), (cx - w * 0.38, y0 + h * 0.5),
    (cx - w * 0.26, y0 + h * 0.36), (cx - w * 0.5, y0 + h * 0.22),
    (cx - w * 0.24, y0 + h * 0.15),
  )
  draw.line(..prof.map(p => P(p.at(0), p.at(1))), close: true, fill: tone, stroke: (paint: cd, thickness: 0.7pt))
  // 臂（垂于体侧）
  draw.line(P(cx - w * 0.06, y0 + h * 0.2), P(cx - w * 0.02, y0 + h * 0.38), P(cx + w * 0.02, y0 + h * 0.6),
    P(cx + w * 0.16, y0 + h * 0.58), P(cx + w * 0.12, y0 + h * 0.38), close: true, fill: tone2, stroke: (paint: cd, thickness: 0.6pt))
  claySpots(((cx - w * 0.4, y0 + h * 0.15), (cx + w * 0.7, y0 + h * 0.15), (cx - w * 0.4, y0 + h * 0.95), (cx + w * 0.7, y0 + h * 0.95)),
    col1: tone2, col2: c2, n: 20, seed: 0.25)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 1：立姿女性像（正面 + 侧面） =================
  figureFront(92, 8, 342, tone: c0, tone2: c1, female: true, arms: "chest")
  figureSide(216, 12, 344, tone: c0, tone2: c1, female: true)
  no(192, 366, "1")

  // 5 cm 比例尺（左下，黑白交替）
  for k in range(5) {
    draw.rect(P(10 + k * 18, 382), P(10 + (k + 1) * 18, 392),
      fill: if calc.even(k) { rgb("#1a1a1a") } else { rgb("#f4f4f4") }, stroke: (paint: rgb("#1a1a1a"), thickness: 0.4pt))
  }
  draw.content(P(14, 374), text(size: 7.5pt)[5 cm], anchor: "west")

  // ================= 2：立姿女性像（正面 + 侧面） =================
  figureFront(350, 8, 340, tone: rgb("#b98a5c"), tone2: c3, female: true, arms: "chest")
  figureSide(452, 10, 344, tone: rgb("#d8b482"), tone2: c1, female: true)
  no(440, 360, "2")

  // ================= 3：人像（正面 + 侧面） =================
  figureFront(548, 8, 342, tone: rgb("#b48a62"), tone2: c3, female: false, arms: "down")
  // 项链（3 号人物项饰）
  draw.hobby(P(514, 76), P(548, 108), P(586, 78), stroke: (paint: rgb("#3a3028"), thickness: 1.4pt))
  for k in range(7) {
    draw.circle(P(518 + k * 10, 80 + 20 * calc.sin(calc.pi * k / 6)), radius: 2.4 * u, fill: rgb("#3a3028"), stroke: none)
  }
  figureSide(614, 8, 344, tone: rgb("#d0b07c"), tone2: c1, female: false)
  no(602, 360, "3")

  // ================= 4：上身残片（右上） =================
  let t4 = ((752, 24), (790, 18), (836, 22), (872, 30), (880, 62), (870, 100), (852, 124),
    (820, 138), (794, 128), (778, 108), (756, 96), (744, 70), (748, 42))
  draw.line(..t4.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#a87c52"), stroke: (paint: cd, thickness: 0.7pt))
  // 颈口（断）
  draw.line(P(804, 22), P(810, 36), P(818, 22), stroke: (paint: cd, thickness: 1.6pt))
  // 乳头/胸线/肚脐
  draw.circle(P(786, 66), radius: 3 * u, fill: rgb("#7a5432"), stroke: none)
  draw.circle(P(838, 66), radius: 3 * u, fill: rgb("#7a5432"), stroke: none)
  draw.line(P(812, 48), P(810, 96), stroke: (paint: cd, thickness: 0.8pt))
  draw.circle(P(810, 112), radius: 2.6 * u, fill: rgb("#5a3c20"), stroke: none)
  // 表面刻点/斑
  for i in range(24) {
    let fx = calc.fract(i * 0.6180339 + 0.2)
    let fy = calc.fract(i * 0.7548776 + 0.4)
    draw.circle(P(752 + fx * 120, 28 + fy * 96), radius: (1 + 1.6 * fx) * u, fill: rgb("#8a6440"), stroke: none)
  }
  no(812, 158, "4")

  // ================= 5：两件弯曲肢段 =================
  // 5 上（横：长条弯钩）
  let seg5a = ((748, 196), (800, 190), (860, 190), (920, 192), (954, 200), (960, 216), (946, 232),
    (930, 226), (922, 214), (860, 212), (800, 210), (750, 212))
  draw.line(..seg5a.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#d8c09c"), stroke: (paint: cd, thickness: 0.7pt))
  draw.content(P(766, 202), text(size: 4.6pt)[T4.1 K8], anchor: "west")
  // 5 下（斜：左低右高、左端上翘）
  let seg5b = ((750, 264), (756, 246), (774, 240), (792, 246), (852, 260), (926, 252), (940, 262),
    (930, 274), (852, 282), (790, 276), (770, 272), (754, 274))
  draw.line(..seg5b.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e2caa6"), stroke: (paint: cd, thickness: 0.7pt))
  // 表面红斑
  for i in range(10) {
    draw.circle(P(770 + i * 16, 250 + calc.rem(i, 3) * 4), radius: 2.6 * u, fill: rgb("#b8703c"), stroke: none)
  }
  no(812, 300, "5")

  // ================= 6：竖向弯曲残肢 =================
  let seg6 = ((1026, 174), (1044, 176), (1046, 214), (1042, 250), (1030, 274), (1016, 266),
    (1022, 232), (1022, 196))
  draw.line(..seg6.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#d0a878"), stroke: (paint: cd, thickness: 0.7pt))
  no(1030, 290, "6")

  // ================= 7：灰陶展臂人像（正面 + 侧面） =================
  // 灰陶：头戴三峰冠
  figureFront(84, 384, 336, tone: grey, tone2: greyd, female: true, arms: "out")
  // 冠（三圆峰）
  for k in range(3) {
    draw.circle(P(84 + (k - 1) * 10, 388), radius: 8 * u, fill: grey, stroke: (paint: greyd, thickness: 0.6pt))
  }
  figureSide(206, 384, 336, tone: rgb("#a8aca4"), tone2: greyd, female: true)
  no(196, 720, "7")

  // ================= 8：两件面具/脸部残片 =================
  // 左（正脸：椭圆脸、眼孔、鼻梁）
  let f8a = ((340, 392), (356, 384), (378, 388), (392, 404), (394, 436), (384, 466), (362, 484),
    (340, 478), (326, 456), (324, 422))
  draw.line(..f8a.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c0b090"), stroke: (paint: rgb("#5a5038"), thickness: 0.7pt))
  // 眼（杏形凹坑）+ 鼻 + 嘴
  draw.line(P(336, 420), P(348, 414), P(360, 420), P(348, 428), close: true, fill: rgb("#3a3020"), stroke: none)
  draw.line(P(370, 420), P(382, 414), P(392, 420), P(380, 428), close: true, fill: rgb("#3a3020"), stroke: none)
  draw.line(P(360, 424), P(358, 446), P(366, 448), stroke: (paint: rgb("#5a5038"), thickness: 1pt))
  draw.line(P(348, 462), P(362, 464), P(374, 460), stroke: (paint: rgb("#5a5038"), thickness: 0.9pt))
  // 表面斑驳
  for i in range(14) {
    let fx = calc.fract(i * 0.6180339 + 0.3)
    let fy = calc.fract(i * 0.7548776 + 0.6)
    draw.circle(P(326 + fx * 66, 388 + fy * 92), radius: (1.4 + 1.6 * fx) * u, fill: rgb("#9a8a68"), stroke: none)
  }
  // 右（斜侧面残片，粗糙多孔）
  let f8b = ((424, 400), (446, 386), (470, 392), (482, 414), (478, 444), (460, 470), (438, 474), (422, 454), (418, 424))
  draw.line(..f8b.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b8a888"), stroke: (paint: rgb("#5a5038"), thickness: 0.7pt))
  draw.circle(P(444, 420), radius: 5 * u, fill: rgb("#3a3020"), stroke: none)
  draw.circle(P(466, 430), radius: 4 * u, fill: rgb("#3a3020"), stroke: none)
  draw.hobby(P(446, 448), P(460, 454), P(470, 446), stroke: (paint: rgb("#5a5038"), thickness: 1pt))
  for i in range(22) {
    let fx = calc.fract(i * 0.6180339 + 0.5)
    let fy = calc.fract(i * 0.7548776 + 0.2)
    draw.circle(P(420 + fx * 60, 390 + fy * 82), radius: (1.2 + 1.8 * fy) * u, fill: rgb("#8a7a58"), stroke: none)
  }
  no(446, 498, "8")

  // ================= 9：躯干残片与小片 =================
  // 大残片（双乳/腹，横斜）
  let f9a = ((338, 560), (356, 544), (388, 540), (410, 548), (432, 544), (452, 556), (450, 576),
    (428, 592), (398, 600), (368, 596), (344, 584))
  draw.line(..f9a.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c8b28c"), stroke: (paint: rgb("#5a5038"), thickness: 0.7pt))
  draw.circle(P(370, 566), radius: 12 * u, fill: rgb("#b89e78"), stroke: (paint: rgb("#5a5038"), thickness: 0.6pt))
  draw.circle(P(414, 568), radius: 12 * u, fill: rgb("#b89e78"), stroke: (paint: rgb("#5a5038"), thickness: 0.6pt))
  draw.hobby(P(390, 556), P(392, 584), P(390, 594), stroke: (paint: rgb("#5a5038"), thickness: 0.9pt))
  // 小残片（右下，竖斜）
  let f9b = ((470, 604), (484, 594), (498, 606), (496, 630), (484, 646), (470, 638), (466, 620))
  draw.line(..f9b.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#bca680"), stroke: (paint: rgb("#5a5038"), thickness: 0.7pt))
  draw.circle(P(482, 616), radius: 4 * u, fill: rgb("#5a5038"), stroke: none)
  no(420, 628, "9")

  // ================= 10：两件细长肢段 =================
  // 10 左（上粗下细，微曲）
  let seg10a = ((686, 492), (700, 486), (714, 496), (720, 530), (714, 580), (706, 630), (698, 668),
    (688, 688), (678, 680), (680, 650), (686, 600), (682, 550), (678, 512))
  draw.line(..seg10a.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c4b088"), stroke: (paint: rgb("#5a5038"), thickness: 0.7pt))
  // 10 右（上宽、腰收）
  let seg10b = ((752, 496), (768, 490), (782, 504), (784, 540), (776, 580), (768, 620), (760, 652),
    (750, 680), (740, 690), (734, 676), (742, 646), (748, 600), (752, 552), (744, 518))
  draw.line(..seg10b.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#d2bc94"), stroke: (paint: rgb("#5a5038"), thickness: 0.7pt))
  // 表面细纹
  for k in range(7) {
    draw.hobby(P(686 + k * 0, 520 + k * 20), P(692, 524 + k * 20), P(698, 520 + k * 20), stroke: (paint: rgb("#9a8660"), thickness: 0.6pt))
    draw.hobby(P(756, 520 + k * 20), P(764, 524 + k * 20), P(774, 520 + k * 20), stroke: (paint: rgb("#9a8660"), thickness: 0.6pt))
  }
  no(730, 708, "10")

  // ================= 11：粗弯肢段（右下，L 形） =================
  let seg11 = ((862, 566), (890, 560), (916, 548), (940, 536), (952, 532), (960, 548), (958, 580),
    (956, 614), (960, 650), (950, 678), (920, 690), (880, 694), (846, 688), (830, 674), (836, 660),
    (866, 654), (900, 650), (918, 640), (922, 616), (914, 592), (894, 580), (870, 578))
  draw.line(..seg11.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#9a8a64"), stroke: (paint: rgb("#4a4024"), thickness: 0.7pt))
  // 表面斑驳（暗绿褐斑）
  for i in range(34) {
    let fx = calc.fract(i * 0.6180339 + 0.2)
    let fy = calc.fract(i * 0.7548776 + 0.5)
    let r = 1.4 + 2.2 * fx
    draw.circle(P(840 + fx * 112, 540 + fy * 148), radius: r * u,
      fill: if calc.even(i) { rgb("#7a6c48") } else { rgb("#5a5234") }, stroke: none)
  }
  no(900, 712, "11")
})
