// ============================================================
// CeTZ 重绘的关键声学示意图（中文标注；与原文页面图对照核验）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let soft = rgb("#555555")
#let sea = rgb("#1f6f8b")
#let sea-fill = rgb("#e3f1f6")
#let bed-fill = rgb("#d9cbb5")
#let acc = rgb("#b4532a")

// ---------- 图 1.1：水粒子的交替压缩与稀疏及压力波 ----------
#let fig-cetz-1-1() = canvas(length: 0.92cm, {
  import draw: *
  // 上：水粒子分布（压缩区密、稀疏区疏）
  let ys = (5.25, 5.70, 6.15)
  for yy in ys {
    for k in range(0, 48) {
      let x = 0.7 + k * 0.285
      let phase = x - 0.7
      let disp = 0.10 * calc.sin(phase * 1.9)
      circle((x + disp, yy), radius: 0.055, fill: sea.darken(15%), stroke: none)
    }
  }
  content((0.3, 6.55), text(size: 8.5pt, fill: soft, {align(left)[水粒子分布]}))
  // 标注压缩与稀疏区
  line((2.75, 4.62), (2.75, 5.00), stroke: (paint: acc, thickness: 0.7pt), mark: (end: (symbol: ">", fill: acc)))
  content((1.85, 4.35), text(size: 8pt, fill: acc, {align(center)[压缩区（声压高）]}))
  line((4.45, 4.62), (4.45, 5.00), stroke: (paint: sea, thickness: 0.7pt), mark: (end: (symbol: ">", fill: sea)))
  content((5.65, 4.35), text(size: 8pt, fill: sea, {align(center)[稀疏区（声压低）]}))
  // 下：压力波形
  let pts = range(0, 121).map(j => {
    let x = 0.7 + j * 0.118
    (x, 2.35 + 0.95 * calc.sin((x - 0.7) * 1.9))
  })
  line(..pts, stroke: (paint: sea.darken(20%), thickness: 1.3pt))
  // 坐标轴
  line((0.7, 2.35), (14.6, 2.35), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((0.7, 0.95), (0.7, 3.75), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((14.3, 1.95), text(size: 9pt, {$x$}))
  content((1.15, 3.65), text(size: 9pt, {$p$}))
  // 波峰/波谷参考线
  line((2.35, 0.95), (2.35, 3.35), stroke: (paint: luma(150), thickness: 0.6pt, dash: "dashed"))
  line((4.00, 0.95), (4.00, 3.35), stroke: (paint: luma(150), thickness: 0.6pt, dash: "dashed"))
  content((2.35, 0.72), text(size: 8pt, {align(center)[高压]}))
  content((4.00, 0.72), text(size: 8pt, {align(center)[低压]}))
  // 波长标注
  line((5.60, 3.62), (8.90, 3.62), stroke: 0.7pt + ink, mark: (both: (symbol: ">", fill: ink)))
  content((7.25, 3.92), text(size: 8.5pt, {align(center)[波长 $lambda$]}))
  content((11.2, 0.55), text(size: 8pt, fill: soft, {align(center)[压力波随距离交替起伏；\ 一个完整周期对应一个波长]}))
})

