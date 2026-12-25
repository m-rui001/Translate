// =====================================================================
// 图 7.11 —— 年龄与放射敏感性相互作用的机制（DNA 修复受损、端粒
// 磨损、氧化应激、表观遗传改变 4 列对照 Young cell / Aged cell）
// 原图：fig_7.11.png（1247×598 px）
// 纯 CeTZ 手绘：4 列灰色标题框、上下年轻/年老细胞（紫/粉）、
// 橙色辐射闪电、DNA/端粒/ROS/表观遗传示意及底部条目。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 598
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.93pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 4.93pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let purple = rgb("#7a3a7a")
#let cellblue = rgb("#9a8ac8")
#let cellpink = rgb("#d08ab8")

// 细胞（圆润不规则）
#let cell(cx, cy, r, fill) = {
  let pts = ()
  for i in range(32) {
    let a = i / 32 * 360deg
    let rr = r * (1 + 0.05 * calc.sin(5 * a))
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: fill.darken(15%))
  draw.circle(P(cx + r * 0.1, cy + r * 0.12), radius: r * 0.36 * u, fill: fill.darken(30%), stroke: none)
}

// 橙色辐射闪电
#let bolt(cx, cy, s: 1) = {
  draw.line(P(cx, cy - 22 * s), P(cx - 12 * s, cy + 4 * s), P(cx, cy + 4 * s), P(cx - 8 * s, cy + 28 * s), P(cx + 12 * s, cy - 4 * s), P(cx + 2 * s, cy - 4 * s), P(cx + 10 * s, cy - 22 * s), close: true, fill: rgb("#f2a04a"), stroke: rgb("#d97a2a"))
}

// 标题灰框
#let header(x1, x2, title) = {
  draw.rect(P(x1, 10), P(x2, 62), fill: rgb("#f2f2f2"), stroke: (paint: rgb("#c8c8c8"), thickness: 1.4pt))
  T((x1 + x2) / 2, 36, title, size: 6.38pt, fill: rgb("#444444"))
}

// 小 DNA 双链
#let dna(x, y, w, broken: false) = {
  for k in range(2) {
    let ph = if k == 0 { 0deg } else { 180deg }
    let pts = ()
    for i in range(14) {
      let t = i / 13
      pts.push(P(x + w * t, y + 4 * calc.sin(t * 360deg + ph)))
    }
    draw.line(..pts, stroke: (paint: if k == 0 { rgb("#b84a9a") } else { rgb("#3a5ab5") }, thickness: 1.8pt))
  }
  if broken {
    for (dx, dy) in ((w * 0.6, -6), (w * 0.68, 4), (w * 0.75, -2), (w * 0.8, 6)) {
      draw.circle(P(x + dx, y + dy), radius: 2.4 * u, fill: rgb("#e04a4a"), stroke: none)
    }
  }
}

