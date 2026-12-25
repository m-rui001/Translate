#import "../_vec_common.typ": *
// 系统发育树与同一棵树的层次聚类图（根 R，叶 A–D）
#fig(1141, 1372, 10.5 / 1141, P => {
  draw.rect(P(0, 0), P(1141, 1372), fill: rgb("#4a6741"), stroke: none)
  let st = (paint: rgb("#101010"), thickness: 7pt, join: "round")
  // 主干与分支
  draw.line(P(470, 90), P(470, 410), stroke: st)
  draw.line(P(210, 410), P(790, 410), stroke: st)
  draw.line(P(210, 410), P(210, 1270), stroke: st)
  draw.line(P(790, 410), P(790, 1270), stroke: st)
  draw.line(P(570, 680), P(790, 680), stroke: st)
  draw.line(P(570, 680), P(570, 1270), stroke: st)
  draw.line(P(430, 940), P(610, 940), stroke: st)
  draw.line(P(430, 940), P(430, 1270), stroke: st)
  draw.line(P(610, 940), P(610, 1270), stroke: st)
  // 标签
  t(P, 430, 55, [R], size: 20pt)
  for (x, s) in ((215, [A]), (430, [B]), (615, [C]), (790, [D])) {
    t(P, x - 12, 1320, s, size: 18pt)
  }
})