// ---------- 图 1.2：Pekeris 波导示意 ----------
#let fig-cetz-1-2() = canvas(length: 0.92cm, {
  import draw: *
  // 海水层与海底
  rect((0.6, 1.15), (11.4, 5.65), fill: sea-fill, stroke: none)
  rect((0.6, -0.95), (11.4, 1.15), fill: bed-fill, stroke: none)
  // 海面（略带波纹）
  let surf = range(0, 61).map(j => {
    let x = 0.6 + j * 0.18
    (x, 5.65 + 0.04 * calc.sin(j * 0.8))
  })
  line(..surf, stroke: (paint: sea.darken(25%), thickness: 1.4pt))
  line((0.6, 1.15), (11.4, 1.15), stroke: (paint: luma(90), thickness: 1.0pt))
  line((0.6, -0.95), (11.4, -0.95), stroke: 0.7pt + luma(110))
  line((0.6, -0.95), (0.6, 5.65), stroke: 0.7pt + luma(110))
  line((11.4, -0.95), (11.4, 5.65), stroke: 0.7pt + luma(110))
  // 密度/声速标注
  content((6.0, 4.75), text(size: 8.5pt, fill: sea.darken(35%), {align(center)[海水：$c = 1500 "m/s"$，$rho = 1000 "kg/m"^3$]}))
  content((6.0, 0.55), text(size: 8.5pt, fill: luma(55), {align(center)[海底：$c = 2000 "m/s"$，$rho = 1000 "kg/m"^3$]}))
  content((6.0, 6.15), text(size: 8pt, fill: soft, {align(center)[海面（声压释放边界）]}))
  // 深度标注
  line((10.75, 1.15), (10.75, 5.65), stroke: 0.7pt + luma(90), mark: (both: (symbol: ">", fill: luma(90))))
  content((11.05, 3.40), text(size: 8.5pt, {align(left)[$100 "m"$]}))
  // 声源与接收器
  let src = (2.2, 3.95)
  let rec = (8.9, 2.85)
  circle(src, radius: 0.12, fill: acc, stroke: none)
  content((1.75, 4.25), text(size: 8.5pt, fill: acc, {align(center)[声源]}))
  // 接收器（倒三角）
  line((rec.at(0) - 0.17, rec.at(1) + 0.17), (rec.at(0) + 0.17, rec.at(1) + 0.17), (rec.at(0), rec.at(1) - 0.16), close: true,
       fill: sea.darken(30%), stroke: none)
  content((8.9, 3.18), text(size: 8.5pt, fill: sea.darken(35%), {align(center)[接收器]}))
  // 声线：直达、海面反射、海底反射、透射入海底
  line(src, rec, stroke: (paint: acc, thickness: 0.9pt))
  let hit-s = (4.65, 5.65)
  line(src, hit-s, stroke: (paint: sea.darken(15%), thickness: 0.9pt))
  line(hit-s, (7.75, 5.65), stroke: (paint: sea.darken(15%), thickness: 0.9pt))
  line((7.75, 5.65), rec, stroke: (paint: sea.darken(15%), thickness: 0.9pt))
  let hit-b = (5.25, 1.15)
  line(src, hit-b, stroke: (paint: rgb("#5c7a2b"), thickness: 0.9pt))
  line(hit-b, rec, stroke: (paint: rgb("#5c7a2b"), thickness: 0.9pt))
  line(src, (3.45, 1.15), stroke: (paint: rgb("#8a6b2e"), thickness: 0.8pt, dash: "dashed"))
  line((3.45, 1.15), (4.35, -0.45), stroke: (paint: rgb("#8a6b2e"), thickness: 0.8pt, dash: "dashed"))
  content((3.75, -0.55), text(size: 7.5pt, fill: rgb("#7a5b1e"), {align(center)[透射波]}))
})

// ---------- 图 1.4：Lloyd 镜面（海面反射）中的直达与反射声线 ----------
#let fig-cetz-1-4() = canvas(length: 0.92cm, {
  import draw: *
  // 海面：镜面
  line((0.4, 4.0), (11.2, 4.0), stroke: (paint: sea.darken(30%), thickness: 1.4pt))
  // 镜面上方（虚源一侧）阴影线
  for k in range(0, 24) {
    let x = 0.5 + k * 0.45
    line((x, 4.0), (x + 0.22, 4.28), stroke: (paint: luma(175), thickness: 0.5pt))
  }
  content((9.75, 4.30), text(size: 8pt, fill: soft, {align(center)[海面（理想反射面）]}))
  content((2.0, 6.35), text(size: 8pt, fill: acc, {align(center)[虚源（强度相反，位于 $z_s$ 上方）]}))
  // 垂直坐标轴 z（向下）
  line((0.9, 4.0), (0.9, 0.55), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((0.62, 2.1), text(size: 9pt, {align(center)[$z$]}))
  // 水平距离轴 r
  line((0.9, 0.75), (10.6, 0.75), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((10.3, 1.02), text(size: 9pt, {align(center)[$r$]}))
  // 声源（z_s）与虚源（-z_s）
  let src = (1.9, 2.35)
  let img = (1.9, 5.65)
  let rec = (8.9, 1.35)
  circle(src, radius: 0.12, fill: acc, stroke: none)
  circle(img, radius: 0.12, fill: white, stroke: (paint: acc, thickness: 0.9pt))
  line((src.at(0) - 0.17, src.at(1) + 0.17), (src.at(0) + 0.17, src.at(1) + 0.17), (src.at(0), src.at(1) - 0.16), close: true,
       fill: ink, stroke: none)
  content((1.55, 2.05), text(size: 8.5pt, fill: acc, {align(right)[声源 $z_s$]}))
  content((1.55, 5.95), text(size: 8.5pt, fill: acc, {align(right)[虚源 $-z_s$]}))
  content((8.9, 1.58), text(size: 8.5pt, fill: sea.darken(35%), {align(center)[接收器 $z$]}))
  // 声线：直达线（实线）与虚源反射线（虚线）
  line(src, rec, stroke: (paint: acc, thickness: 1.0pt))
  line(img, rec, stroke: (paint: acc, thickness: 0.9pt, dash: "dashed"))
  // 海面反射点
  let xh = img.at(0) + (rec.at(0) - img.at(0)) * (img.at(1) - 4.0) / (img.at(1) - rec.at(1))
  circle((xh, 4.0), radius: 0.07, fill: sea.darken(20%), stroke: none)
  // z_s 与 z 的水平参考线
  line((0.9, 5.65), (1.9, 5.65), stroke: (paint: luma(170), thickness: 0.5pt, dash: "dotted"))
  line((0.9, 2.35), (1.9, 2.35), stroke: (paint: luma(170), thickness: 0.5pt, dash: "dotted"))
  line((0.9, 1.35), (8.9, 1.35), stroke: (paint: luma(170), thickness: 0.5pt, dash: "dotted"))
  content((6.2, 2.35), text(size: 8pt, fill: acc, {align(center)[$R_"direct"$（直达声线）]}))
  content((4.2, 5.05), text(size: 8pt, fill: acc, {align(center)[$R_"image"$（虚源声线）]}))
})

