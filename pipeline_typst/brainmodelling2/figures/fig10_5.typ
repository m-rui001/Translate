// 图 10.5  各 Braak 区域毒性蛋白平均浓度：数值解（实线）与非线性摄动近似（虚线）
#set page(width: 13cm, height: 9.06cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let PXW = 1046
#let PXH = 729
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let cols = (rgb(200, 40, 40), rgb(235, 120, 30), rgb(50, 160, 60), rgb(20, 170, 180), rgb(70, 90, 200), rgb(170, 50, 170))
#let params = ((9, 0.55, 0.82), (13, 0.5, 0.88), (17, 0.48, 0.93), (21, 0.45, 0.96), (27, 0.42, 0.98), (34, 0.4, 1.0))
// 六个脑区节点团中心
#let cluster-pos = ((120, 160), (370, 105), (880, 150), (900, 520), (520, 660), (90, 500))
#let label-pos = ((88, 160), (338, 105), (962, 150), (952, 520), (585, 660), (50, 500))

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 顶部残留英文说明（原图左上）
  content(P(10, 35), anchor: "north-west", text(size: fs(19))[该结果如 Putra 等（2023）所示，此处不再进一步讨论。])

  // 中央坐标系
  let x0 = 350
  let x1 = 770
  let y0 = 610
  let y1 = 215
  let sx(t) = x0 + t / 30 * (x1 - x0)
  let sy(p) = y0 - p * (y0 - y1)
  line(P(x0, y0), P(x1, y0), stroke: (paint: black, thickness: 0.8pt))
  line(P(x0, y0), P(x0, y1), stroke: (paint: black, thickness: 0.8pt))
  for k in range(1, 7) {
    let x = sx(k * 5)
    line(P(x, y0), P(x, y0 + 6), stroke: (paint: black, thickness: 0.5pt))
    content(P(x, y0 + 18), text(size: fs(19))[#(k * 5)])
  }
  for (v, lab) in ((0, "0"), (0.25, "0.25"), (0.5, "0.5"), (0.75, "0.75"), (1, "1")) {
    let y = sy(v)
    line(P(x0 - 5, y), P(x0, y), stroke: (paint: black, thickness: 0.5pt))
    content(P(x0 - 9, y), anchor: "east", text(size: fs(19))[#lab])
  }
  // 曲线：实线为数值解，虚线为近似
  for (ci, prm) in params.enumerate() {
    let (t0, k, h) = prm
    let pts = ()
    let pts2 = ()
    for j in range(0, 61) {
      let t = j / 60 * 30
      let p = h / (1 + calc.exp(-k * (t - t0)))
      pts.push(P(sx(t), sy(p)))
      let p2 = h / (1 + calc.exp(-k * 0.92 * (t - t0 - 0.5)))
      pts2.push(P(sx(t), sy(p2)))
    }
    draw.line(..pts, stroke: (paint: cols.at(ci), thickness: 1.5pt))
    draw.line(..pts2, stroke: (paint: cols.at(ci), thickness: 0.9pt, dash: (5pt, 3pt)))
  }

  // 六个脑区节点团（灰色圆点 + 中心彩色圆点）
  for (ci, (cx, cy)) in cluster-pos.enumerate() {
    for i in range(22) {
      let ang = i * 137.5deg
      let rr = 12 + 16 * calc.sqrt(i / 22)
      let px = cx + rr * calc.cos(ang)
      let py = cy + rr * calc.sin(ang) * 0.9
      draw.circle(P(px, py), radius: 11 * u, fill: rgb(125, 125, 125), stroke: (paint: rgb(70, 70, 70), thickness: 0.5pt))
    }
    draw.circle(P(cx, cy), radius: 12 * u, fill: cols.at(ci), stroke: (paint: black, thickness: 0.6pt))
    // 连接箭头（指向中央曲线）
    draw.line(P(cx, cy), P(x0 + 20, sy(0.45)), stroke: (paint: rgb(120, 120, 120), thickness: 0.8pt, dash: (4pt, 3pt)))
    let rom = ("I", "II", "III", "IV", "V", "VI").at(ci)
    let (lx, ly) = label-pos.at(ci)
    content(P(lx, ly), text(size: fs(26), fill: cols.at(ci))[#rom])
  }
})
