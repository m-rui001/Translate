// ============================================================
// 图 32-2：模型空间 OBB 与 AABB 空间的坐标变换（849×316 像素）
// 左：蜥蜴位于旋转平行四边形 OBB 中，射线 O→d；右：AABB 空间中
// 蜥蜴轴对齐，射线 O′→d′；变换箭头 M_OBB = TRS 与 M_OBB^{-1}。
// ============================================================
#set page(width: 849pt, height: 316pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let lgreen = rgb(190, 215, 120)
#let gray = rgb(180, 180, 180)

// 简化蜥蜴（黑灰色弯曲剪影）
#let lizard(cx, cy, s, rot: 0deg) = {
  // 身体弧线 + 尾巴 + 头
  let pts = ()
  for k in range(21) {
    let t = k / 20
    let u = (t - 0.5) * 120 * s
    let v = 30 * s * calc.sin(t * 3.14) - 18 * s
    pts.push((cx + u * calc.cos(rot) - v * calc.sin(rot), -(cy + u * calc.sin(rot) + v * calc.cos(rot))))
  }
  draw.line(..pts, stroke: 12pt * s + rgb(70, 70, 70))
  // 尾巴（细）
  draw.line(P(cx - 60 * s * calc.cos(rot), cy - 60 * s * calc.sin(rot)), P(cx - 112 * s * calc.cos(rot), cy - 112 * s * calc.sin(rot)), stroke: 3pt * s + rgb(70, 70, 70))
  // 头
  draw.circle(P(cx + 70 * s * calc.cos(rot), cy + 70 * s * calc.sin(rot)), radius: 14 * s, fill: rgb(70, 70, 70), stroke: none)
  // 四肢
  draw.line(P(cx - 20 * s, cy + 6 * s), P(cx - 34 * s, cy + 30 * s), stroke: 4pt * s + rgb(70, 70, 70))
  draw.line(P(cx + 22 * s, cy + 4 * s), P(cx + 36 * s, cy + 28 * s), stroke: 4pt * s + rgb(70, 70, 70))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 316), fill: white, stroke: none)

  // ---------- 左：OBB in Model Space ----------
  // 旋转的方形 OBB
  let p = (P(150, 132), P(280, 68), P(390, 148), P(260, 214))
  draw.line(..p, close: true, fill: lgreen.transparentize(20%), stroke: 1.6pt + rgb(70, 110, 180))
  // 内部蜥蜴（斜向）
  lizard(272, 140, 1.0, rot: 14deg)
  // 射线 O -> d
  draw.circle(P(72, 96), radius: 4, fill: black, stroke: none)
  draw.line(P(72, 96), P(348, 180), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(58, 86), anchor: "center", text(size: 14pt, style: "italic")[$O$])
  draw.content(P(330, 176), anchor: "west", text(size: 14pt, style: "italic")[$d$])
  draw.content(P(255, 250), anchor: "center", text(size: 14pt)[模型空间中的 OBB])

  // ---------- 中间变换箭头 ----------
  // 上箭头（向右）
  draw.line(P(430, 104), P(590, 104), stroke: 2pt + rgb(120, 70, 170), mark: (end: "stealth", scale: 0.7, fill: rgb(120, 70, 170)))
  draw.content(P(510, 80), anchor: "center", text(size: 13pt)[$M_"OBB" = bold(T) bold(R) bold(S)$])
  // 下箭头（向左）
  draw.line(P(590, 180), P(430, 180), stroke: 2pt + rgb(60, 110, 190), mark: (end: "stealth", scale: 0.7, fill: rgb(60, 110, 190)))
  draw.content(P(510, 200), anchor: "center", text(size: 13pt)[$M_"OBB"^(-1)$])

  // ---------- 右：AABB Space ----------
  // 黄色虚线 AABB 方格
  draw.rect(P(636, 58), P(762, 208), fill: rgb(250, 245, 220).transparentize(40%), stroke: (paint: rgb(190, 170, 80), thickness: 1.4pt, dash: "dashed"))
  draw.rect(P(656, 78), P(736, 188), fill: none, stroke: (paint: rgb(190, 170, 80), thickness: 1.2pt, dash: "dashed"))
  // 轴对齐蜥蜴
  lizard(650, 136, 0.8, rot: 90deg)
  // 射线 O' -> d'
  draw.circle(P(690, 236), radius: 4, fill: black, stroke: none)
  draw.line(P(690, 236), P(790, 66), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(704, 252), anchor: "center", text(size: 14pt, style: "italic")[$O'$])
  draw.content(P(800, 58), anchor: "west", text(size: 14pt, style: "italic")[$d'$])
  draw.content(P(698, 282), anchor: "center", text(size: 14pt)[AABB 空间])
  // t1/t2 标记
  draw.content(P(736, 190), anchor: "west", text(size: 12pt, style: "italic")[$t_1$])
  draw.content(P(776, 156), anchor: "west", text(size: 12pt, style: "italic")[$t_2$])

  draw.line(P(14, 300), P(836, 300), stroke: 4pt + rgb(0, 71, 49))
})
