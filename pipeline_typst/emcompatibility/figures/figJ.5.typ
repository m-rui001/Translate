// 图 J.5 欧亚符合性标志（EAC）
#import "./_kit.typ": *
#fig(118, 130, 7.5, u => {
  let dk = rgb("#1a1a1a")
  // E 形块字
  rect(u, 34, 30, 46, 100, fill: dk, stroke: none)
  rect(u, 34, 30, 64, 40, fill: dk, stroke: none)
  rect(u, 34, 60, 64, 70, fill: dk, stroke: none)
  rect(u, 34, 90, 64, 100, fill: dk, stroke: none)
  // A 形
  pl(u, ((54, 100), (62, 30), (70, 30), (86, 100)), stroke: 7.5pt + dk)
  pl(u, ((60, 74), (80, 74)), stroke: 7.5pt + dk)
  // C 形（右开口）
  pl(u, ((102, 30), (102, 100)), stroke: 8pt + dk)
  pl(u, ((102, 30), (116, 30)), stroke: 8pt + dk)
  pl(u, ((102, 100), (116, 100)), stroke: 8pt + dk)
})
