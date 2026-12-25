// ============================================================
// 图 3.1 —— 树图（原图 884×773；CeTZ 手工重绘，所有坐标/计数显式给出）
// ============================================================
#import "vg_kit.typ": *
#raw-page(884, 773, 8.52, (draw, P, base, u) => {
  // 根节点
  tree-node(draw, P, base, 212, 371, 75, $L=0 (.5)$, $L=1 (.5)$)
  draw.line(P(141.5, 374.75), P(636, 93), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(141.5, 374.75), P(636, 286), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(141.5, 374.75), P(636, 495), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(141.5, 374.75), P(636, 680), stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(409.53111156474154, 247.35501213403623), rotate(-29.7deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $A=0 (.5)$))), anchor: "center")
  draw.content(P(388.73898948659854, 210.86271624178525), rotate(-29.7deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $4$))), anchor: "center")
  draw.content(P(402.52633743864266, 350.2540153623527), rotate(-10.2deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $A=1 (.5)$))), anchor: "center")
  draw.content(P(395.1069659648703, 308.91453148877036), rotate(-10.2deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $4$))), anchor: "center")
  draw.content(P(393.4416441438047, 458.6570226269319), rotate(13.7deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $A=0 (0)$))), anchor: "center")
  draw.content(P(403.3657780510866, 417.8463430664255), rotate(13.7deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $0$))), anchor: "center")
  draw.content(P(387.0839929107075, 552.2005421970684), rotate(31.7deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $A=1 (1)$))), anchor: "center")
  draw.content(P(409.1454609902659, 516.4613252753924), rotate(31.7deg, origin: center, box(fill: white, inset: 0.6pt, text(size: base * 0.92pt, $12$))), anchor: "center")
  tree-node(draw, P, base, 636, 93, 64, $Y=0 (.75)$, $Y=1 (.25)$)
  draw.content(P(709.5, 64.5), text(size: base * 0.86pt, $3$), anchor: "center")
  draw.content(P(709.5, 124.5), text(size: base * 0.86pt, $1$), anchor: "center")
  tree-node(draw, P, base, 636, 286, 64, $Y=0 (.75)$, $Y=1 (.25)$)
  draw.content(P(709.5, 257.5), text(size: base * 0.86pt, $3$), anchor: "center")
  draw.content(P(709.5, 317.5), text(size: base * 0.86pt, $1$), anchor: "center")
  tree-node(draw, P, base, 636, 495, 64, $Y=0$, $Y=1$)
  draw.content(P(709.5, 466.5), text(size: base * 0.86pt, $0$), anchor: "center")
  draw.content(P(709.5, 526.5), text(size: base * 0.86pt, $0$), anchor: "center")
  tree-node(draw, P, base, 636, 680, 64, $Y=0 (1/3)$, $Y=1 (2/3)$)
  draw.content(P(709.5, 651.5), text(size: base * 0.86pt, $4$), anchor: "center")
  draw.content(P(709.5, 711.5), text(size: base * 0.86pt, $8$), anchor: "center")
})
