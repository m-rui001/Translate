// =====================================================================
// mechinterp 图组公共绘图辅助（CeTZ 0.5.3）
// 坐标约定：原图像素坐标（左上原点、y 向下），P(x,y) 转画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": draw
#let ink = rgb("#222222")
#let linecol = rgb("#333333")

#let rrect(P, x, y, w, h, fill: white, stroke: none, r: 6, u: 1) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: fill, stroke: stroke, radius: r * u)
}
#let txt(P, x, y, body, size: 6pt, fill: ink, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, body))
}
// 梯形（上底/下底宽度不同）：用于 EMBED/UNEMBED 模块
#let trap(P, cx, cy, wtop, wbot, h, fill, scol: none, sw: 1pt) = {
  draw.line(P(cx - wtop/2, cy - h/2), P(cx + wtop/2, cy - h/2), P(cx + wbot/2, cy + h/2),
    P(cx - wbot/2, cy + h/2), close: true, fill: fill,
    stroke: if scol == none { none } else { (paint: scol, thickness: sw) })
}
// 菱形（MLP 模块）
#let diamond(P, cx, cy, w, h, fill, scol: none, sw: 1pt) = {
  draw.line(P(cx, cy - h/2), P(cx + w/2, cy), P(cx, cy + h/2), P(cx - w/2, cy), close: true,
    fill: fill, stroke: if scol == none { none } else { (paint: scol, thickness: sw) })
}
// 带“+”的圆形相加节点
#let plusnode(P, cx, cy, r, w: 1.2pt, u: 1) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: ink, thickness: w))
  draw.line(P(cx - r*0.6, cy), P(cx + r*0.6, cy), stroke: (paint: ink, thickness: w))
  draw.line(P(cx, cy - r*0.6), P(cx, cy + r*0.6), stroke: (paint: ink, thickness: w))
}
// 实心箭头（折线 + 三角头）
#let arrow(P, x0, y0, x1, y1, w: 1.3pt, col: ink, head: 7) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: w), mark: (end: "stealth", scale: 0.55, fill: col, stroke: none))
}
