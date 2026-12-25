// 图 9.2 未指定加热面的典型沸腾曲线与沸腾区域
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.02cm, height: 15.58cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1128
#let ph = 1251
#let u = 14.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 2.0pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图框：x = ΔT 对数 1..2000，y = q 线性 0..14（×10^5）
  let x0 = 195.0
  let x1 = 960.0
  let yt = 95.0
  let yb = 1090.0
  let X(t) = x0 + (x1 - x0) * (calc.log(t, base: 10) - 0.0) / (calc.log(2000, base: 10))
  let Y(q) = yb - (yb - yt) * q / 15.0
  draw.rect(P(x0, yt), P(x1, yb), stroke: 4.0pt)
  // x 轴刻度：1,2,3,4,5,6,7,8,9,10,20...100,200,300...1000,2000
  let xts = (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 2000)
  for v in xts {
    let xx = X(v)
    let hm = if v in (1, 2, 4, 6, 10, 100, 1000, 2000) { 34.0 } else if v in (3, 5, 20, 200, 300, 400, 500, 600) { 22.0 } else { 14.0 }
    draw.line(P(xx, yb), P(xx, yb + hm), stroke: 2.4pt)
    draw.line(P(xx, yt), P(xx, yt - hm * 0.9), stroke: 2.4pt)
  }
  for lb in ((1, "1"), (2, "2"), (4, "4"), (6, "6"), (10, "10"), (100, "100"), (1000, "1000"), (2000, "2000")) {
    L(X(lb.at(0)), yb + 55, lb.at(1), size: 17pt)
  }
  L((x0 + x1) / 2, yb + 130, [壁面过热度 $(T_w - T_"sat") degree "C"$], size: 19pt)
  // y 轴刻度 0..14 每 1（标 0,2,...,14）
  for k in range(0, 15) {
    let yy = Y(k)
    let h = if calc.even(k) { 30.0 } else { 14.0 }
    draw.line(P(x0, yy), P(x0 - h, yy), stroke: 2.4pt)
    draw.line(P(x1, yy), P(x1 + h, yy), stroke: 2.4pt)
    if calc.even(k) {
      L(x0 - 50, yy + 4, str(k), size: 17pt)
    }
  }
  L(35, (yt + yb) / 2, [$"热流密度, q" (10^5 "W/m"^2)$], size: 19pt, rot: -90deg)
  // ===== 沸腾曲线 =====
  // 自然对流段：1→4，q 0.1→0.6
  let nc = ()
  let ncpts = ((1.0, 0.10), (1.5, 0.16), (2.0, 0.24), (2.5, 0.33), (3.0, 0.44), (3.5, 0.54), (4.0, 0.62))
  for p in ncpts { nc.push((X(p.at(0)), Y(p.at(1)))) }
  let ncp = ()
  for p in nc { ncp.push(P(p.at(0), p.at(1))) }
  draw.line(..ncp, stroke: 3.4pt)
  // 核态沸腾段：4→35，q 0.62→11.75 通过 (10,3.5)
  let nb = ()
  let nbpts = ((4.0, 0.62), (5.0, 0.95), (6.0, 1.35), (7.0, 1.85), (8.0, 2.45), (9.0, 3.05), (10.0, 3.5), (11.5, 4.35), (13, 5.2), (15, 6.1), (17, 6.85), (19, 7.6), (21, 8.3), (24, 9.2), (27, 10.0), (30, 10.75), (33, 11.35), (35.0, 11.75))
  for p in nbpts { nb.push((X(p.at(0)), Y(p.at(1)))) }
  let nbp = ()
  for p in nb { nbp.push(P(p.at(0), p.at(1))) }
  draw.line(..nbp, stroke: 3.6pt)
  // 过渡沸腾段（虚线）：35→55 上升到 8.4；以及 45→130 下降到 0.3
  let tr1 = ()
  let t1p = ((35, 11.75), (37, 11.35), (40, 10.85), (43, 10.25), (46, 9.75), (50, 9.05), (55, 8.4))
  for p in t1p { tr1.push(P(X(p.at(0)), Y(p.at(1)))) }
  draw.line(..tr1, stroke: 3.2pt, dash: (20pt, 12pt))
  let tr2 = ()
  let t2p = ((45, 3.4), (48, 3.0), (52, 2.55), (57, 2.1), (63, 1.65), (70, 1.25), (80, 0.88), (92, 0.60), (105, 0.42), (118, 0.33), (130, 0.30))
  for p in t2p { tr2.push(P(X(p.at(0)), Y(p.at(1)))) }
  draw.line(..tr2, stroke: 3.2pt, dash: (20pt, 12pt))
  // 膜态沸腾段：130→1200，上凸上升到 14.2
  let fb = ()
  let fbpts = ((130, 0.30), (150, 0.34), (170, 0.42), (195, 0.6), (220, 0.85), (250, 1.2), (290, 1.65), (330, 2.2), (380, 2.95), (440, 3.95), (500, 5.0), (580, 6.6), (660, 8.1), (750, 9.9), (850, 11.4), (950, 12.7), (1100, 14.1), (1180, 14.8))
  for p in fbpts { fb.push((X(p.at(0)), Y(p.at(1)))) }
  let fbp = ()
  for p in fb { fbp.push(P(p.at(0), p.at(1))) }
  draw.line(..fbp, stroke: 3.6pt)
  // 数据圆点（空心圆）：qmin 点、qmax 点、核态起点
  draw.circle(P(X(4.0), Y(0.62)), radius: 12 * u, fill: white, stroke: 3.2pt)
  draw.circle(P(X(10.0), Y(3.5)), radius: 12 * u, fill: white, stroke: 3.2pt)
  draw.circle(P(X(35.0), Y(11.75)), radius: 12 * u, fill: white, stroke: 3.2pt)
  draw.circle(P(X(130.0), Y(0.30)), radius: 12 * u, fill: white, stroke: 3.2pt)
  // 水平虚线 qmax、qmin
  draw.line(P(X(1.0), Y(11.75)), P(X(2000), Y(11.75)), stroke: 2.4pt, dash: (26pt, 14pt))
  draw.line(P(X(1.0), Y(0.30)), P(X(2000), Y(0.30)), stroke: 2.4pt, dash: (26pt, 14pt))
  L(85, Y(11.75), $q_"max"$, size: 18pt)
  L(1000, Y(0.30), $q_"min"$, size: 18pt)
  // 区域分界竖线：x=9, x=35, x=175, x=1150
  draw.line(P(X(9), yt + 25), P(X(9), Y(3.5)), stroke: 2.6pt)
  draw.line(P(X(37), yt + 25), P(X(37), Y(11.75)), stroke: 2.6pt)
  draw.line(P(X(37), Y(11.75)), P(X(37), Y(0.42)), stroke: 2.6pt)
  draw.line(P(X(175), yt + 25), P(X(175), Y(0.4)), stroke: 2.6pt)
  // 顶部分区双向箭头与文字
  // 区域 1: 孤立气泡区（4..10）— 文字在左下
  L(295, 770, [区域], size: 17pt, anchor: "start")
  L(295, 812, [孤立], size: 17pt, anchor: "start")
  L(295, 855, [气泡], size: 17pt, anchor: "start")
  draw.line(P(420, 860), P(470, 860), P(520, 895), stroke: 2.6pt)
  arrow((470, 860), (515, 900), stroke: 2.6pt)
  // 区域 2: 汽柱喷射区（10..37）
  let arr2 = ()
  draw.line(P(X(10), yt + 40), P(X(37), yt + 40), stroke: 2.4pt)
  arrow((X(10), yt + 40), (X(10) + 10, yt + 40), stroke: 2.4pt)
  arrow((X(37), yt + 40), (X(37) - 10, yt + 40), stroke: 2.4pt)
  L((X(10) + X(37)) / 2, yt + 95, [区域], size: 17pt)
  L((X(10) + X(37)) / 2, yt + 140, [射流与], size: 17pt)
  L((X(10) + X(37)) / 2, yt + 185, [与], size: 17pt)
  L((X(10) + X(37)) / 2, yt + 230, [柱状流], size: 17pt)
  // 区域 3: 过渡沸腾区（37..175）
  draw.line(P(X(40), yt + 40), P(X(170), yt + 40), stroke: 2.4pt)
  arrow((X(40), yt + 40), (X(40) + 10, yt + 40), stroke: 2.4pt)
  arrow((X(170), yt + 40), (X(170) - 10, yt + 40), stroke: 2.4pt)
  L((X(40) + X(170)) / 2, yt + 95, [过渡], size: 17pt)
  L((X(40) + X(170)) / 2, yt + 140, [沸腾], size: 17pt)
  L((X(40) + X(170)) / 2, yt + 185, [流态], size: 17pt)
  // 区域 4: 膜态沸腾区（175..1200）
  draw.line(P(X(190), yt + 40), P(X(1100), yt + 40), stroke: 2.4pt)
  arrow((X(190), yt + 40), (X(190) + 10, yt + 40), stroke: 2.4pt)
  arrow((X(1100), yt + 40), (X(1100) - 10, yt + 40), stroke: 2.4pt)
  L((X(190) + X(1100)) / 2, yt + 95, [膜态], size: 17pt)
  L((X(190) + X(1100)) / 2, yt + 140, [沸腾], size: 17pt)
  L((X(190) + X(1100)) / 2, yt + 185, [流态], size: 17pt)
  // 曲线上斜排文字：核态沸腾区
  L((X(10) + X(39)) / 2 - 18, 610, [整个范围称为核态沸腾], size: 16pt, rot: -68deg)
  // 饱和水说明框
  draw.rect(P(250, 420), P(420, 610), stroke: 3.0pt, fill: white)
  L(335, 452, [饱和], size: 18pt)
  L(335, 495, [水，在], size: 18pt)
  L(335, 538, [平板上，], size: 18pt)
  L(335, 581, [1 atm，], size: 18pt)
  L(335, 624, [], size: 18pt)
  // 自然对流 & Boiling begins 标注
  L(130, 940, [自然], size: 17pt)
  L(130, 982, [对流], size: 17pt)
  draw.line(P(205, 1000), P(250, 1000), P(300, 1035), stroke: 2.4pt)
  arrow((250, 1000), (295, 1045), stroke: 2.4pt)
  L(430, 975, [沸腾], size: 17pt)
  L(430, 1017, [开始], size: 17pt)
  draw.line(P(385, 1020), P(330, 1020), P(280, 1055), stroke: 2.4pt)
  arrow((330, 1020), (275, 1060), stroke: 2.4pt)
})
