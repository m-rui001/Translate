// 图 3.23 —— 25 个版本的实际/计划工作量（主要版本 vs 点版本发布）
// 原图：figures/3.23.png（748×741）
#import "hug13_kit.typ": *

#fig(748, 741, wcm: 10.5, (u, P) => {
  let X(v) = 125 + (v - 1) * 24.5
  let Y(v) = 620 - (v - 0.1) * 400
  let redd = ((5,0.21),(6,0.20),(7,0.26),(8,0.24),(9,0.24),(11,0.22),(15,0.23),(17,0.23),(19,0.24),(20,0.24),(21,0.23),(23,0.19),(24,0.20))
  let cyanp = ((1,1.52),(3,0.71),(4,0.21),(5,0.21),(8,0.24),(9,0.25),(10,0.20),(12,0.18),(13,0.21),(14,0.21),(15,0.23),(16,0.30),(17,0.26),(18,0.20),(20,0.26),(21,0.25),(22,0.23),(23,0.21),(24,0.22),(25,0.21))
  let allp = ()
  for p in redd { allp.push((X(p.at(0)), Y(p.at(1)))) }
  for p in cyanp { allp.push((X(p.at(0)), Y(p.at(1)))) }
  allp = allp.sorted(key: p => p.at(0))
  line(u, allp, color: rgb("#b0b0b0"), w: 1.8pt)
  for p in redd {
    mark(u, "plus", X(p.at(0)), Y(p.at(1)), s: 8, color: red, w: 2.2pt)
  }
  for p in cyanp {
    mark(u, "plus", X(p.at(0)), Y(p.at(1)), s: 8, color: cyan, w: 2.2pt)
  }
  line(u, ((125, 20), (125, 620)), color: ink, w: 1.8pt)
  line(u, ((125, 620), (730, 620)), color: ink, w: 1.8pt)
  for v in (5, 10, 15, 20, 25) {
    line(u, ((X(v), 620), (X(v), 630)), color: ink, w: 1.3pt)
    txt(u, X(v), 660, str(v), size: 9.33pt)
  }
  for v in (0.2, 0.4, 0.6, 0.8, 1.0, 1.2, 1.4) {
    line(u, ((125, Y(v)), (137, Y(v))), color: ink, w: 1.3pt)
    txt(u, 112, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 430, 705, [版本], size: 11pt)
  txt(u, 50, 325, [实际/计划工作量], size: 8.5pt, rot: -90deg)
  // 图例
  swatch(u, 420, 55, 24, fill: red, color: ink, w: 1.8pt)
  txt(u, 500, 73, [主要版本], size: 10.17pt, anchor: "west")
  swatch(u, 420, 112, 24, fill: cyan, color: ink, w: 1.8pt)
  txt(u, 500, 130, [点版本发布], size: 10.17pt, anchor: "west")
})
