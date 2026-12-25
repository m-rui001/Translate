#import "../_vec_common.typ": *
// 系统发育树（ggtree 风格）：绿色粗枝，青色三角形叶节点，橙色圆为内部节点
#fig(640, 640, 10.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 640), fill: rgb("#4a6741"), stroke: none)
  let st = (paint: rgb("#1a6b1a"), thickness: 7pt, join: "round")
  // 树骨架
  draw.line(P(150, 520), P(150, 110), stroke: st)
  draw.line(P(150, 110), P(400, 110), stroke: st)
  draw.line(P(400, 110), P(400, 70), stroke: st)
  draw.line(P(150, 260), P(300, 260), stroke: st)
  draw.line(P(300, 260), P(300, 220), stroke: st)
  draw.line(P(150, 420), P(300, 420), stroke: st)
  draw.line(P(300, 420), P(300, 360), stroke: st)
  draw.line(P(300, 360), P(480, 360), stroke: st)
  draw.line(P(480, 360), P(480, 320), stroke: st)
  draw.line(P(480, 360), P(480, 470), stroke: st)
  draw.line(P(300, 420), P(300, 560), stroke: st)
  draw.line(P(300, 560), P(480, 560), stroke: st)
  draw.line(P(480, 560), P(480, 520), stroke: st)
  draw.line(P(480, 560), P(480, 610), stroke: st)
  // 叶节点：青色三角 + 数字标签
  let tip(x, y, s) = {
    draw.line(P(x, y - 14), P(x + 22, y), P(x, y + 14), closed: true, fill: rgb("#4fd8e8"), stroke: none)
    t(P, x + 28, y - 18, s, size: 15pt)
  }
  tip(400, 70, [3])
  tip(300, 220, [1])
  tip(480, 320, [6])
  tip(480, 470, [5])
  tip(480, 520, [4])
  tip(480, 610, [2])
  // 内部节点：橙色半透明圆
  for (x, y) in ((150, 110), (150, 260), (300, 360), (480, 560)) {
    draw.circle(P(x, y), radius: 9pt, fill: rgb("#f4734a").transparentize(40%), stroke: none)
  }
  // 图例
  t(P, 560, 250, [is末端], size: 14pt)
  draw.circle(P(560, 290), radius: 9pt, fill: rgb("#f4734a").transparentize(40%), stroke: none)
  t(P, 590, 298, [FALSE], size: 14pt)
  draw.line(P(548, 336), P(570, 336), P(559, 356), closed: true, fill: rgb("#4fd8e8"), stroke: none)
  t(P, 590, 350, [TRUE], size: 14pt)
})
