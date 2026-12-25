// ── 图 6.2 雌性鱼虱（Caligidae，海虱）解剖结构（背面观）─────────────────────
// 原图 1250×1193：中央为虫体解剖图（头部附肢、游泳足、生殖节、卵囊、尾叉等），
// 左侧标注体区划分与附肢序，右侧用引线标注内部器官。坐标沿用原图像素。
#set page(width: 15.1cm, height: 14.439cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1193
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8.5pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -13.839cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────
  let ln(pts, th: 0.9pt, col: black, dash: none) = draw.line(
    ..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: th, dash: dash),
  )
  // Catmull-Rom 样条采样：由控制点生成平滑曲线（手绘控制点，非自动描摹）
  let cr(pts, closed: true, n: 10) = {
    let m = pts.len()
    let out = ()
    let at(i) = if closed { pts.at(calc.rem(i, m)) } else { pts.at(calc.max(0, calc.min(m - 1, i))) }
    let segs = if closed { m } else { m - 1 }
    for i in range(segs) {
      let p0 = at(i - 1); let p1 = at(i); let p2 = at(i + 1); let p3 = at(i + 2)
      for k in range(n) {
        let t = k / n; let t2 = t * t; let t3 = t2 * t
        let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
        let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
        out.push(P(x, y))
      }
    }
    out
  }
  let blob(pts, fill, sc, th, n: 10) = draw.line(
    close: true, fill: fill, stroke: (paint: sc, thickness: th), ..cr(pts, n: n),
  )
  // 指向圆点的引线（原图标注引线统一以实心小圆点收尾）
  let lead(x1, y1, x2, y2, th: 0.75pt) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#1a1a1a"), thickness: th))
    draw.circle(P(x2, y2), radius: 3.2 * u, fill: rgb("#1a1a1a"), stroke: none)
  }
  // 小刚毛
  let seta(x, y, dx, dy, th: 0.6pt, col: "#2a2a20") = draw.line(
    P(x, y), P(x + dx, y + dy), stroke: (paint: rgb(col), thickness: th), line-cap: "round",
  )

  // ── 虫体底色与轮廓（头胸甲—躯干—生殖节—腹部—尾叉）──────────────
  // 整体外轮廓（左右对称控制点，围绕纵轴 x=700 手绘）
  let body = (
    (700, 78), (760, 82), (820, 105), (862, 150), (882, 210), (884, 270), (868, 325),
    (840, 360), (818, 392), (806, 430), (802, 470), (806, 520), (800, 580), (790, 640),
    (772, 675), (752, 695), (742, 720), (752, 760), (742, 795), (720, 815),
    (732, 850), (728, 900), (722, 950), (716, 985), (712, 1000),
    (700, 1000),
    (688, 1000), (684, 985), (678, 950), (672, 900), (668, 850), (680, 815),
    (658, 795), (648, 760), (658, 720), (648, 695), (628, 675), (610, 640),
    (600, 580), (594, 520), (598, 470), (594, 430), (582, 392), (560, 360),
    (532, 325), (516, 270), (518, 210), (538, 150), (580, 105), (640, 82),
  )
  blob(body, rgb("#d9d6c4"), rgb("#4a4a3a"), 1.2pt, n: 10)
  // 头胸甲半透明增亮层（体现背甲中央较亮、边缘较暗的体积感）
  draw.circle(P(700, 235), radius: (128 * u, 132 * u), fill: rgb("#f0eee0"), stroke: none)
  draw.circle(P(700, 235), radius: (118 * u, 120 * u), fill: rgb("#e6e4d4"), stroke: none)
  // 头胸甲与躯干的分界浅沟
  draw.line(..cr(((535, 330), (600, 352), (700, 360), (800, 352), (865, 330)), closed: false), stroke: (paint: rgb("#6a6a58"), thickness: 0.7pt))
  // 后缘轮廓暗线（生殖节后缘）
  draw.line(..cr(((650, 700), (700, 710), (750, 700)), closed: false), stroke: (paint: rgb("#4a4a3a"), thickness: 0.9pt))

  // ── 腹侧内部：纵肌（红色条纹）与消化道 ─────────────────────────
  // 纵肌（右侧长条，自前向后渐细；左侧仅头端一小束）
  blob(((772, 200), (786, 215), (782, 260), (770, 330), (748, 420), (730, 500), (718, 565), (708, 600), (704, 560), (712, 470), (726, 380), (748, 290), (762, 225)), rgb("#b85a4a"), rgb("#7a3028"), 0.7pt)
  // 纵肌纹理（纤维线）
  for j in range(0, 5) {
    draw.line(..cr(((766 + j * 2, 215 + j * 12), (758 + j * 2, 300), (738 + j * 3, 420), (716 + j * 2, 555)), closed: false), stroke: (paint: rgb("#7a3028"), thickness: 0.5pt))
  }
  // 另一侧纵肌束（头部左前）
  blob(((628, 205), (640, 214), (650, 258), (632, 252), (620, 222)), rgb("#b85a4a"), rgb("#7a3028"), 0.6pt)
  // 消化道（中肠盲管）：头端深色管，延伸至腹部
  blob(((692, 165), (704, 160), (716, 175), (718, 230), (712, 300), (704, 320), (696, 300), (688, 230)), rgb("#3a4a52"), rgb("#1a2428"), 0.7pt)
  draw.line(..cr(((700, 320), (702, 420), (700, 520), (696, 620), (692, 720), (688, 800), (684, 880), (682, 960), (684, 995)), closed: false), stroke: (paint: rgb("#4a4a42"), thickness: 1.1pt))
  // 盲管小分支（头端）
  for j in range(0, 4) {
    draw.line(P(700 - 8 + j * 5, 165 + j * 4), P(680 - 6 + j * 5, 190 + j * 6), stroke: (paint: rgb("#3a4a52"), thickness: 0.8pt))
  }

  // ── 卵巢与输卵管（黄色滤泡串、细管）───────────────────────────
  let follicle(cx, cy, r, fill: rgb("#e2bf3e")) = draw.circle(
    P(cx, cy), radius: (r * u, r * u), fill: fill, stroke: (paint: rgb("#8a6a1a"), thickness: 0.6pt),
  )
  // 卵巢：前后两列滤泡
  for (i, p) in ((0, (718, 180)), (1, (724, 208)), (2, (718, 238)), (3, (712, 268)), (4, (716, 300)), (5, (722, 332)), (6, (720, 360)), (7, (708, 392)), (8, (700, 424)), (9, (716, 452)), (10, (712, 480)), (11, (704, 508)), (12, (696, 540))) {
    follicle(p.at(0), p.at(1), 14)
  }
  // 输卵管（向生殖孔汇聚的细管）
  ln(((700, 540), (690, 600), (688, 660)), th: 1.1pt, col: rgb("#c8a62e"))
  ln(((720, 360), (740, 390), (752, 420)), th: 1.0pt, col: rgb("#c8a62e"))
  // 受精囊（深褐色小团）
  for (dx, dy) in ((0, 0), (6, 4), (-4, 8), (5, 12), (-3, 16), (7, 20), (0, 24), (8, 28)) {
    draw.circle(P(710 + dx, 380 + dy), radius: 3.4 * u, fill: rgb("#4a2a20"), stroke: none)
  }

  // ── 眼（头端中央红色小眼）─────────────────────────────────────
  draw.circle(P(700, 102), radius: (17 * u, 11 * u), fill: rgb("#5a2018"), stroke: (paint: rgb("#2a1008"), thickness: 0.8pt))
  draw.circle(P(700, 102), radius: (12 * u, 6 * u), fill: rgb("#9a3a26"), stroke: none)
  draw.circle(P(706, 98), radius: 3 * u, fill: rgb("#f0d8c8"), stroke: none)

  // ── 第一触角 Antennula (A1)：12 节长鞭，带羽状刚毛 ─────────────
  {
    // 沿样条布置的节段（从头部前左侧 (660,110) 伸向 (330,68)）
    let pths = ((660, 112), (610, 104), (560, 98), (510, 92), (460, 86), (410, 80), (365, 72), (330, 64))
    for i in range(0, pths.len() - 1) {
      let a = pths.at(i); let b = pths.at(i + 1)
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#8a7a52"), thickness: 3.4pt), line-cap: "round")
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#3a3222"), thickness: 0.8pt), line-cap: "round")
      // 每节背腹侧的小刚毛
      let mx = (a.at(0) + b.at(0)) / 2; let my = (a.at(1) + b.at(1)) / 2
      seta(mx, my - 3, -4, -13, th: 0.7pt)
      seta(mx + 6, my - 2, 3, -11, th: 0.7pt)
      seta(mx, my + 3, -5, 11, th: 0.7pt)
    }
    // 端部刚毛簇
    for j in range(0, 5) {
      seta(330, 64, -14 - j * 3, -8 + j * 3, th: 0.8pt)
      seta(330, 64, -12 - j * 2, 4 + j * 2, th: 0.8pt)
    }
  }

  // ── 第二触角 Antenna (A2)：短而弯曲、末端具爪 ──────────────────
  {
    draw.line(..cr(((632, 160), (600, 150), (575, 142), (555, 136)), closed: false), stroke: (paint: rgb("#8a7a52"), thickness: 3.0pt))
    draw.line(..cr(((632, 160), (600, 150), (575, 142), (555, 136)), closed: false), stroke: (paint: rgb("#3a3222"), thickness: 0.8pt))
    for j in range(0, 4) { seta(590 - j * 10, 146 - j * 3, -4, -11, th: 0.7pt) }
    seta(555, 136, -10, -8, th: 0.9pt); seta(555, 136, -10, 4, th: 0.9pt)
  }

  // ── 口器附肢（Mandible / Maxillula M1 / Maxilla M2 / Maxilliped）──
  // 均为头胸部腹面的分节小附肢，画成椭圆节片 + 齿/刚毛
  // Mandible（位于 (585,185) 附近）
  {
    blob(((585, 178), (612, 172), (632, 186), (628, 204), (604, 206), (582, 196)), rgb("#c8b884"), rgb("#5a4a2a"), 0.8pt)
    seta(632, 190, 12, -4, th: 0.9pt); seta(630, 198, 13, 4, th: 0.9pt)
  }
  // Maxillula M1（(582,225)）
  {
    blob(((572, 222), (600, 214), (622, 226), (618, 246), (594, 250), (570, 240)), rgb("#c8b884"), rgb("#5a4a2a"), 0.8pt)
    seta(620, 230, 14, -6, th: 0.9pt); seta(620, 240, 14, 4, th: 0.9pt)
    for j in range(0, 3) { seta(590 + j * 8, 248, -2, 10, th: 0.7pt) }
  }
  // Maxilla M2（(590,270)，较大叶片状）
  {
    blob(((580, 262), (612, 250), (640, 262), (640, 284), (610, 296), (582, 286)), rgb("#c0ac74"), rgb("#5a4a2a"), 0.8pt)
    for j in range(0, 4) { seta(638, 266 + j * 6, 13, 2 + j * 2, th: 0.8pt) }
    seta(600, 294, -4, 10, th: 0.7pt)
  }
  // Maxilliped（(570,320)，细长分节、末端带羽状刚毛）
  {
    draw.line(..cr(((585, 308), (560, 318), (530, 330), (505, 340)), closed: false), stroke: (paint: rgb("#a89460"), thickness: 4.0pt))
    draw.line(..cr(((585, 308), (560, 318), (530, 330), (505, 340)), closed: false), stroke: (paint: rgb("#3a3222"), thickness: 0.8pt))
    for j in range(0, 3) {
      draw.line(..cr(((542 - j * 12, 330 - j * 4), (525 - j * 12, 320 - j * 4), (508 - j * 12, 308 - j * 4)), closed: false), stroke: (paint: rgb("#8a7a52"), thickness: 1.0pt))
      for k in range(0, 4) { seta(530 - j * 12 - k * 4, 324 - j * 4 - k * 3, -3, 7, th: 0.6pt) }
    }
  }

  // ── 游泳足 P1–P4（双肢型，密生羽状刚毛）────────────────────────
  let swimleg(cy, s: 1.0) = {
    // 基节
    draw.circle(P(700, cy), radius: (16 * u * s, 10 * u * s), fill: rgb("#b8a878"), stroke: (paint: rgb("#4a3a22"), thickness: 0.8pt))
    for m in (0, 1) {
      let sgn = if m == 0 { -1 } else { 1 }
      // 内肢与外肢（两片桨叶）
      for (k, off) in ((0, -18), (1, -34)) {
        let bx = 700 + sgn * (24 + k * 14) * s
        blob(((bx, cy - 2 * s), (bx + sgn * 24 * s, cy - 14 * s), (bx + sgn * 36 * s, cy + 2 * s), (bx + sgn * 26 * s, cy + 16 * s), (bx + sgn * 8 * s, cy + 10 * s)), rgb("#c8b884"), rgb("#5a4a2a"), 0.8pt)
        for j in range(0, 4) { seta(bx + sgn * (26 + j * 3) * s, cy + 4 * s, sgn * 8 * s, 10 * s + j * 2 * s, th: 0.6pt) }
      }
    }
    // 内侧羽状刚毛
    for j in range(0, 5) { seta(700 - 4 + j * 2, cy + 10 * s, -8 + j * 4, 18 * s, th: 0.6pt) }
  }
  swimleg(418, s: 0.95)
  swimleg(486, s: 0.95)
  swimleg(552, s: 0.9)
  swimleg(608, s: 0.85)
  // P5（生殖节前的小足，细弱）
  {
    draw.line(P(680, 690), P(658, 704), stroke: (paint: rgb("#a89460"), thickness: 2.6pt), line-cap: "round")
    for j in range(0, 4) { seta(660 + j * 2, 704, -8, 11 + j * 2, th: 0.6pt) }
    draw.line(P(720, 690), P(742, 704), stroke: (paint: rgb("#a89460"), thickness: 2.6pt), line-cap: "round")
    for j in range(0, 3) { seta(740 - j * 2, 704, 8, 11 + j * 2, th: 0.6pt) }
  }

  // ── 生殖节（Genital somite）与卵囊（Egg sac）────────────────────
  // 生殖节表面两对生殖孔凹陷
  draw.circle(P(675, 740), radius: (13 * u, 17 * u), fill: rgb("#c8c4b0"), stroke: (paint: rgb("#5a5a4a"), thickness: 0.8pt))
  draw.circle(P(728, 740), radius: (13 * u, 17 * u), fill: rgb("#c8c4b0"), stroke: (paint: rgb("#5a5a4a"), thickness: 0.8pt))
  // 卵囊：半透明囊泡内含 8 枚卵
  // 囊膜（半透明外膜，先画在底层）
  draw.circle(P(822, 806), radius: (100 * u, 104 * u), fill: rgb("#e8e0c8"), stroke: (paint: rgb("#5a5a48"), thickness: 0.9pt, dash: (4pt, 3pt)))
  let egg(cx, cy, r, fill: rgb("#ead98c")) = {
    draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: (paint: rgb("#5a5a48"), thickness: 0.9pt, dash: (2.4pt, 1.8pt)))
  }
  for (p, r, f) in (((804, 742), 27, rgb("#d8c878")), ((848, 762), 27, rgb("#ead98c")), ((790, 800), 27, rgb("#ead98c")), ((832, 804), 28, rgb("#d8c878")), ((870, 822), 25, rgb("#ead98c")), ((784, 854), 26, rgb("#d8c878")), ((824, 862), 29, rgb("#ead98c")), ((862, 868), 24, rgb("#d8c878"))) {
    egg(p.at(0), p.at(1), r, fill: f)
  }

  // ── 腹部（Urosome）：分节 + 尾叉 + 尾刚毛 ──────────────────────
  // 腹部节片（4 节，逐节变窄），在原轮廓上手绘横向分节线
  for yy in (835, 875, 915, 952) {
    let hw = if yy < 900 { 28 } else { 22 }
    draw.line(..cr(((700 - hw, yy), (700, yy + 4), (700 + hw, yy)), closed: false), stroke: (paint: rgb("#5a5a48"), thickness: 0.8pt))
    // 节片表面暗影
    draw.circle(P(700, yy - 14), radius: (hw * 0.9 * u, 10 * u), fill: rgb("#00000012"), stroke: none)
  }
  // 肛节（Anal somite，腹部末端）
  blob(((682, 978), (700, 972), (718, 978), (724, 1000), (718, 1022), (700, 1028), (682, 1022), (676, 1000)), rgb("#c8c2ac"), rgb("#4a4a3a"), 0.9pt)
  draw.line(P(694, 1004), P(700, 1012), P(706, 1004), stroke: (paint: rgb("#3a3a2a"), thickness: 0.9pt))
  // 尾叉（Caudal ramus，左右各一，细长）
  blob(((672, 1018), (686, 1010), (698, 1020), (700, 1080), (696, 1118), (686, 1120), (676, 1080)), rgb("#c8c2ac"), rgb("#4a4a3a"), 0.9pt)
  blob(((728, 1018), (714, 1010), (702, 1020), (700, 1080), (704, 1118), (714, 1120), (724, 1080)), rgb("#c8c2ac"), rgb("#4a4a3a"), 0.9pt)
  // 尾叉刚毛（4 根羽状长刚毛，左右对称）
  for side in (0, 1) {
    let sgn = if side == 0 { -1 } else { 1 }
    let bx = 700 + sgn * 10
    for (j, ang) in ((0, 0.55), (1, 0.28), (2, -0.02), (3, -0.3)) {
      let ex = bx + sgn * (16 + 46 * calc.sin(ang * 2)) ; let ey = 1120 + 78 * calc.cos(ang * 2)
      draw.line(P(bx, 1118), P(ex, ey), stroke: (paint: rgb("#2a2a20"), thickness: 1.0pt), line-cap: "round")
      // 羽状小枝
      for k in range(2, 13) {
        let t = k / 13
        let px = bx + (ex - bx) * t; let py = 1118 + (ey - 1118) * t
        seta(px, py, sgn * 7, 5, th: 0.6pt)
        seta(px, py, sgn * 7, -1, th: 0.6pt)
      }
    }
  }

  // ── 左侧体区划分（竖排文字 + 括号/虚线）────────────────────────
  // 括号实线（带端横线）
  let vbr(y0, y1, x: 58, cap: 12) = {
    ln(((x, y0), (x, y1)), th: 1.2pt)
    ln(((x - cap, y0), (x + cap, y0)), th: 1.2pt)
    ln(((x - cap, y1), (x + cap, y1)), th: 1.2pt)
  }
  // Cephalosome（头胸区）
  vbr(86, 384, x: 58)
  T(28, 235, [头胸区], size: 10.5pt, weight: "bold", ang: -90deg)
  // Metasome（躯干区）
  vbr(400, 690, x: 58)
  T(28, 545, [躯干区], size: 10.5pt, weight: "bold", ang: -90deg)
  // Urosome（腹区）
  vbr(718, 985, x: 58)
  T(28, 852, [腹区], size: 10.5pt, weight: "bold", ang: -90deg)
  // 两段虚线（口器附肢范围、游泳足范围）
  ln(((160, 118), (160, 355)), th: 1.0pt, dash: (3pt, 2.5pt))
  ln(((146, 118), (174, 118)), th: 1.0pt)
  ln(((146, 355), (174, 355)), th: 1.0pt)
  T(108, 236, [口器附肢], size: 9.5pt, weight: "bold", ang: -90deg)
  ln(((160, 400), (160, 688)), th: 1.0pt, dash: (3pt, 2.5pt))
  ln(((146, 400), (174, 400)), th: 1.0pt)
  ln(((146, 688), (174, 688)), th: 1.0pt)
  T(108, 543, [游泳足（胸足）], size: 9.5pt, weight: "bold", ang: -90deg)

  // ── 左侧标注（文字 + 引线）────────────────────────────────────
  T(4, 17, [第一触角（A1）], size: 10.5pt, anchor: "start")
  lead(212, 30, 322, 62)
  T(232, 155, [第二触角（A2）], size: 10.5pt, anchor: "start")
  lead(442, 155, 540, 140)
  T(300, 220, [大颚], size: 10.5pt, anchor: "start")
  lead(408, 226, 602, 196)
  T(250, 265, [小颚（M1）], size: 10.5pt, anchor: "start")
  lead(430, 272, 594, 248)
  T(236, 305, [第二小颚（M2）], size: 10.5pt, anchor: "start")
  lead(494, 308, 600, 292)
  T(190, 363, [颚足], size: 10.5pt, anchor: "start")
  lead(348, 364, 516, 340)
  T(546, 412, [P1], size: 10.5pt, weight: "bold")
  T(546, 470, [P2], size: 10.5pt, weight: "bold")
  T(546, 540, [P3], size: 10.5pt, weight: "bold")
  T(546, 600, [P4], size: 10.5pt, weight: "bold")
  T(546, 694, [P5], size: 10.5pt, weight: "bold")
  T(546, 740, [P6], size: 10.5pt, weight: "bold")
  T(292, 764, [生殖节], size: 10.5pt, anchor: "start")
  lead(466, 766, 640, 736)
  T(328, 916, [肛节], size: 10.5pt, anchor: "start")
  lead(506, 922, 678, 1002)
  T(312, 982, [尾叉], size: 10.5pt, anchor: "start")
  lead(490, 986, 680, 1080)
  T(262, 1092, [尾刚毛], size: 10.5pt, anchor: "start")
  lead(448, 1088, 640, 1120)

  // ── 右侧标注（文字 + 引线）────────────────────────────────────
  T(862, 55, [眼], size: 10.5pt, anchor: "start")
  lead(858, 55, 730, 100)
  T(1230, 221, [纵肌], size: 10.5pt, anchor: "east")
  lead(1224, 222, 786, 330)
  T(1032, 300, [卵巢], size: 10.5pt, anchor: "start")
  lead(1100, 316, 724, 340)
  T(1094, 360, [子宫], size: 10.5pt, anchor: "start")
  lead(1160, 374, 746, 420)
  T(1086, 586, [受精囊], size: 10.5pt, anchor: "start")
  lead(1082, 594, 714, 382)
  T(1004, 918, [卵囊], size: 10.5pt, anchor: "start")
  lead(1058, 926, 828, 824)
  T(866, 1004, [肠], size: 10.5pt, anchor: "start")
  lead(914, 1012, 706, 962)
})
