// 图 13.11b 屏蔽体接缝搭接处的间隙 D 截面与正视孔 D
#import "./_kit.typ": *
#fig(380, 256, 10.5, u => {
  let sh = rgb("#b8b8b8")
  let dk = rgb("#555555")
  // 左：两组 L 形搭接，中间间隙 D
  pl(u, ((94, 72), (130, 70), (130, 128), (270, 128), (270, 166), (94, 166)), close: true, fill: sh, stroke: 0.8pt + dk)
  pl(u, ((44, 194), (140, 194), (140, 224), (270, 224), (270, 252), (44, 252)), close: true, fill: sh, stroke: 0.8pt + dk)
  // t 标注
  ln(u, (94, 66), (270, 66), stroke: 0.6pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.35))
  ln(u, (94, 60), (94, 82), stroke: 0.5pt + ink)
  ln(u, (270, 60), (270, 128), stroke: 0.5pt + ink)
  txt(u, 194, 58, "$t$", size: 9pt)
  // D 间隙标注
  ln(u, (282, 166), (282, 194), stroke: 0.6pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.3))
  ln(u, (270, 166), (292, 166), stroke: 0.5pt + ink)
  ln(u, (270, 194), (292, 194), stroke: 0.5pt + ink)
  txt(u, 296, 180, "$D$", size: 9pt)
  // 右：正视图
  pl(u, ((312, 40), (368, 34), (372, 232), (312, 240)), close: true, fill: sh, stroke: 0.8pt + dk)
  // 上方窄缝（D）与下方圆孔
  rect(u, 324, 92, 352, 112, fill: white, stroke: 0.6pt + dk)
  txt(u, 338, 102, "$D$", size: 8pt)
  ln(u, (318, 82), (358, 82), stroke: 0.6pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.28))
  ln(u, (318, 76), (318, 92), stroke: 0.5pt + ink)
  ln(u, (358, 76), (358, 92), stroke: 0.5pt + ink)
  circ(u, 338, 142, 14, fill: white, stroke: 0.6pt + dk)
  circ(u, 338, 142, 9, fill: white, stroke: 0.5pt + dk)
})
