// =====================================================================
// 图 2.24 —— 急性放射病（ARS）潜伏期、前驱期与临床表现期的时相
// 与受照剂量/时间关系图。
// 原图：fig_2.24.png（1248×1031 px）
// 纯 CeTZ：剂量轴、对数时间轴、蓝色前驱期、橙色潜伏期曲线、紫色表现期带。
// 色块形状按原图轮廓手绘（示意近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 1031
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let blue = rgb("#3f9fcf")
#let lblue = rgb("#bfe6f5")
#let orange = rgb("#d68a2e")
#let purple = rgb("#5a2d7a")

// 闭合多边形（折线围合，可填充：用密集三角细线实现不了大面，故用水平扫描线）
#let fill-poly(pts, color, step: 3) = {
  // 扫描线填充：对每条水平线求与多边形的交点
  let ymin = 9999.0
  let ymax = -9999.0
  for p in pts {
    ymin = calc.min(ymin, p.at(1))
    ymax = calc.max(ymax, p.at(1))
  }
  let y = ymin
  while y <= ymax {
    let xs = ()
    let n = pts.len()
    for i in range(n) {
      let a = pts.at(i)
      let b = pts.at(calc.rem(i + 1, n))
      let y1 = a.at(1)
      let y2 = b.at(1)
      if (y1 <= y and y < y2) or (y2 <= y and y < y1) {
        let x = a.at(0) + (y - y1) / (y2 - y1) * (b.at(0) - a.at(0))
        xs.push(x)
      }
    }
    xs = xs.sorted()
    let k = 0
    while k + 1 < xs.len() {
      draw.line(P(xs.at(k), y), P(xs.at(k + 1), y), stroke: (paint: color, thickness: step * 0.75 * 1pt))
      k += 2
    }
    y += step
  }
}
// 折线
#let poly(pts, color, th: 2pt) = {
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: (paint: color, thickness: th))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部说明文字
  T(310, 26, [• 放射综合征的早期阶段], size: 10.5pt, fill: blue, weight: "bold", anchor: "west")
  T(340, 54, [与症状], size: 10.5pt, fill: blue, weight: "bold", anchor: "west")
  T(680, 24, [• 急性放射病（ARS）], size: 10.5pt, fill: purple, weight: "bold", anchor: "west")
  T(700, 50, [完整表现的类型与严重程度], size: 10.5pt, fill: purple, weight: "bold", anchor: "west")
  T(700, 76, [取决于剂量和暴露情景], size: 10.5pt, fill: purple, weight: "bold", anchor: "west")

  // ============ 剂量轴（左斜线） ============
  draw.line(P(25, 870), P(330, 190), stroke: (paint: black, thickness: 2.2pt))
  draw.content(P(95, 530), text(size: 13pt, rotate(-66deg, reflow: true)[辐射暴露（剂量 (Gy)）]), anchor: "center")
  // 刻度（沿斜轴左侧）
  let axis-x(yy) = 25 + (870 - yy) / 680 * 305
  let dl = (("0–1", 838), ("1–2", 782), ("2–3", 745), ("3–4", 705), ("4–5", 682), ("5–10", 610), ("10–15", 520), ("≥25", 425))
  for (lab, yy) in dl {
    draw.content(P(axis-x(yy) - 14, yy), text(size: 10pt)[#lab], anchor: "mid-east")
  }

  // ============ 时间轴 ============
  draw.line(P(25, 875), P(1200, 875), stroke: (paint: black, thickness: 2.2pt))
  // 分钟
  T(75, 898, [0–10], size: 10pt)
  T(190, 898, [10–20], size: 10pt)
  T(305, 898, [20–30], size: 10pt)
  draw.line(P(40, 925), P(340, 925), stroke: 1.2pt)
  draw.line(P(40, 918), P(40, 932), stroke: 1.2pt)
  draw.line(P(340, 918), P(340, 932), stroke: 1.2pt)
  T(185, 950, [分钟], size: 11pt)
  // 小时
  for (lab, xx) in (("1–2", 480), ("2–4", 570), ("4–6", 660), ("6–12", 750)) {
    T(xx, 898, lab, size: 10pt)
  }
  draw.line(P(430, 925), P(780, 925), stroke: 1.2pt)
  draw.line(P(430, 918), P(430, 932), stroke: 1.2pt)
  draw.line(P(780, 918), P(780, 932), stroke: 1.2pt)
  T(605, 950, [小时], size: 11pt)
  // 天
  for (lab, xx) in (("1–2", 822), ("2–3", 874), ("3–4", 926), ("4–5", 978), ("5–6", 1030)) {
    T(xx, 898, lab, size: 9pt)
  }
  draw.line(P(805, 925), P(1045, 925), stroke: 1.2pt)
  draw.line(P(805, 918), P(805, 932), stroke: 1.2pt)
  draw.line(P(1045, 918), P(1045, 932), stroke: 1.2pt)
  T(925, 950, [天], size: 11pt)
  // 周
  for (lab, xx) in (("1–2", 1064), ("2–3", 1106), ("3–4", 1148), ("4–5", 1190), ("5–6", 1232)) {
    T(xx, 898, lab, size: 8.5pt)
  }
  draw.line(P(1050, 925), P(1242, 925), stroke: 1.2pt)
  draw.line(P(1050, 918), P(1050, 932), stroke: 1.2pt)
  draw.line(P(1242, 918), P(1242, 932), stroke: 1.2pt)
  T(1146, 950, [周], size: 11pt)
  T(620, 1000, [辐射暴露后时间], size: 15pt)

  // ============ 前驱期（蓝色）形状 ============
  let prod = ((330, 710), (395, 300), (470, 180), (540, 200), (585, 290), (595, 420), (560, 560), (490, 680), (405, 720), (350, 770))
  fill-poly(prod, lblue)
  for i in range(prod.len() - 1) {
    draw.line(P(prod.at(i).at(0), prod.at(i).at(1)), P(prod.at(i + 1).at(0), prod.at(i + 1).at(1)), stroke: (paint: blue, thickness: 1.6pt))
  }
  // 前驱期标签
  draw.rect(P(335, 500), P(465, 580), fill: rgb("#d8eef8"), stroke: none)
  T(400, 524, [前驱期], size: 11.5pt, weight: "bold", style: "italic")
  T(400, 558, [（初期）], size: 11.5pt, weight: "bold", style: "italic")
  // 指示线
  draw.line(P(390, 500), P(390, 108), stroke: (paint: blue, thickness: 1.4pt))
  draw.circle(P(390, 95), radius: 6 * u, fill: white, stroke: (paint: blue, thickness: 1.4pt))

  // ============ 潜伏期（橙色虚线）曲线族 ============
  // 多条 U 形虚线，横跨 x 560..1000，随剂量降低向下移
  for k in range(6) {
    let base = 300 + k * 55
    let pts = ()
    for i in range(0, 28) {
      let t = i / 27
      let x = 550 + t * 470
      let dip = 50 * calc.sin(t * calc.pi)
      let y = base - 40 * (1 - t) + dip + 80 * calc.pow(t, 3)
      pts.push(P(x, y))
    }
    for i in range(pts.len() - 1) {
      draw.line(pts.at(i), pts.at(i + 1), stroke: (paint: orange, thickness: 1.2pt, dash: "dashed"))
    }
  }
  // 潜伏期标签框
  draw.rect(P(520, 715), P(700, 785), fill: rgb("#f5c88a"), stroke: none)
  T(610, 745, [潜伏期], size: 14pt, weight: "bold", style: "italic")
  // 下方橙字与指示
  T(640, 810, [• 此期长短取决于], size: 12pt, fill: orange, weight: "bold", anchor: "west")
  T(640, 846, [辐射暴露的剂量大小], size: 12pt, fill: orange, weight: "bold", anchor: "west")
  draw.line(P(610, 785), P(610, 872), stroke: (paint: orange, thickness: 1.4pt))
  draw.circle(P(610, 883), radius: 6 * u, fill: white, stroke: (paint: orange, thickness: 1.4pt))

  // ============ 临床表现期（紫色带） ============
  // 大弧形带：上边界与下边界
  let upper = ((615, 150), (680, 130), (760, 145), (850, 190), (960, 310), (1080, 430), (1180, 470), (1235, 465))
  let lower = ((615, 150), (620, 320), (650, 470), (720, 630), (830, 750), (960, 810), (1080, 820), (1180, 790), (1235, 760))
  // 填充：用竖直线扫描（简单）
  // 上边界与下边界的插值
  let interp(pts, x) = {
    let res = pts.at(pts.len() - 1).at(1)
    for i in range(pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      if x >= a.at(0) and x <= b.at(0) {
        let t = (x - a.at(0)) / (b.at(0) - a.at(0))
        res = a.at(1) + t * (b.at(1) - a.at(1))
      }
    }
    res
  }
  let xx = 615.0
  while xx <= 1235 {
    let yu = interp(upper, xx)
    let yl = interp(lower, xx)
    // 渐变：分几段深浅不同
    let seg = (xx - 615) / 620
    let col = rgb(int(190 - 90 * seg), int(170 - 95 * seg), int(210 - 70 * seg))
    draw.line(P(xx, yu), P(xx, yl), stroke: (paint: col, thickness: 1.6pt))
    xx += 1.5
  }
  // 边框
  for i in range(upper.len() - 1) {
    draw.line(P(upper.at(i).at(0), upper.at(i).at(1)), P(upper.at(i + 1).at(0), upper.at(i + 1).at(1)), stroke: (paint: purple, thickness: 2pt))
  }
  for i in range(lower.len() - 1) {
    draw.line(P(lower.at(i).at(0), lower.at(i).at(1)), P(lower.at(i + 1).at(0), lower.at(i + 1).at(1)), stroke: (paint: purple, thickness: 2pt))
  }
  // 标签
  draw.rect(P(680, 400), P(880, 490), fill: rgb("#6a3d8c"), stroke: none)
  T(780, 428, [临床表现], size: 12.5pt, fill: white, weight: "bold", style: "italic")
  T(780, 466, [（急性期）], size: 12.5pt, fill: white, weight: "bold", style: "italic")
  // 指示线
  draw.line(P(770, 400), P(770, 108), stroke: (paint: purple, thickness: 1.4pt))
  draw.circle(P(770, 100), radius: 6 * u, fill: white, stroke: (paint: purple, thickness: 1.4pt))
})
