// ============================================================
// 图 4.14 银壳怀表表盘（照片矢量示意）
// 原图：figures/fig-4.14.jpg（1229×1384 px）
// 银色表壳与表耳、蓝钢指针、罗马时标、阿拉伯分钟数、中央内圈
// 以及上下左右四组花卉卷草雕纹（以矢量曲线近似）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1229
#let PH = 1384
#let W = 11.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let S(col, t) = (paint: col, thickness: t)

// 表盘中心与半径参数
#let cx = 617
#let cy = 842
#let R0 = 546

// 由时钟方位角（自 12 点顺时针）与半径求像素坐标
#let clockpt(ang, r) = {
  let a = ang - 90deg
  (cx + r * calc.cos(a), cy + r * calc.sin(a))
}
// 绘制指向某角度的短线（刻度）
#let tick(ang, r1, r2, col, t) = {
  let a = clockpt(ang, r1)
  let b = clockpt(ang, r2)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: S(col, t))
}
// 文字放到圆上并按切线方向旋转
#let roundtext(ang, r, body, size: 12pt, fill: rgb("#1e1e1e"), weight: "regular") = {
  let p = clockpt(ang, r)
  draw.content(P(p.at(0), p.at(1)), anchor: "center",
    rotate(ang, reflow: true, text(size: size, fill: fill, weight: weight, body)))
}

