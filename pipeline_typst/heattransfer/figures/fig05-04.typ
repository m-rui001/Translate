// =====================================================================
// 图 5.4 —— 一阶温度计对线性升温流的响应（滞后与渐近线）
// 原图：figures/fig05-04.png（1521×992 px）
// 公式：T_thermometer = T_i + b T(e^{-t/T} + t/T - 1)
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 992
#let u = W / 1521
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1521, 992), fill: white, stroke: none)

  // 坐标轴
  let ox = 270
  let oy = 598
  draw.line(P(ox, 840), P(ox, 38), stroke: 2.2pt)
  draw.line(P(ox, 38), P(ox - 11, 68), stroke: 2.2pt)
  draw.line(P(ox, 38), P(ox + 11, 68), stroke: 2.2pt)
  draw.line(P(235, oy), P(1260, oy), stroke: 2.2pt)
  draw.line(P(1260, oy), P(1230, oy - 11), stroke: 2.2pt)
  draw.line(P(1260, oy), P(1230, oy + 11), stroke: 2.2pt)
  draw.content(P(240, 42), text(size: fs(28))[$T$], anchor: "center")
  draw.content(P(1215, 632), text(size: fs(28))[$t$], anchor: "center")
  draw.content(P(250, oy), text(size: fs(26))[$T = T_i$], anchor: "east")
  draw.content(P(250, 840), text(size: fs(26))[$T = T_i - b T$], anchor: "east")
  draw.line(P(250, 840), P(295, 840), stroke: 1.8pt)

  // 斜率（像素/像素）：原图流线 (270,598)→(1090,42)
  let slope = (598 - 42) / (1090 - ox)
  let bT = 242
  let tau = bT / slope

  // T_ext flow = T_i + b t （上方的斜虚线）
  draw.line(P(ox, oy), P(1090, 42), stroke: (paint: black, thickness: 1.8pt, dash: (16pt, 9pt)))
  draw.content(P(688, 262), rotate(-34deg, text(size: fs(24))[$T_"出口" = T_i + b t$]), anchor: "center")

  // T_asymptotic = T_i + b(t - T) （平行的渐近线）
  draw.line(P(ox, 840), P(1120, 840 - slope * (1120 - ox)), stroke: (paint: black, thickness: 1.9pt, dash: (16pt, 9pt)))
  // 文字底衬，避免水平轴/渐近线穿过字形
  draw.line(P(548, 722), P(852, 518), stroke: (paint: white, thickness: fs(32)))
  draw.content(P(700, 620), rotate(-34deg, text(size: fs(24))[$T_"渐近" = T_i + b(t - T)$]), anchor: "center")

  // 温度计响应曲线：T_th = T_i + b T(e^{-t/T} + t/T - 1)
  // 渐近于 T_i - bT + bt：在流线下方纵向偏移 bT = 242 px。
  let pts = ()
  for i in range(121) {
    let x = ox + i / 120 * 850
    let tt = (x - ox) / tau
    let flow = oy - slope * (x - ox)
    let y = flow + bT * (1 - calc.exp(-tt))
    pts.push(P(x, y))
  }
  draw.line(..pts, curve: "catmull-rom", stroke: 3.2pt)

  // 温度计滞后标注：流线与响应曲线之间的竖直双箭头
  let lx = 965
  let ly0 = oy - slope * (lx - ox) + 4
  let ly1 = ly0 + bT * (1 - calc.exp(-(lx - ox) / tau)) - 6
  draw.line(P(lx, ly0), P(lx, ly1), stroke: 1.6pt)
  draw.line(P(lx, ly0), P(lx - 9, ly0 + 20), stroke: 1.6pt)
  draw.line(P(lx, ly0), P(lx + 9, ly0 + 20), stroke: 1.6pt)
  draw.line(P(lx, ly1), P(lx - 9, ly1 - 20), stroke: 1.6pt)
  draw.line(P(lx, ly1), P(lx + 9, ly1 - 20), stroke: 1.6pt)
  draw.content(P(992, 205), text(size: fs(24))[温度], anchor: "west")
  draw.content(P(992, 240), text(size: fs(24))[滞后 = b T], anchor: "west")

  // 指向温度计曲线的引线
  let px = 950
  let py = oy - slope * (px - ox) + bT * (1 - calc.exp(-(px - ox) / tau))
  draw.line(P(1010, 405), P(px + 6, py + 2), stroke: 1.5pt, mark: (end: "stealth", scale: 0.55, fill: black))
  draw.content(P(1015, 408), text(size: fs(24))[$T_"温度计"$], anchor: "west")
  draw.content(P(1015, 458), text(size: fs(23))[$= T_i + b T (e^(-t\/T) + t\/T - 1)$], anchor: "west")

  // ================= 右下：混水室示意 =================
  let bx0 = 810
  let bx1 = 1060
  let by0 = 755
  let by1 = 915
  draw.rect(P(bx0, by0), P(bx1, by1), fill: white, stroke: 2.4pt)
  draw.content(P((bx0 + bx1) / 2, by0 + 65), text(size: fs(24))[混合], anchor: "center")
  draw.content(P((bx0 + bx1) / 2, by0 + 100), text(size: fs(24))[腔], anchor: "center")

  // 热水入口（上）
  let hy = 795
  draw.line(P(555, hy), P(bx0, hy), stroke: 2.2pt)
  draw.line(P(bx0, hy), P(bx0 - 24, hy - 8), stroke: 2.2pt)
  draw.line(P(bx0, hy), P(bx0 - 24, hy + 8), stroke: 2.2pt)
  draw.line(P(735, hy - 16), P(735, hy - 42), stroke: 2.2pt)
  draw.line(P(718, hy - 42), P(752, hy - 42), stroke: 2.4pt)
  draw.circle(P(735, hy), radius: 16 * u * 1cm, fill: white, stroke: 2.2pt)
  draw.line(P(724, hy - 11), P(746, hy + 11), stroke: 2pt)
  draw.line(P(724, hy + 11), P(746, hy - 11), stroke: 2pt)
  draw.content(P(535, hy - 20), text(size: fs(23))[热], anchor: "east")
  draw.content(P(535, hy + 12), text(size: fs(23))[水], anchor: "east")

  // 冷水入口（下）
  let cy = 895
  draw.line(P(550, cy), P(bx0, cy), stroke: 2.2pt)
  draw.line(P(bx0, cy), P(bx0 - 24, cy - 8), stroke: 2.2pt)
  draw.line(P(bx0, cy), P(bx0 - 24, cy + 8), stroke: 2.2pt)
  draw.line(P(735, cy + 16), P(735, cy + 42), stroke: 2.2pt)
  draw.line(P(718, cy + 42), P(752, cy + 42), stroke: 2.4pt)
  draw.circle(P(735, cy), radius: 16 * u * 1cm, fill: white, stroke: 2.2pt)
  draw.line(P(724, cy - 11), P(746, cy + 11), stroke: 2pt)
  draw.line(P(724, cy + 11), P(746, cy - 11), stroke: 2pt)
  draw.content(P(535, cy - 20), text(size: fs(23))[冷], anchor: "east")
  draw.content(P(535, cy + 12), text(size: fs(23))[水], anchor: "east")

  // 出口（右）
  let ey = 860
  draw.line(P(bx1, ey), P(1335, ey), stroke: 2.2pt)
  draw.line(P(1335, ey), P(1310, ey - 9), stroke: 2.2pt)
  draw.line(P(1335, ey), P(1310, ey + 9), stroke: 2.2pt)
  draw.content(P(1310, ey + 44), text(size: fs(24))[出口], anchor: "center")
  // 出口管上的温度计
  let tx = 1145
  draw.line(P(tx, 770), P(tx, ey - 4), stroke: 3.4pt)
  draw.circle(P(tx, ey), radius: 13 * u * 1cm, fill: white, stroke: 2.4pt)
  draw.content(P(tx + 24, 792), text(size: fs(26))[$T$], anchor: "west")
})
