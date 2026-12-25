// =====================================================================
// 图 10.15 —— DNA 双螺旋中低 LET 电子与高 LET α 粒子产生的电离事件
// （灰色圆点）比较。
// 原图：fig_10.15.png（614×547 px）
// 纯 CeTZ：紫色 DNA 双螺旋 + 蓝/紫碱基对、黑电子径迹、密集 α 粒子径迹、图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 614
#let H = 547
#let wcm = 11
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 12pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#5a2d7a")
#let cyan = rgb("#9ad4ec")
#let lpurple = rgb("#c8b4dc")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= DNA 双螺旋 =================
  let A = ()
  let B = ()
  for i in range(0, 141) {
    let t = i / 140
    let x = 380 + t * 190
    let ph = t * 5.4 * calc.pi
    let y = 10 + t * 520 + 95 * calc.sin(ph)
    let y2 = 10 + t * 520 - 95 * calc.sin(ph)
    A.push((x, y))
    B.push((x, y2))
  }
  // 碱基对横档（用粗线）
  for i in range(0, 70) {
    let j = i * 2
    let x = A.at(j).at(0)
    let y1 = A.at(j).at(1)
    let y2 = B.at(j).at(1)
    let col = if calc.rem(i, 2) == 0 { cyan } else { lpurple }
    draw.line(P(x, y1), P(x, y2), stroke: (paint: col, thickness: 14pt))
  }
  // 两条主链
  for i in range(A.len() - 1) {
    draw.line(P(A.at(i).at(0), A.at(i).at(1)), P(A.at(i + 1).at(0), A.at(i + 1).at(1)), stroke: (paint: purple, thickness: 10pt))
    draw.line(P(B.at(i).at(0), B.at(i).at(1)), P(B.at(i + 1).at(0), B.at(i + 1).at(1)), stroke: (paint: purple, thickness: 10pt))
  }

  // ================= 低 LET 电子径迹 =================
  let epts = ((85, 150), (150, 190), (200, 140), (240, 180), (400, 210), (490, 120))
  for i in range(epts.len() - 1) {
    draw.line(P(epts.at(i).at(0), epts.at(i).at(1)), P(epts.at(i + 1).at(0), epts.at(i + 1).at(1)), stroke: (paint: black, thickness: 3.4pt))
  }
  // 上方分支
  draw.line(P(200, 140), P(185, 50), stroke: (paint: black, thickness: 3.4pt))
  draw.line(P(185, 50), P(195, 20), stroke: (paint: black, thickness: 3.4pt))
  // 灰点
  let egray = ((85, 150), (200, 140), (230, 200), (270, 210), (330, 185), (405, 200), (490, 120))
  for p in egray {
    draw.circle(P(p.at(0), p.at(1)), radius: 11 * u, fill: rgb("#666666"), stroke: none)
  }
  // 标签
  T(10, 115, [电子], size: 14pt, anchor: "west")
  T(10, 140, [（低 LET）], size: 14pt, anchor: "west")

  // ================= 高 LET α 粒子径迹 =================
  let apts = ((120, 420), (240, 400), (400, 390), (610, 380))
  draw.line(P(120, 420), P(610, 380), stroke: (paint: black, thickness: 3.4pt))
  // 密集灰点（沿径迹）
  for i in range(0, 17) {
    let t = i / 16
    let x = 125 + t * 480
    let y = 420 - t * 40 + if calc.rem(i, 2) == 0 { -8 } else { 8 }
    draw.circle(P(x, y), radius: 11 * u, fill: rgb("#666666"), stroke: none)
  }
  // 一些与 DNA 的交点
  for (x, y) in ((400, 382), (440, 410), (455, 455)) {
    draw.circle(P(x, y), radius: 10 * u, fill: rgb("#666666"), stroke: none)
  }
  // 分支线
  draw.line(P(400, 390), P(420, 465), stroke: (paint: black, thickness: 3.4pt))
  // 标签
  T(10, 455, [α 粒子], size: 14pt, anchor: "west")
  T(10, 480, [（高 LET）], size: 14pt, anchor: "west")
  // 图例
  draw.circle(P(35, 525), radius: 11 * u, fill: rgb("#666666"), stroke: none)
  T(52, 525, [电离事件], size: 14pt, anchor: "west")
})
