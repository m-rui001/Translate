// 图 4.9：有效电阻与通勤时间关系的四步证明示意（(a)–(d)）
#set page(width: 16cm, height: 10.75cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1718.0
#let PH = 1154.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

// 画六节点图（i、j 通过 2×2 网格相连）
#let draw-net(ox, oy, arrows) = {
  let pts = (
    (75, 150),   // i
    (340, 110),  // 左上
    (630, 110),  // 右上
    (810, 150),  // j
    (340, 355),  // 左下
    (630, 355),  // 右下
  )
  let n = pts.map(p => (p.at(0) + ox, p.at(1) + oy))
  let edges = ((0, 1), (0, 4), (1, 2), (2, 3), (4, 5), (5, 3), (1, 4), (2, 5))
  for (a, b) in edges {
    draw.line(P(..n.at(a)), P(..n.at(b)), stroke: 0.9pt)
  }
  for p in n {
    draw.circle(P(..p), radius: 24 * u, fill: white, stroke: 1.6pt)
  }
  draw.content(P(n.at(0).at(0) - 12, n.at(0).at(1) - 50), anchor: "center", text(size: 12pt)[$i$])
  draw.content(P(n.at(3).at(0) + 12, n.at(3).at(1) - 50), anchor: "center", text(size: 12pt)[$j$])
  if arrows != none {
    for (x, y, dx, dy, st) in arrows {
      let a = P(x + ox, y + oy)
      let b = P(x + ox + dx, y + oy + dy)
      if st == "dbl" {
        draw.line(a, b, stroke: 1.0pt, mark: (both: "stealth", fill: black, scale: 0.7))
      } else {
        draw.line(a, b, stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.7))
      }
    }
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- (a) 注入各顶点度数电流 ----------
  draw-net(0, 0, (
    (75, 255, 0, -70, "in"), (75, 130, 0, -75, "in"), (75, 45, 0, -70, "in"),
    (340, 420, 0, -60, "in"), (340, 190, 0, -75, "in"), (340, 20, 0, -60, "in"),
    (630, 420, 0, -60, "in"), (630, 190, 0, -75, "in"), (630, 20, 0, -60, "in"),
    (810, 130, 0, -75, "in"), (885, 150, 0, 0, "dbl"),
  ))
  draw.content(P(30, 465), anchor: "north-west", text(size: 10pt)[
    在每个顶点注入等于该顶点度数的电流。\
    在顶点 $j$ 抽出 $2m$，$v_(i j) = h_(i j)$。
  ])
  draw.content(P(380, 565), anchor: "center", text(size: 12pt)[$(a)$])

  // ---------- (b) 从 i 抽出电流 ----------
  draw-net(900, 0, (
    (75, 255, 0, -70, "in"), (75, 130, 0, -75, "in"), (75, 25, 0, 0, "dbl"),
    (340, 420, 0, -60, "in"), (340, 190, 0, -75, "in"), (340, 20, 0, -60, "in"),
    (630, 420, 0, -60, "in"), (630, 190, 0, -75, "in"), (630, 20, 0, -60, "in"),
    (810, 130, 0, -75, "in"), (810, 170, 0, 70, "in"), (885, 150, 0, 0, "dbl"),
  ))
  draw.content(P(880, 465), anchor: "north-west", text(size: 10pt)[
    改为从顶点 $i$ 抽出电流。\
    对新电压 $v_(j i) = h_(j i)$。
  ])
  draw.content(P(1240, 565), anchor: "center", text(size: 12pt)[$(b)$])

  // ---------- (c) 反向电流 ----------
  draw-net(0, 590, (
    (30, 740, 0, 0, "dbl"),
    (75, 800, 0, 60, "out"), (75, 750, 0, 80, "out"),
    (340, 555, 0, 60, "out"), (340, 710, 0, 70, "out"), (340, 880, 0, 60, "out"),
    (630, 555, 0, 60, "out"), (630, 710, 0, 70, "out"), (630, 880, 0, 60, "out"),
    (810, 710, 0, 70, "out"), (810, 860, 0, 60, "out"),
  ))
  draw.content(P(30, 985), anchor: "north-west", text(size: 10pt)[
    将 (b) 中的电流反向。\
    对新电压 $-v_(j i) = h_(j i)$。\
    由于 $-v_(j i) = v_(i j)$，故 $h_(j i) = v_(i j)$。
  ])
  draw.content(P(380, 1115), anchor: "center", text(size: 12pt)[$(c)$])

  // ---------- (d) 叠加 ----------
  draw-net(900, 590, (
    (885, 150, 0, 0, "dbl"),
    (870, 740, 0, 0, "dbl"),
  ))
  draw.content(P(1060, 690), anchor: "center", text(size: 12pt)[$2m$])
  draw.content(P(1740, 760), anchor: "center", text(size: 12pt)[$2m$])
  draw.content(P(860, 985), anchor: "north-west", text(size: 10pt)[
    将 (a) 与 (c) 中的电流叠加。\
    $2m r_(i j) = v_(i j) = h_(i j) + h_(j i) = "通勤"(i, j)$。
  ])
  draw.content(P(1240, 1115), anchor: "center", text(size: 12pt)[$(d)$])
})
