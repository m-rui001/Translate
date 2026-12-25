// =====================================================================
// 图 4.11 —— 二维单元表示：孔（零件轮廓，a）与刀具（b）的极坐标描述
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-11.png（901×349 px）
// 左图 (a)：中心在 (152,172)；实线内圆 + 虚线外圆 + 一圈灰色径向刻度，
//            半径 r_part(φ,z) 与角度 φ 的示意弧；下方注“二维单元表示孔”。
// 右图 (b)：中心在 (698,172)；四条灰色刀具条带位于 45° 对角方向，
//            标出刀具中心、半径 r_tool 与 r_tool(φ0)；下方注“二维单元表示刀具”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 901
#set page(width: 14cm, height: 349 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#9a9a9a")

// 极坐标点（屏幕角度 deg：0° 向右，90° 向下，y 向下）
#let pol(cx, cy, r, deg) = {
  let a = deg * calc.pi / 180
  (cx + r * calc.cos(a), cy + r * calc.sin(a))
}

// 采样圆弧为折线：角度 a0→a1（屏幕角度，度）
#let arc-pts(cx, cy, r, a0, a1, n: 24) = {
  let pts = ()
  for i in range(n + 1) {
    let a = a0 + (a1 - a0) * i / n
    pts.push(pol(cx, cy, r, a))
  }
  pts
}

// 实心三角箭头头部：从 (x,y) 指向 (tx,ty)
#let head(x, y, tx, ty, size: 9) = {
  let dx = tx - x
  let dy = ty - y
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  // 垂直方向向量
  let px = -uy
  let py = ux
  let bx = tx - ux * size
  let by = ty - uy * size
  let hw = size * 0.42
  draw.line(
    P(tx, ty),
    P(bx + px * hw, by + py * hw),
    P(bx - px * hw, by - py * hw),
    close: true,
    fill: c-ink,
    stroke: none,
  )
}

// 带箭头的引线（尾部起点 → 箭头终点）
#let leader(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 0.9pt + c-ink)
  head(x0, y0, x1, y1)
}

// 画一个极坐标盘：实线内圆、虚线外圆、径向灰刻度
#let disk(cx, cy, inner: 68, dashed: 84, tick: 103) = {
  // 内圈实线圆
  draw.line(..arc-pts(cx, cy, inner, 0, 360, n: 60).map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.2pt + c-ink)
  // 外圈虚线圆
  draw.line(..arc-pts(cx, cy, dashed, 0, 360, n: 72).map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: c-ink, thickness: 0.9pt, dash: "dashed"))
  // 一圈灰色径向刻度（每 10°，位于外虚线圆之外）
  for k in range(36) {
    let a = k * 10
    let p0 = pol(cx, cy, dashed, a)
    let p1 = pol(cx, cy, tick, a)
    draw.line(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), stroke: 1.0pt + c-gray)
  }
}

#canvas({
  draw.rect(P(0, 0), P(901, 349), fill: white, stroke: none)

  // =================== 左图 (a)：零件（孔）===================
  let cx = 152
  let cy = 172
  disk(cx, cy)

  // 坐标系：x 轴（向右箭头）、y 轴（向上箭头）
  draw.line(P(30, cy), P(280, cy), stroke: 1.1pt + c-ink)
  head(250, cy, 284, cy)
  draw.line(P(cx, 330), P(cx, 40), stroke: 1.1pt + c-ink)
  head(cx, 55, cx, 32)
  draw.content(P(294, 176), text(size: 8.5pt)[x], anchor: "center")
  draw.content(P(158, 28), text(size: 8.5pt)[y], anchor: "center")

  // 角度 φ 的示意弧（自 x 轴负向绕到下方，半径 26）与箭头
  let ap = arc-pts(cx, cy, 26, 175, 78, n: 20)
  draw.line(..ap.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + c-ink)
  // 弧末端小箭头（指向下方约 78°）
  let e0 = pol(cx, cy, 26, 78)
  let e1 = pol(cx, cy, 26, 74)
  head(e0.at(0), e0.at(1), e1.at(0), e1.at(1), size: 7)
  draw.content(P(152, 196), text(size: 9pt)[$phi$], anchor: "center")

  // 半径标注 r_part(φ,z) 与“零件”
  leader(242, 58, 202, 103)
  draw.content(P(250, 48), text(size: 7.6pt)[$r_"part" (phi, z)$], anchor: "center")
  leader(268, 102, 240, 120)
  draw.content(P(282, 99), text(size: 7.6pt)[零件], anchor: "center")

  // =================== 右图 (b)：刀具 ===================
  let bx = 698
  let by = 172
  disk(bx, by)

  // 四条灰色刀具条带（45°、135°、225°、315°，从内圆到外圆附近）
  for a in (45, 135, 225, 315) {
    let p0 = pol(bx, by, 68, a)
    let p1 = pol(bx, by, 105, a)
    draw.line(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), stroke: (paint: rgb("#666666"), thickness: 2.6pt, cap: "round"))
  }

  // 坐标轴
  draw.line(P(578, by), P(838, by), stroke: 1.1pt + c-ink)
  head(812, by, 846, by)
  draw.line(P(bx, 330), P(bx, 40), stroke: 1.1pt + c-ink)
  head(bx, 55, bx, 32)
  draw.content(P(832, 178), text(size: 8.5pt)[x], anchor: "center")
  draw.content(P(704, 28), text(size: 8.5pt)[y], anchor: "center")

  // 刀具中心（小圆 + 引线）
  draw.circle(P(699, 160), radius: 5 * u, fill: white, stroke: 1.0pt + c-ink)
  leader(703, 164, 792, 228)
  draw.content(P(826, 240), text(size: 7.6pt)[刀具中心], anchor: "center")

  // 半径 r_tool(φ0)（指向左上方虚线圆）与 r_tool（指向右侧虚线圆）
  leader(790, 82, 738, 98)
  draw.content(P(820, 70), text(size: 7.6pt)[$r_"tool" (phi_0)$], anchor: "center")
  leader(786, 124, 770, 128)
  draw.content(P(814, 119), text(size: 7.6pt)[$r_"tool"$], anchor: "center")

  // =================== 底部文字 ===================
  draw.content(P(152, 336), text(size: 8pt)[(a)], anchor: "center")
  draw.content(P(690, 336), text(size: 8pt)[(b)], anchor: "center")
  // 左图说明：二维单元表示孔
  draw.content(P(272, 301), text(size: 6.6pt)[二维单元], anchor: "center")
  draw.content(P(272, 320), text(size: 6.6pt)[表示], anchor: "center")
  draw.content(P(272, 341), text(size: 6.6pt)[孔], anchor: "center")
  // 右图说明：二维单元表示刀具
  draw.content(P(505, 301), text(size: 6.6pt)[二维单元], anchor: "center")
  draw.content(P(505, 321), text(size: 6.6pt)[表示], anchor: "center")
  draw.content(P(505, 341), text(size: 6.6pt)[刀具], anchor: "center")
})
