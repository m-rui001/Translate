// ============================================================
// 图 2.1 —— 树图（原图 1322×1007；CeTZ 手工重绘，所有坐标/计数显式给出）
// ============================================================
#import "vg_kit.typ": *
#raw-page(1322, 1007, 8.52, (draw, P, base, u) => {
  // 根节点
  tree-node(draw, P, base, 344, 483, 103, $L=0 (.4)$, $L=1 (.6)$)
  draw.line(P(247.18, 488.15), P(952, 131), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(247.18, 488.15), P(952, 373), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(247.18, 488.15), P(952, 634), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(247.18, 488.15), P(952, 876), stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(623.6305382449198, 322.05632456330477), rotate(-26.9deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $A=0 (.5)$))), anchor: "center")
  draw.content(P(604.6462743228003, 284.59170494245024), rotate(-26.9deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $4$))), anchor: "center")
  draw.content(P(617.2336225831122, 449.9841443424149), rotate(-9.3deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $A=1 (.5)$))), anchor: "center")
  draw.content(P(610.4616521971709, 408.533686961441), rotate(-9.3deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $4$))), anchor: "center")
  draw.content(P(609.2283388761094, 585.5355765604427), rotate(11.7deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $A=0 (.25)$))), anchor: "center")
  draw.content(P(617.7391828399005, 544.4069303995975), rotate(11.7deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $3$))), anchor: "center")
  draw.content(P(603.0800096509206, 709.1064515813798), rotate(28.8deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $A=1 (.75)$))), anchor: "center")
  draw.content(P(623.3285730446177, 672.3097712896547), rotate(28.8deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $9$))), anchor: "center")
  tree-node(draw, P, base, 952, 131, 89, $Y=0 (.75)$, $Y=1 (.25)$)
  draw.content(P(1052.94, 91.86), text(size: base * 0.86pt, $3$), anchor: "center")
  draw.content(P(1052.94, 174.26), text(size: base * 0.86pt, $1$), anchor: "center")
  tree-node(draw, P, base, 952, 373, 89, $Y=0 (.75)$, $Y=1 (.25)$)
  draw.content(P(1052.94, 333.86), text(size: base * 0.86pt, $3$), anchor: "center")
  draw.content(P(1052.94, 416.26), text(size: base * 0.86pt, $1$), anchor: "center")
  tree-node(draw, P, base, 952, 634, 89, $Y=0 (1/3)$, $Y=1 (2/3)$)
  draw.content(P(1052.94, 594.86), text(size: base * 0.86pt, $1$), anchor: "center")
  draw.content(P(1052.94, 677.26), text(size: base * 0.86pt, $2$), anchor: "center")
  tree-node(draw, P, base, 952, 876, 89, $Y=0 (1/3)$, $Y=1 (2/3)$)
  draw.content(P(1052.94, 836.86), text(size: base * 0.86pt, $3$), anchor: "center")
  draw.content(P(1052.94, 919.26), text(size: base * 0.86pt, $6$), anchor: "center")
})
