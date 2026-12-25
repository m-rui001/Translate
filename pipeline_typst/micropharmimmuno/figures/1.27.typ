// =====================================================================
// 图 1.27 —— 五聚体 IgM 抗体与细菌表面多价抗原表位结合（凝集作用）
// 原图：1.27.jpg（586×552）
// 布局：三个红色杆菌各带多种表位；两个金黄色 IgM 五聚体以多个臂交联细菌。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 586
#let H = 552
#let k = kit(W, H, wcm: 12.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 12.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")

#let red = rgb("#cf4a46")
#let red-d = rgb("#9b2e2a")
#let red-l = rgb("#e87670")
#let orange = rgb("#f0b030")
#let orange-d = rgb("#c08418")
#let green = rgb("#b4d07e")
#let green-d = rgb("#7e9a4a")
#let cone = rgb("#e08a6a")
#let cone-d = rgb("#a85a3a")
#let gold = rgb("#e0b040")
#let gold-d = rgb("#96702a")

// 红色胶囊形细菌：cx,cy 中心，w 长轴，h 短轴，rot 旋转
#let bacterium(cx, cy, w, h, rot) = {
  let a = rot / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  let pts = ()
  // 两端半圆 + 直边
  let hl = w / 2 - h / 2
  for i in range(10) {
    let t = -calc.pi / 2 + i / 9 * calc.pi
    pts.push(rp(hl + h / 2 * calc.cos(t), h / 2 * calc.sin(t)))
  }
  for i in range(10) {
    let t = calc.pi / 2 + i / 9 * calc.pi
    pts.push(rp(-hl + h / 2 * calc.cos(t), h / 2 * calc.sin(t)))
  }
  curve(pts, fill: red, stroke: st(red-d, 2pt), close: true)
  // 内部高光（沿长轴的浅红带）
  let hl2 = range(8).map(i => {
    let t = i / 7
    rp(-hl + 10 + t * (2 * hl - 20), -h * 0.16 + 3 * calc.sin(t * 5))
  })
  curve(hl2, stroke: st(red-l, 6pt))
  // 表位：橙色球 4 个、绿色块 4 个、红色锥 4 个，沿周缘分布
  let ep = (
    (-0.68, -0.42, "cone"), (-0.30, -0.52, "ball"), (0.10, -0.52, "block"), (0.55, -0.44, "ball"),
    (-0.78, 0.22, "block"), (-0.35, 0.48, "cone"), (0.12, 0.50, "ball"), (0.60, 0.36, "cone"),
    (-0.55, 0.42, "block"), (0.78, -0.12, "block"), (-0.86, -0.10, "ball"), (0.34, -0.52, "block"),
  )
  for (ux, uy, kind) in ep {
    let c = rp(ux * w / 2, uy * h)
    if kind == "ball" {
      circle(c.at(0), c.at(1), 14, fill: orange, stroke: st(orange-d, 1.4pt))
      circle(c.at(0) - 4, c.at(1) - 4, 5, fill: rgb("#f8d070"), stroke: none)
    } else if kind == "block" {
      let q = ((-13, -10), (13, -10), (13, 10), (-13, 10)).map(pt => rp(ux * w / 2 + pt.at(0), uy * h + pt.at(1)))
      pl(q, fill: green, stroke: st(green-d, 1.4pt), close: true)
    } else {
      let q = ((-13, 11), (0, -13), (14, 6)).map(pt => rp(ux * w / 2 + pt.at(0), uy * h + pt.at(1)))
      curve(q, fill: cone, stroke: st(cone-d, 1.2pt), close: true)
    }
  }
}

// IgM 五聚体：中心为小五边形环 + 5 条向外伸展的 Y 臂
#let igm(cx, cy, r: 30, arm: 46) = {
  for i in range(5) {
    let a = -90 + i * 72
    let ar = a * 1deg
    let nx = cx + r * calc.cos(ar)
    let ny = cy + r * calc.sin(ar)
    // 分叉点
    let fx = cx + (r + arm * 0.5) * calc.cos(ar)
    let fy = cy + (r + arm * 0.5) * calc.sin(ar)
    // 主干
    draw.line(P(nx, ny), P(fx, fy), stroke: st(gold-d, 7pt))
    draw.line(P(nx, ny), P(fx, fy), stroke: st(gold, 4.4pt))
    // 两臂
    for s in (-1, 1) {
      let aa = (a + s * 32) * 1deg
      let ex = fx + arm * 0.62 * calc.cos(aa)
      let ey = fy + arm * 0.62 * calc.sin(aa)
      draw.line(P(fx, fy), P(ex, ey), stroke: st(gold-d, 6.4pt))
      draw.line(P(fx, fy), P(ex, ey), stroke: st(gold, 3.8pt))
    }
  }
  // 中央小环
  for i in range(5) {
    let p1 = -90 + i * 72
    let p2 = -90 + (i + 1) * 72
    draw.line(P(cx + r * 0.42 * calc.cos(p1 * 1deg), cy + r * 0.42 * calc.sin(p1 * 1deg)),
              P(cx + r * 0.42 * calc.cos(p2 * 1deg), cy + r * 0.42 * calc.sin(p2 * 1deg)),
              stroke: st(gold-d, 3pt))
  }
  circle(cx, cy, 5, fill: gold, stroke: st(gold-d, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 三个细菌 ----
  bacterium(122, 132, 250, 108, -24deg)   // 左上（斜置）
  bacterium(452, 116, 200, 100, 68deg)    // 右上（近竖直）
  bacterium(300, 402, 290, 120, 0deg)     // 下方（水平）

  // ---- 两个 IgM 五聚体 ----
  igm(290, 92, r: 26, arm: 50)
  igm(360, 294, r: 26, arm: 50)

  // ---- 标注 ----
  txt(248, 256, [细菌], size: 9.2pt)
  draw.line(P(220, 246), P(118, 164), stroke: st(ink, 1.4pt))
  draw.line(P(258, 244), P(420, 150), stroke: st(ink, 1.4pt))
  draw.line(P(256, 268), P(280, 342), stroke: st(ink, 1.4pt))

  txt(118, 372, [表位], size: 9.2pt)
  draw.line(P(96, 358), P(52, 292), stroke: st(ink, 1.4pt))
  draw.line(P(118, 358), P(86, 294), stroke: st(ink, 1.4pt))
  draw.line(P(140, 358), P(120, 294), stroke: st(ink, 1.4pt))

  txt(490, 364, [IgM 抗体], size: 9.2pt)
  draw.line(P(486, 356), P(410, 320), stroke: st(ink, 1.4pt))
})
