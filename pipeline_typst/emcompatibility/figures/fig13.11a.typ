// 图 13.11a 屏蔽体接缝（搭接）截面与缝隙宽度 W 示意
#import "./_kit.typ": *
#fig(380, 252, 10.5, u => {
  let sh = rgb("#b8b8b8")
  let dk = rgb("#555555")
  // 左：接缝截面（上方 L 形，下方 L 形，中间重叠）
  pl(u, ((94, 40), (130, 38), (130, 104), (270, 104), (270, 142), (94, 142)), close: true, fill: sh, stroke: 0.8pt + dk)
  pl(u, ((44, 176), (140, 176), (140, 204), (270, 204), (270, 238), (44, 238)), close: true, fill: sh, stroke: 0.8pt + dk)
  // 厚度 t 标注
  ln(u, (94, 26), (270, 26), stroke: 0.6pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.35))
  ln(u, (94, 20), (94, 40), stroke: 0.5pt + ink)
  ln(u, (270, 20), (270, 104), stroke: 0.5pt + ink)
  txt(u, 194, 18, "$t$", size: 9pt)
  // 右：正视图（屏蔽板 + 缝隙 W）
  pl(u, ((298, 32), (352, 26), (358, 232), (298, 240)), close: true, fill: sh, stroke: 0.8pt + dk)
  // 孔
  rect(u, 312, 82, 346, 114, fill: white, stroke: 0.6pt + dk)
  txt(u, 329, 98, "$W$", size: 10pt)
  // 缝隙尺寸箭头
  ln(u, (302, 140), (354, 140), stroke: 0.6pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.3))
  ln(u, (302, 128), (302, 152), stroke: 0.5pt + ink)
  ln(u, (354, 128), (354, 152), stroke: 0.5pt + ink)
  txt(u, 328, 164, "$W$", size: 9pt)
})
