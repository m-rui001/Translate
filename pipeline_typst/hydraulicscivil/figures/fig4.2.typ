// =====================================================================
// 图 4.2 —— 旋转流体微元在圆周四处的方位（左：旋转后的标注；右：标准方位）
// 原图：figures/fig4.2.png（1100×452）
// 每幅图：大圆（流线）、圆心旋转箭头与角点小方块 ABCD（实线/虚线各半）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1100
#let H = 452
#let k = kit(W, H, wcm: 13.5)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let dashl = (7pt, 4pt)

// 旋转箭头：以 (cx,cy) 为圆心的逆时针弧 + 箭头
#let rotarr(cx, cy) = {
  draw.circle(P(cx - 1, cy + 6), radius: 5 * u, fill: ink)
  let pts = ()
  for i in range(17) {
    let a = (10 + 105 * i / 16) * calc.pi / 180
    pts.push(P(cx + 42 + 52 * calc.cos(a), cy - 18 - 52 * calc.sin(a)))
  }
  draw.line(..pts, stroke: st(ink, 2.2pt))
  // 箭头头部（指向左）
  let tip = (cx - 4, cy - 70)
  draw.line(P(tip.at(0), tip.at(1)), P(tip.at(0) + 20, tip.at(1) + 4), stroke: st(ink, 2.0pt))
  draw.line(P(tip.at(0), tip.at(1)), P(tip.at(0) + 8, tip.at(1) - 15), stroke: st(ink, 2.0pt))
}

// 半实半虚方块：x0..x1, y0..y1，vertical=true 表示左右半（实左/虚右），否则上下半（实上/虚下）
#let halfbox(x0, y0, x1, y1, solid: "right") = {
  if solid == "right" {
    // 左半虚线、右半实线
    let xm = (x0 + x1) / 2
    draw.line(P(x0, y0), P(xm, y0), stroke: st(ink, 1.6pt, dash: dashl))
    draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 1.6pt, dash: dashl))
    draw.line(P(x0, y1), P(xm, y1), stroke: st(ink, 1.6pt, dash: dashl))
    draw.line(P(xm, y0), P(x1, y0), P(x1, y1), P(xm, y1), stroke: st(ink, 1.8pt))
  } else if solid == "left" {
    let xm = (x0 + x1) / 2
    draw.line(P(x0, y0), P(xm, y0), P(xm, y1), P(x0, y1), close: true, stroke: st(ink, 1.8pt))
    draw.line(P(xm, y0), P(x1, y0), P(x1, y1), P(xm, y1), stroke: st(ink, 1.6pt, dash: dashl))
  } else if solid == "top" {
    let ym = (y0 + y1) / 2
    draw.line(P(x0, y0), P(x1, y0), P(x1, ym), P(x0, ym), close: true, stroke: st(ink, 1.8pt))
    draw.line(P(x0, ym), P(x0, y1), P(x1, y1), P(x1, ym), stroke: st(ink, 1.6pt, dash: dashl))
  } else if solid == "top-tight" {
    // 左/右/底实线，顶虚线（右图下方方块）
    draw.line(P(x0, y0), P(x0, y1), P(x1, y1), P(x1, y0), stroke: st(ink, 1.8pt))
    draw.line(P(x0, y0), P(x1, y0), stroke: st(ink, 1.6pt, dash: dashl))
  } else if solid == "left-bottom" {
    // 左 + 底实线，顶 + 右虚线（右上/右下方块）
    draw.line(P(x0, y0), P(x0, y1), P(x1, y1), stroke: st(ink, 1.8pt))
    draw.line(P(x0, y0), P(x1, y0), P(x1, y1), stroke: st(ink, 1.6pt, dash: dashl))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图 =================
  draw.circle(P(258, 182), radius: 163 * u, stroke: st(ink, 2.0pt))
  rotarr(255, 187)

  // 上方方块（y 方向被上边界截断）
  halfbox(215, -3, 301, 63, solid: "right")
  // 左方块：左半虚、右半实（solid: left 表示实左半）
  halfbox(50, 145, 135, 230, solid: "right")
  // 右方块：左半实、右半虚
  halfbox(384, 145, 466, 230, solid: "left")
  // 下方块：上半实、下半虚
  halfbox(215, 305, 301, 395, solid: "top")

  // 左图标注（整体顺时针旋转 90°）
  let rl(x, y, s) = txt(x, y, s, size: 13pt, angle: 90deg)
  rl(196, 55, [D])
  rl(318, 55, [A])
  rl(38, 153, [B])
  rl(38, 238, [C])
  rl(152, 153, [A])
  rl(152, 238, [D])
  rl(356, 153, [D])
  rl(482, 153, [C])
  rl(356, 238, [A])
  rl(482, 238, [B])
  rl(196, 318, [A])
  rl(318, 318, [D])
  rl(196, 398, [B])
  rl(318, 398, [C])

  // ================= 右图 =================
  draw.circle(P(841, 182), radius: 163 * u, stroke: st(ink, 2.0pt))
  rotarr(838, 187)

  // 上方块：左+底实、右+顶虚
  halfbox(799, 5, 885, 63, solid: "left-bottom")
  // 左方块：左半实、右半虚
  halfbox(632, 145, 717, 230, solid: "left")
  // 右方块：左半实、右半虚
  halfbox(966, 145, 1051, 230, solid: "left")
  // 下方块：左+底实、顶+右虚
  halfbox(799, 305, 885, 395, solid: "left-bottom")

  // 右图标注（正立）
  txt(783, 88, [A], size: 13pt)
  txt(902, 88, [B], size: 13pt)
  txt(618, 150, [D], size: 13pt)
  txt(725, 150, [C], size: 13pt)
  txt(618, 246, [A], size: 13pt)
  txt(725, 246, [B], size: 13pt)
  txt(952, 150, [D], size: 13pt)
  txt(1058, 150, [C], size: 13pt)
  txt(952, 246, [A], size: 13pt)
  txt(1058, 246, [B], size: 13pt)
  txt(783, 318, [D], size: 13pt)
  txt(902, 318, [C], size: 13pt)
  txt(783, 404, [A], size: 13pt)
  txt(902, 404, [B], size: 13pt)
})
