// ============================================================
// 图 5.1 —— 三种总体中的个体（原图 943×180；CeTZ 手工重绘）
// ============================================================
#import "vg_kit.typ": *
#raw-page(943, 180, 15.50, (draw, P, base, u) => {
  draw.circle(P(170, 79), radius: P(235, 79).at(0) - P(170, 79).at(0), fill: white, stroke: _stroke)
  draw.content(P(140.75, 49.75), text(size: base * 0.85pt, $A=1$), anchor: "center")
  draw.content(P(192.75, 108.25), text(size: base * 0.85pt, $U_1=1$), anchor: "center")
  draw.line(P(108.25, 79), P(231.75, 62.75), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(108.25, 79), P(231.75, 97.2), stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(472, 79), radius: P(537, 79).at(0) - P(472, 79).at(0), fill: white, stroke: _stroke)
  draw.content(P(442.75, 49.75), text(size: base * 0.85pt, $A=0$), anchor: "center")
  draw.content(P(494.75, 108.25), text(size: base * 0.85pt, $U_2=1$), anchor: "center")
  draw.line(P(410.25, 79), P(533.75, 62.75), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(410.25, 79), P(533.75, 97.2), stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(773, 79), radius: P(838, 79).at(0) - P(773, 79).at(0), fill: white, stroke: _stroke)
  draw.content(P(773, 79), text(size: base * 1.0pt, $U_0=1$), anchor: "center")
})
