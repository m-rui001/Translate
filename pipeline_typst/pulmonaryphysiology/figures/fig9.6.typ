// =====================================================================
// 图 9.6 —— 肺容积与肺血管阻力（CeTZ 手绘矢量重绘）
// 原图：figures/fig9.6.png（1500×1429 px）
// 横轴：肺容积（mL，50–200）；纵轴：肺血管阻力（cm 水柱/(L/min)）。
// 曲线呈 U 形：低肺容积时肺泡外血管因径向牵引不足而变窄，阻力高；
// 中等肺容积（约 110–120 mL）时阻力最低；高肺容积时肺泡扩张、毛细血管被拉长变窄，阻力再升高。
// 背景色区区分“肺泡外血管”（米色）与“肺泡血管”（粉色）主导的容积区间。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1429
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let TAN = rgb("#9a7a58")
#let CREAM = rgb("#efe6d8")
#let PINK = rgb("#f0dede")
#let SACC = rgb("#d9d9d9")

#let t(x, y, body, size: 12pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt, dash: none) = {
  let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}
#let cr(pts, n: 14) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < pts.len() { pts.at(i + 2) } else { pts.at(i + 1) }
    for k in range(n) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * s + (2 * a0 - 5 * a1 + 4 * a2 - a3) * s2 + (-a0 + 3 * a1 - 3 * a2 + a3) * s3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.at(pts.len() - 1))
  out
}
// 肺泡囊 + 环绕毛细血管的剖面示意（cx, cy 圆心，r 半径，neck 上方细颈长度）
#let sac-cap(cx, cy, r, neck: 70) = {
  // 上方细颈（灰色管腔，黑色边）
  draw.rect(P(cx - r * 0.22, cy - r - neck), P(cx + r * 0.22, cy - r * 0.75), fill: SACC, stroke: 3pt + INK, radius: r * 0.15 * u)
  // 肺泡囊（灰色球状，黑色粗边）
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#eeeeee"), stroke: 5pt + INK)
  // 环绕肺泡的毛细血管（棕色环）
  let pts = ()
  for i in range(49) {
    let a = (150 - 350 * i / 48) * calc.pi / 180
    pts.push((cx + r * 1.12 * calc.cos(a), cy - r * 1.12 * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: TAN, thickness: 9pt, cap: "round"))
  // 毛细血管表面的深栗色小血细胞
  for a in (30, 75, 125, 160) {
    let rad = a * calc.pi / 180
    let x = cx - r * 1.12 * calc.cos(rad)
    let y = cy + r * 1.12 * calc.sin(rad)
    draw.circle(P(x, y), radius: 6 * u, fill: MAR, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 背景色区：肺泡外血管 / 肺泡血管 ----------
  draw.rect(P(430, 75), P(900, 1096), fill: CREAM, stroke: none)
  draw.rect(P(900, 75), P(1478, 1096), fill: PINK, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 362
  let ax-y = 1100
  let ax-right = 1480
  let ax-top = 71
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 2pt)

  // 横轴刻度（肺容积，mL）：50–200
  let xt = ((364, "50"), (725, "100"), (1097, "150"), (1445, "200"))
  for (x, s) in xt {
    pl(((x, ax-y - 26), (x, ax-y + 26)), th: 1.8pt)
    t(x, ax-y + 88, s, size: 17pt)
  }
  // 纵轴刻度（阻力）：60、80、100、120
  let yt = ((1100, "60"), (754, "80"), (414, "100"), (71, "120"))
  for (y, s) in yt {
    pl(((ax-x - 22, y), (ax-x + 18, y)), th: 1.8pt)
    t(ax-x - 40, y + 6, s, size: 17pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(48, 650), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 19pt, weight: "bold", fill: INK)[肺血管阻力]))
  draw.content(P(128, 650), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 17pt, fill: INK)[(cm H#sub[2]O/L/min)]))
  t(900, 1300, [肺容积], size: 21pt, weight: "bold")
  t(900, 1395, [(mL)], size: 17pt)

  // ---------- 肺泡外血管示意（左上）----------
  // 塌陷的肺泡簇：中央血管环 + 周围皱缩肺泡
  draw.circle(P(545, 190), radius: 22 * u, fill: rgb("#efefef"), stroke: 5pt + INK)
  for a in range(6) {
    let rad = a * 60 * calc.pi / 180
    let x = 545 + 52 * calc.cos(rad)
    let y = 190 - 62 * calc.sin(rad)
    draw.circle(P(x, y), radius: 22 * u, fill: rgb("#efefef"), stroke: 4pt + INK)
  }
  // 箭头：→
  draw.line(P(612, 190), P(688, 190), stroke: (paint: INK, thickness: 6pt), mark: (end: (symbol: ">", fill: INK)))
  // 张开的肺泡簇：中央血管环 + 放射状长肺泡
  draw.circle(P(775, 190), radius: 24 * u, fill: rgb("#efefef"), stroke: 5pt + INK)
  for a in range(6) {
    let rad = (a * 60 + 10) * calc.pi / 180
    let x = 775 + 74 * calc.cos(rad)
    let y = 190 - 78 * calc.sin(rad)
    draw.circle(P(x, y), radius: 24 * u, fill: rgb("#efefef"), stroke: 4pt + INK)
  }
  t(700, 315, [肺泡外], size: 17pt)
  t(700, 380, [血管], size: 17pt)

  // ---------- 肺泡血管示意（中部与右上）----------
  sac-cap(700, 850, 68, neck: 50)
  t(700, 668, [肺泡血管], size: 16pt)
  sac-cap(1300, 265, 88, neck: 85)
  t(1270, 32, [肺泡血管], size: 16pt)

  // ---------- U 形阻力曲线 ----------
  let curve = (
    (446, 805), (500, 890), (566, 948), (630, 990), (700, 1011), (830, 1030),
    (900, 1025), (960, 1008), (1000, 983), (1100, 923), (1200, 837),
    (1300, 690), (1380, 520), (1430, 380), (1480, 205),
  )
  pl(cr(curve, n: 14), col: MAR, th: 7pt)
  for (x, y) in ((446, 805), (566, 948), (700, 1011), (830, 1030), (960, 1008), (1090, 925), (1200, 837), (1300, 690), (1420, 400)) {
    draw.circle(P(x, y), radius: 20 * u, fill: MAR, stroke: none)
  }
})
