// 原图：figures/ch18_19.png（819×1325px）。SecondGame ONA 点图与平均网络（蓝色粗带）。
// 上半部：散点、均值方块与置信区间（虚线箱）；下半部：SecondGame (blue) 平均网络（节点较大）。原图 18_20 与其完全相同。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 819
#let H = 1325
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 1325 / 819 * 1cm, margin: 0pt, fill: white)

#let pts = (
  (533,60),(550,78),(651,81),(711,98),(546,114),(684,121),(577,130),(520,138),(754,141),
  (709,149),(652,158),(681,173),(580,200),(714,200),(500,224),(676,255),(641,260),(404,322),
  (688,355),(741,356),(600,225),(612,235),(620,245),(632,250),(645,242),(660,248),(628,220),
  (615,210),(605,190),(668,230),(650,235),(636,265),(620,270),(660,275),(680,240),(690,225),
)

// 旋转后的 ONA 节点（基准 19 图）
#let N = (
  DR: (410, 810, 15.0, "Design.Reasoning", "south", 0, -20),
  TC: (254, 850, 13.5, "Technical.Constraints", "south", -8, -18),
  Client: (315, 945, 6.0, "Client.and.Consultant.Requests", "east", -10, 4),
  Collab: (140, 990, 6.5, "Collaboration", "north-west", -6, -6),
  Perf: (510, 1045, 14.0, "Performance.Parameters", "south-east", 6, 12),
  Data: (305, 1165, 15.0, "Data", "east", 12, -2),
)
#let edges = (
  ("TC", "DR", 0.62), ("TC", "Data", 0.55), ("TC", "Perf", 0.50), ("DR", "Client", 0.55),
  ("DR", "Data", 0.48), ("Data", "Perf", 0.58), ("Perf", "Client", 0.42), ("DR", "Perf", 0.25),
  ("TC", "Client", 0.20), ("DR", "Collab", 0.10), ("TC", "Collab", 0.08), ("Data", "Collab", 0.08),
)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "points (dots), mean point (square), and confidence interval (box)", y: 20, font-px: 14.0)
  ena-axes(P, 575, 210, 323, 811, 38, 430)
  ena-points(P, u, W, pts, color: rgb("#2a3ac8"), r: 4.0)
  draw.rect(P(590, 282), P(700, 196), fill: none, stroke: (paint: rgb("#3040c0"), thickness: 1.2pt, dash: "dashed"))
  draw.rect(P(637, 246), P(647, 236), fill: rgb("#2a3ac8"), stroke: none)

  ena-title(P, W, H, "第二局（蓝）平均网络", y: 470, font-px: 14.0)
  ena-axes(P, 352, 972, 10, 695, 495, 1317)
  let pos = (:)
  for (k, v) in N { pos.insert(k, (v.at(0), v.at(1))) }
  for pr in (("TC","DR"),("TC","Data"),("TC","Perf"),("TC","Client"),("TC","Collab"),("DR","Data"),("DR","Perf"),("DR","Client"),("DR","Collab"),("Data","Perf"),("Data","Client"),("Data","Collab"),("Perf","Client"),("Perf","Collab"),("Client","Collab")) {
    let a = pos.at(pr.at(0)); let b = pos.at(pr.at(1))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.6pt + rgb("#888888").transparentize(75%))
  }
  for e in edges {
    let (a, b, w) = e
    let pa = pos.at(a); let pb = pos.at(b)
    draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)), stroke: (40 * w * u * 1cm) + rgb("#5a5fd0").transparentize(58%))
  }
  for (k, v) in N {
    let (x, y, r, lab, anc, ox, oy) = v
    draw.circle(P(x, y), radius: r * u * 1cm, fill: rgb("#2b2b3a"), stroke: none)
    draw.circle(P(x, y), radius: r * 0.30 * u * 1cm, fill: rgb("#c8c8f0"), stroke: none)
    draw.content(P(x + ox, y + oy), text(font: "Arial", size: 10.5 * 14.0 / W * 28.35 * 1pt, fill: rgb("#333333"))[#lab], anchor: anc, padding: 0pt)
  }
})
