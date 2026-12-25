// ============================================================
// 图 9-2：Fresnel 方程与 Schlick 近似对比曲线
// 蓝：Fresnel (s-polarization)；红：Fresnel (p-polarization)；
// 紫虚线：Fresnel (average)；橄榄绿：Schlick。
// 曲线按 n1=1、n2=1.5 的 Fresnel 公式实时计算。坐标 849×595 像素。
// ============================================================
#set page(width: 849pt, height: 595pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(40, 85, 170)
#let red = rgb(205, 45, 55)
#let purple = rgb(140, 90, 200)
#let olive = rgb(130, 160, 30)
#let gridcol = rgb(225, 225, 225)

// 计算 Fresnel 反射率
#let fresnel(deg) = {
  let th = deg * calc.pi / 180
  let c = calc.cos(th)
  let s = calc.sin(th)
  let n = 1.5
  let ct = calc.sqrt(1 - (s / n) * (s / n))
  let rs = (c - n * ct) / (c + n * ct)
  let rp = (n * c - ct) / (n * c + ct)
  (rs * rs, rp * rp)
}
#let schlick(deg) = {
  let c = calc.cos(deg * calc.pi / 180)
  0.04 + 0.96 * calc.pow(1 - c, 5)
}

// 绘图坐标映射
#let xmap(deg) = 94 + deg * 7.8
#let ymap(v) = 490 - v * 385

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 595), fill: white, stroke: none)
  // 标题
  draw.content(P(445, 34), anchor: "center", text(size: 26pt)[菲涅耳方程与 Schlick 近似])

  // 绘图区边框与网格
  draw.rect(P(78, 84), P(812, 502), stroke: 1.2pt + black, fill: none)
  let ylabs = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for k in range(6) {
    let v = k * 0.2
    draw.line(P(78, ymap(v)), P(812, ymap(v)), stroke: 0.8pt + gridcol)
    draw.content(P(70, ymap(v)), anchor: "east", text(size: 16pt)[#ylabs.at(k)])
  }
  for deg in (0, 20, 40, 60, 80) {
    draw.line(P(xmap(deg), 84), P(xmap(deg), 502), stroke: 0.8pt + gridcol)
    draw.content(P(xmap(deg), 516), anchor: "center", text(size: 16pt)[#deg])
  }

  // 曲线采样
  let pts-rs = ()
  let pts-rp = ()
  let pts-avg = ()
  let pts-sch = ()
  for i in range(46) {
    let deg = i * 2
    let (rs, rp) = fresnel(deg)
    pts-rs += (P(xmap(deg), ymap(rs)),)
    pts-rp += (P(xmap(deg), ymap(rp)),)
    pts-avg += (P(xmap(deg), ymap((rs + rp) / 2)),)
    pts-sch += (P(xmap(deg), ymap(schlick(deg))),)
  }
  draw.line(..pts-sch, stroke: 2.2pt + olive)
  draw.line(..pts-rs, stroke: 2.2pt + blue)
  draw.line(..pts-rp, stroke: 2.2pt + red)
  draw.line(..pts-avg, stroke: (paint: purple, thickness: 2.0pt, dash: "dashed"))

  // 图例
  draw.rect(P(92, 98), P(376, 198), fill: white, stroke: 1pt + black)
  let items = (
    (blue, "菲涅耳（s 偏振）", none),
    (red, "菲涅耳（p 偏振）", none),
    (purple, "菲涅耳（平均）", "dashed"),
    (olive, "Schlick", none),
  )
  for k in range(4) {
    let y = 114 + k * 22
    let (col, label, dash) = items.at(k)
    let st = if dash == none { 2pt + col } else { (paint: col, thickness: 1.8pt, dash: "dashed") }
    draw.line(P(100, y), P(146, y), stroke: st)
    draw.content(P(154, y), anchor: "west", text(size: 16pt)[#label])
  }

  draw.line(P(14, 575), P(836, 575), stroke: 4pt + rgb(0, 71, 49))
})