// 底部青绿色条目
#let bullets(x, y1, items) = {
  let yy = y1
  for s in items {
    draw.circle(P(x, yy), radius: 3 * u, fill: purple, stroke: none)
    T(x + 12, yy, s, size: 5.51pt, fill: purple, anchor: "west")
    yy += 22
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  T(624, 2, [*年龄与放射敏感性相互作用的机制*], size: 6.38pt)

  // 列分隔虚线
  for x in (312, 622, 932) {
    for j in range(22) {
      draw.line(P(x, 70 + j * 24), P(x, 82 + j * 24), stroke: (paint: rgb("#999999"), thickness: 1.2pt))
    }
  }

  // ================= 第 1 列：DNA 修复受损 =================
  header(66, 254, [DNA 损伤修复受损])
  // Young cell
  T(56, 122, [年轻细胞], size: 5.8pt, fill: rgb("#5a3a9a"), anchor: "west")
  cell(98, 192, 48, cellblue)
  bolt(68, 174, s: 0.9)
  // 放大圆 DNA
  draw.circle(P(200, 134), radius: 56 * u, fill: white, stroke: (paint: rgb("#3a5ab5"), thickness: 1.6pt))
  dna(160, 120, 62, broken: true)
  dna(158, 148, 64, broken: false)
  draw.line(P(178, 134), P(196, 134), stroke: (paint: rgb("#3a5ab5"), thickness: 1.4pt))
  // Aged cell
  T(50, 352, [年老细胞], size: 5.8pt, fill: rgb("#9a3a5a"), anchor: "west")
  cell(88, 420, 52, cellpink)
  bolt(58, 402, s: 0.9)
  draw.circle(P(200, 376), radius: 56 * u, fill: white, stroke: (paint: rgb("#3a5ab5"), thickness: 1.6pt))
  dna(160, 362, 62, broken: true)
  dna(158, 392, 64, broken: true)
  bullets(52, 520, ("DDR 动力学延迟", "修复受损"))

  // ================= 第 2 列：端粒磨损 =================
  header(346, 590, [端粒磨损])
  T(326, 122, [年轻细胞], size: 5.8pt, fill: rgb("#5a3a9a"), anchor: "west")
  cell(360, 192, 48, cellblue)
  bolt(334, 174, s: 0.9)
  // 染色体（长，端粒红）
  draw.line(P(500, 100), P(500, 196), stroke: (paint: rgb("#5a3a9a"), thickness: 10pt, cap: "round"))
  draw.line(P(490, 148), P(510, 148), stroke: (paint: rgb("#5a3a9a"), thickness: 8pt))
  draw.circle(P(500, 102), radius: 7 * u, fill: rgb("#e04a4a"), stroke: none)
  draw.circle(P(500, 194), radius: 7 * u, fill: rgb("#e04a4a"), stroke: none)
  // 弧箭头
  draw.arc(P(560, 120), start: 300deg, stop: 20deg, radius: 40 * u, stroke: (paint: rgb("#2a4a9a"), thickness: 4pt))
  // 中间标签
  let lab = ()
  for i in range(24) {
    let a = i / 24 * 360deg
    lab.push(P(520, 300 + 58 * calc.sin(a)))
  }
  draw.line(..lab, stroke: (paint: rgb("#2a4a9a"), thickness: 1.6pt))
  T(520, 286, [基因组], size: 6.96pt, fill: rgb("#2a4a9a"), weight: "bold")
  T(520, 308, [不稳定], size: 6.96pt, fill: rgb("#2a4a9a"), weight: "bold")
  // Aged cell
  T(320, 352, [年老细胞], size: 5.8pt, fill: rgb("#9a3a5a"), anchor: "west")
  cell(354, 420, 52, cellpink)
  bolt(328, 402, s: 0.9)
  // 较短染色体，端粒更少
  draw.line(P(500, 368), P(500, 438), stroke: (paint: rgb("#5a3a9a"), thickness: 9pt, cap: "round"))
  draw.line(P(492, 404), P(508, 404), stroke: (paint: rgb("#5a3a9a"), thickness: 7pt))
  draw.circle(P(500, 370), radius: 6 * u, fill: rgb("#e04a4a"), stroke: none)
  draw.circle(P(500, 436), radius: 6 * u, fill: rgb("#e04a4a"), stroke: none)
  T(512, 480, [端粒随年龄], size: 4.93pt, style: "italic")
  T(512, 498, [缩短], size: 4.93pt, style: "italic")
  // 三条上升弧箭头
  for k in range(3) {
    draw.arc(P(560 + k * 12, 454 - k * 16), start: 300deg, stop: 20deg, radius: 34 * u, stroke: (paint: rgb("#2a4a9a"), thickness: 3.4pt))
  }
  bullets(326, 520, ("端粒完整性丧失", "基因组不稳定", "致癌过程"))

  // ================= 第 3 列：氧化应激 =================
  header(656, 900, [氧化应激])
  T(636, 122, [年轻细胞], size: 5.8pt, fill: rgb("#5a3a9a"), anchor: "west")
  cell(680, 192, 48, cellblue)
  bolt(654, 174, s: 0.9)
  // 抗氧化物黄球
  for (dx, dy) in ((-20, -16), (10, -22), (-8, 6), (20, 2)) {
    draw.circle(P(680 + dx, 192 + dy), radius: 8 * u, fill: rgb("#f2d24a"), stroke: rgb("#c9a02a"))
  }
  // 弧箭头指向右侧产物
  draw.arc(P(772, 150), start: 20deg, stop: 160deg, radius: 30 * u, stroke: (paint: rgb("#2a4a9a"), thickness: 4pt))
  cell(850, 198, 48, cellblue)
  // ROS 青色球
  for (dx, dy) in ((-20, -14), (10, -22), (-8, 10), (18, 6), (0, -2)) {
    draw.circle(P(850 + dx, 198 + dy), radius: 8 * u, fill: rgb("#2a9ab5"), stroke: rgb("#1a6a85"))
  }
  // 图例
  draw.circle(P(646, 282), radius: 9 * u, fill: rgb("#f2d24a"), stroke: rgb("#c9a02a"))
  T(662, 282, [抗氧化防御], size: 5.22pt, anchor: "west")
  draw.circle(P(646, 308), radius: 9 * u, fill: rgb("#2a9ab5"), stroke: rgb("#1a6a85"))
  T(662, 308, [ROS], size: 5.22pt, anchor: "west")
  // Aged cell
  T(638, 352, [年老细胞], size: 5.8pt, fill: rgb("#9a3a5a"), anchor: "west")
  cell(684, 420, 52, cellpink)
  bolt(658, 402, s: 0.9)
  for (dx, dy) in ((-22, -12), (4, -24), (-4, 8), (22, 4), (10, 22), (-16, 20)) {
    draw.circle(P(684 + dx, 420 + dy), radius: 8 * u, fill: rgb("#2a9ab5"), stroke: rgb("#1a6a85"))
  }
  draw.arc(P(772, 378), start: 20deg, stop: 160deg, radius: 30 * u, stroke: (paint: rgb("#2a4a9a"), thickness: 4pt))
  cell(850, 426, 48, cellpink)
  for (dx, dy) in ((-24, -16), (-6, -22), (14, -18), (-18, 6), (0, 2), (20, 8), (-6, 20), (14, 26), (30, -8), (-28, 24)) {
    draw.circle(P(850 + dx, 426 + dy), radius: 8 * u, fill: rgb("#2a9ab5"), stroke: rgb("#1a6a85"))
  }
  bullets(636, 520, ("ROS 生成增多", "抗氧化系统受损", "放射敏感性增高"))

  // ================= 第 4 列：表观遗传改变 =================
  header(956, 1210, [表观遗传改变])
  T(946, 122, [年轻细胞], size: 5.8pt, fill: rgb("#5a3a9a"), anchor: "west")
  cell(990, 192, 48, cellblue)
  bolt(964, 174, s: 0.9)
  draw.arc(P(1080, 150), start: 20deg, stop: 160deg, radius: 30 * u, stroke: (paint: rgb("#2a4a9a"), thickness: 4pt))
  // 核小体链（上：DNA 高甲基化）
  draw.line(P(1040, 196), P(1200, 206), stroke: (paint: rgb("#3a5ab5"), thickness: 3pt))
  for k in range(4) {
    draw.circle(P(1056 + k * 38, 184 + k * 3), radius: 11 * u, fill: rgb("#c9a0c9"), stroke: rgb("#7a3a7a"))
  }
  T(1140, 166, [DNA], size: 4.64pt, style: "italic")
  T(1140, 178, [高甲基化], size: 4.64pt, style: "italic")
  // 核小体链（中：DNA 低甲基化）
  draw.line(P(1040, 258), P(1200, 268), stroke: (paint: rgb("#3a5ab5"), thickness: 3pt))
  for k in range(4) {
    draw.circle(P(1056 + k * 38, 250 + k * 3), radius: 11 * u, fill: rgb("#8ac8c8"), stroke: rgb("#3a8a8a"))
  }
  T(1140, 286, [DNA], size: 4.64pt, style: "italic")
  T(1140, 298, [低甲基化], size: 4.64pt, style: "italic")
  T(1140, 316, [其他表观], size: 4.64pt, style: "italic")
  T(1140, 328, [遗传改变], size: 4.64pt, style: "italic")
  // Aged cell
  T(950, 352, [年老细胞], size: 5.8pt, fill: rgb("#9a3a5a"), anchor: "west")
  cell(990, 420, 52, cellpink)
  bolt(964, 402, s: 0.9)
  // 三条上升弧箭头
  for k in range(3) {
    draw.arc(P(1080 + k * 14, 454 - k * 18), start: 300deg, stop: 20deg, radius: 34 * u, stroke: (paint: rgb("#2a4a9a"), thickness: 3.4pt))
  }
  bullets(950, 520, ("表观遗传改变累积", "放射敏感性增高"))
})