// 卷草花卉纹样：以 (mx,my) 为中心、ang 为朝向（0=向上），s 为缩放
#let flourish(mx, my, ang: 0deg, s: 1.0) = {
  let rot(dx, dy) = {
    let a = ang
    (mx + s * (dx * calc.cos(a) - dy * calc.sin(a)), my + s * (dx * calc.sin(a) + dy * calc.cos(a)))
  }
  let g = rgb("#6e6e6e")
  // 中轴主卷草
  let main = ((0, 0), (0, -28), (0, -58), (6, -88), (0, -112), (-10, -128), (-24, -122), (-30, -102),
    (-24, -86), (-6, -86), (6, -102), (10, -128), (2, -150), (-14, -162), (-32, -154), (-38, -134))
  draw.catmull(..main.map(p => { let q = rot(p.at(0), p.at(1)); P(q.at(0), q.at(1)) }), stroke: S(g, 1.8pt))
  // 左右对称副卷
  for sgn in (-1, 1) {
    let side = ((sgn * 26, 4), (sgn * 54, -12), (sgn * 74, -38), (sgn * 68, -66), (sgn * 48, -72),
      (sgn * 36, -54), (sgn * 44, -38), (sgn * 58, -42))
    draw.catmull(..side.map(p => { let q = rot(p.at(0), p.at(1)); P(q.at(0), q.at(1)) }), stroke: S(g, 1.6pt))
    let side2 = ((sgn * 18, -118), (sgn * 44, -134), (sgn * 70, -160), (sgn * 86, -146), (sgn * 72, -124),
      (sgn * 56, -128), (sgn * 60, -146), (sgn * 74, -150))
    draw.catmull(..side2.map(p => { let q = rot(p.at(0), p.at(1)); P(q.at(0), q.at(1)) }), stroke: S(g, 1.5pt))
    // 叶片与小花点
    for (lx, ly) in ((sgn * 34, -30), (sgn * 52, -18), (sgn * 62, -100), (sgn * 46, -150), (sgn * 16, -62)) {
      let q = rot(lx, ly)
      let q2 = rot(lx + sgn * 10, ly - 6)
      draw.line(P(q.at(0), q.at(1)), P(q2.at(0), q2.at(1)), stroke: S(g, 1.4pt))
    }
  }
  // 花蕊小圆与卷心
  for (dx, dy) in ((0, -46), (0, -70), (-22, -92), (22, -92), (0, 20)) {
    let q = rot(dx, dy)
    draw.circle(P(q.at(0), q.at(1)), radius: 5 * s * u, fill: none, stroke: S(g, 1.2pt))
  }
  let q = rot(0, 8)
  draw.circle(P(q.at(0), q.at(1)), radius: 3.2 * s * u, fill: g, stroke: none)
}

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 表耳（顶部大环）与表冠 =================
  // 大表环：厚银环（外深内亮形成金属倒角）
  let bow = ((506, 262), (490, 185), (496, 110), (528, 62), (582, 40), (646, 40), (700, 66),
    (722, 120), (718, 188), (704, 262))
  draw.catmull(..bow.map(q => P(q.at(0), q.at(1))), stroke: S(rgb("#8a8a8a"), 19pt))
  draw.catmull(..bow.map(q => P(q.at(0), q.at(1))), stroke: S(rgb("#dedede"), 13pt))
  draw.catmull(..bow.map(q => P(q.at(0), q.at(1))), stroke: S(rgb("#f4f4f4"), 4pt))
  // 表耳两肩（连接表环与表冠）
  draw.line(P(498, 268), P(506, 218), P(536, 212), P(548, 250), P(518, 282),
    fill: rgb("#c8c8c8"), stroke: S(rgb("#4a4a4a"), 2pt), close: true)
  draw.line(P(676, 268), P(670, 218), P(640, 212), P(628, 250), P(658, 282),
    fill: rgb("#b4b4b4"), stroke: S(rgb("#4a4a4a"), 2pt), close: true)
  // 表冠（上弦钮）
  draw.line(P(494, 205), P(638, 205), P(648, 232), P(646, 262), P(490, 262), P(486, 230),
    fill: rgb("#d0d0d0"), stroke: S(rgb("#4a4a4a"), 2pt), close: true)
  draw.line(P(502, 216), P(636, 216), stroke: S(rgb("#f4f4f4"), 4pt))
  draw.line(P(496, 250), P(642, 250), stroke: S(rgb("#8a8a8a"), 3pt))
  // 表冠下方柄颈
  draw.line(P(566, 262), P(652, 262), P(650, 300), P(568, 300), fill: rgb("#c4c4c4"), stroke: S(rgb("#4a4a4a"), 2pt), close: true)
  draw.line(P(578, 270), P(640, 270), stroke: S(rgb("#ededed"), 3pt))

  // ================= 表壳同心环 =================
  draw.circle(P(cx, cy), radius: R0 * u, fill: rgb("#cfcfcf"), stroke: S(rgb("#5a5a5a"), 2.5pt))
  draw.circle(P(cx, cy), radius: (R0 - 10) * u, fill: rgb("#e4e4e4"), stroke: S(rgb("#8a8a8a"), 1.5pt))
  draw.circle(P(cx, cy), radius: (R0 - 26) * u, fill: rgb("#d6d6d6"), stroke: S(rgb("#6a6a6a"), 2.5pt))
  draw.circle(P(cx, cy), radius: (R0 - 38) * u, fill: rgb("#efefef"), stroke: S(rgb("#9a9a9a"), 1.2pt))
  draw.circle(P(cx, cy), radius: (R0 - 60) * u, fill: rgb("#dcdcdc"), stroke: S(rgb("#565656"), 2.5pt))
  // 表盘（白）
  draw.circle(P(cx, cy), radius: (R0 - 80) * u, fill: rgb("#f4f3f0"), stroke: S(rgb("#8c8a84"), 1.5pt))
  // 表壳左侧滑动按钮（凸出件）
  draw.line(P(96, 520), P(140, 500), P(160, 560), P(160, 1050), P(140, 1130), P(96, 1110), P(112, 990),
    P(122, 880), P(112, 760),
    fill: rgb("#c9c9c9"), stroke: S(rgb("#4a4a4a"), 2pt), close: true)
  draw.line(P(118, 560), P(138, 545), P(138, 1070), P(116, 1075), stroke: S(rgb("#ececec"), 3pt))
  // 右侧表壳小螺丝
  draw.circle(P(1128, 842), radius: 12 * u, fill: rgb("#9a9a9a"), stroke: S(rgb("#555555"), 1.5pt))
  draw.line(P(1122, 842), P(1134, 842), stroke: S(rgb("#4a4a4a"), 1.5pt))

  // ================= 表盘装饰：四组卷草纹 =================
  flourish(617, 505, ang: 0deg, s: 1.28)      // 顶部（60 上方）
  flourish(617, 1195, ang: 180deg, s: 1.28)    // 底部（30 下方）
  flourish(282, 860, ang: -90deg, s: 1.22)      // 左侧
  flourish(962, 850, ang: 90deg, s: 1.22)       // 右侧
  // 对角小枝（四角点缀）
  for (mx, my, ang) in ((430, 560, -35deg), (810, 560, 35deg), (430, 1130, -145deg), (810, 1130, 145deg)) {
    let g = rgb("#777777")
    for k in range(3) {
      let a = ang + (k - 1) * 18deg
      let p0 = (mx, my)
      let p1 = (mx + 30 * calc.sin(a), my - 30 * calc.cos(a))
      let p2 = (mx + 48 * calc.sin(a + 20deg), my - 48 * calc.cos(a + 20deg))
      draw.catmull(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: S(g, 1.3pt))
      draw.circle(P(p2.at(0), p2.at(1)), radius: 3.5 * u, fill: none, stroke: S(g, 1pt))
    }
  }

  // ================= 分钟刻度环与阿拉伯数字 =================
  // 外刻度圈
  draw.circle(P(cx, cy), radius: 300 * u, fill: none, stroke: S(rgb("#333333"), 1.4pt))
  draw.circle(P(cx, cy), radius: 252 * u, fill: none, stroke: S(rgb("#333333"), 1.4pt))
  // 60 格刻度（每 6°，每 5 格加长）
  for k in range(60) {
    let ang = k * 6deg
    tick(ang, 254, if calc.rem(k, 5) == 0 { 298 } else { 290 }, rgb("#2a2a2a"), if calc.rem(k, 5) == 0 { 1.8pt } else { 0.8pt })
  }
  // 阿拉伯分钟数：5,10,...,60（位于 r=292）
  for k in range(12) {
    // k=0 对应 60（正上方），k=1..11 对应 5..55
    let n = if k == 0 { 60 } else { k * 5 }
    let ang = k * 30deg
    roundtext(ang, 318, [#n], size: 14pt, fill: rgb("#2a2a2a"))
  }

  // ================= 罗马时标 =================
  let romans = ("XII", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X", "XI")
  for (i, s) in romans.enumerate() {
    let ang = i * 30deg
    // 粗体衬线罗马数字，沿切线旋转
    roundtext(ang, 208, [#s], size: 19pt, fill: rgb("#252525"), weight: "bold")
  }
  // 中央内圈
  draw.circle(P(cx, cy), radius: 172 * u, fill: none, stroke: S(rgb("#333333"), 1.5pt))
  // 中心到内圈的细线（6 点方向小秒针/装饰线）
  draw.line(P(cx, cy), P(cx, cy + 172), stroke: S(rgb("#555555"), 1.2pt))
  draw.circle(P(cx, cy + 168), radius: 6 * u, fill: rgb("#777777"), stroke: none)

  // ================= 蓝钢指针 =================
  let handc = rgb("#2b3f6b")
  // 左上长针（指向约 50 分/10 点，伸至分钟环内）
  draw.line(P(cx, cy), P(386, 700), stroke: S(handc, 2.6pt))
  draw.line(P(392, 706), P(386, 700), P(378, 712), stroke: S(handc, 2.2pt))
  // 右上短针（带鸢尾花/蕨叶形针尖，指向约 2 点）
  draw.line(P(cx, cy), P(720, 736), stroke: S(handc, 3.2pt))
  // 针尖花饰（三片叶状 + 卷须）
  draw.line(P(716, 732), P(742, 712), P(758, 718), P(740, 726), P(720, 742),
    fill: handc, stroke: none, close: true)
  draw.circle(P(744, 716), radius: 6 * u, fill: handc, stroke: none)
  draw.catmull(P(738, 724), P(752, 742), P(766, 748), stroke: S(handc, 2pt))
  draw.circle(P(766, 748), radius: 5 * u, fill: none, stroke: S(handc, 1.6pt))
  // 中心轴帽
  draw.circle(P(cx, cy), radius: 26 * u, fill: handc, stroke: S(rgb("#1a2745"), 2pt))
  draw.circle(P(cx, cy), radius: 13 * u, fill: rgb("#0f1830"), stroke: none)
  draw.circle(P(cx, cy), radius: 5 * u, fill: rgb("#4a5f92"), stroke: none)
})