// ---------- 图 11.1：PCAD 与 PCoD 概念框架（中文重绘） ----------
#let fig-cetz-11-1() = canvas(length: 0.90cm, {
  import draw: *
  let box-w = 2.65
  let box-h = 1.18
  let ys-top = 4.10
  let ys-bot = 1.18
  let xs = (1.45, 4.45, 7.45, 10.45, 13.45)
  let top-labels = (
    [声音#linebreak()（声级/时长）],
    [行为变化#linebreak()（回避/发声）],
    [即时生活功能#linebreak()（觅食/繁殖）],
    [重要率#linebreak()（存活/繁殖）],
    [种群效应#linebreak()（丰度/趋势）],
  )
  let bot-labels = (
    [干扰#linebreak()（噪声/施工）],
    [行为/生理变化#linebreak()（能量/应激）],
    [健康#linebreak()（稳态负荷）],
    [重要率#linebreak()（存活/繁殖）],
    [种群动态#linebreak()（增长/结构）],
  )
  // 上排：PCAD
  for (idx, lab) in top-labels.enumerate() {
    let x = xs.at(idx)
    rect((x - box-w / 2, ys-top - box-h / 2), (x + box-w / 2, ys-top + box-h / 2),
      fill: sea-fill, stroke: (paint: sea, thickness: 0.8pt), radius: 0.08)
    content((x, ys-top), text(size: 6.0pt, fill: ink, {align(center, lab)}))
    if idx < 4 {
      line((x + box-w / 2 + 0.06, ys-top), (xs.at(idx + 1) - box-w / 2 - 0.10, ys-top),
        stroke: (paint: soft, thickness: 0.8pt), mark: (end: (symbol: ">", fill: soft)))
    }
  }
  content((7.45, 5.15), text(size: 8.5pt, fill: sea.darken(25%), {align(center)[PCAD：声干扰的种群后果（2005）]}))
  // 下排：PCoD
  for (idx, lab) in bot-labels.enumerate() {
    let x = xs.at(idx)
    let fill = if idx == 2 { rgb("#f6eadf") } else { sea-fill }
    let col = if idx == 2 { acc } else { sea }
    rect((x - box-w / 2, ys-bot - box-h / 2), (x + box-w / 2, ys-bot + box-h / 2),
      fill: fill, stroke: (paint: col, thickness: 0.8pt), radius: 0.08)
    content((x, ys-bot), text(size: 6.0pt, fill: ink, {align(center, lab)}))
    if idx < 4 {
      line((x + box-w / 2 + 0.06, ys-bot), (xs.at(idx + 1) - box-w / 2 - 0.10, ys-bot),
        stroke: (paint: soft, thickness: 0.8pt), mark: (end: (symbol: ">", fill: soft)))
    }
  }
  content((7.45, 0.32), text(size: 8.5pt, fill: acc.darken(10%), {align(center)[PCoD：广义干扰的种群后果（含噪声及其他应激源）]}))
  // 两排之间的阶段标注
  for (idx, txt) in ([暴露与行为], [生理与健康], [个体整合], [种群外推]).enumerate() {
    let x = (xs.at(idx) + xs.at(idx + 1)) / 2
    content((x, 2.65), text(size: 6.8pt, fill: soft, {align(center)[#txt]}))
  }
})
