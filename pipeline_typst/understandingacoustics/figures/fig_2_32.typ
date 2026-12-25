// =====================================================================
// 图 2.32 —— 衰减响应曲线（虚线 + 菱形数据点，无坐标文字）（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_32.png（454×421 px）
//
// 原书该图只给出坐标轴与刻度（刻度数字被裁掉），曲线为带 10 个菱形标记点的
// 衰减曲线，顶部一条水平点线表示渐近参考线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 454
#let H = 421
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.3pt)

// 菱形标记
#let diamond(x, y, r: 4.5) = {
  let pts = ((x, y - r), (x + r, y), (x, y + r), (x - r, y))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(7, 3), P(7, 421), stroke: st)
  draw.line(P(7, 412), P(451, 412), stroke: st)
  // 横轴刻度（等距 10 格）
  for k in range(0, 10) {
    let x = 7 + 48.6 * k
    draw.line(P(x, 412), P(x, 419), stroke: st)
  }
  // 纵轴刻度（原图刻度位置）
  for y in (48, 120, 178, 237, 295, 354) {
    draw.line(P(7, y), P(15, y), stroke: st)
  }

  // ---------- 顶部水平点线（渐近参考线） ----------
  draw.line(P(7, 47), P(451, 47), stroke: (paint: ink, thickness: 1pt, dash: (1.2pt, 2.2pt)))

  // ---------- 虚线曲线 ----------
  let data = ((52, 362), (58, 353), (104, 297), (150, 244), (196, 196), (243, 154), (289, 117), (335, 86), (381, 63), (428, 48), (444, 46))
  let path = ()
  let n = data.len()
  for i in range(0, n - 1) {
    let p0 = data.at(calc.max(i - 1, 0))
    let p1 = data.at(i)
    let p2 = data.at(i + 1)
    let p3 = data.at(calc.min(i + 2, n - 1))
    for k in range(0, 8) {
      let t = k / 8
      let t2 = t * t
      let t3 = t2 * t
      let w0 = -0.5 * t3 + t2 - 0.5 * t
      let w1 = 1.5 * t3 - 2.5 * t2 + 1.0
      let w2 = -1.5 * t3 + 2.0 * t2 + 0.5 * t
      let w3 = 0.5 * t3 - 0.5 * t2
      let x = w0 * p0.at(0) + w1 * p1.at(0) + w2 * p2.at(0) + w3 * p3.at(0)
      let y = w0 * p0.at(1) + w1 * p1.at(1) + w2 * p2.at(1) + w3 * p3.at(1)
      path.push(P(x, y))
    }
  }
  path.push(P(data.last().at(0), data.last().at(1)))
  draw.line(..path, stroke: (paint: ink, thickness: 1.5pt, dash: (3.2pt, 2.6pt)))

  // ---------- 菱形标记点 ----------
  for (x, y) in ((58, 353), (104, 297), (150, 244), (196, 196), (243, 154), (289, 117), (335, 86), (381, 63), (428, 48), (444, 46)) {
    diamond(x, y)
  }
})
