// =====================================================================
// 图 ch15_fig04 —— SAR 方位向（方位角）与角度定义示意
// 原图 727×402：a 坐标轴角度定义（-90°~90°，向下 0°）与红色弧箭头；
// b 以目标（黑色方块）为例标注 -40° 方位角与虚线航向轴
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 727
#let H = 402
#let wcm = 12.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a：角度坐标定义 =================
  let cx = 190; let cy = 130
  // 水平轴（-90° 在左，90° 在右）
  arr((cx - 160, cy), (cx + 200, cy), stroke: 1.2pt, scale: 0.75)
  // 竖直轴（向下为 0°，标注 方位角）
  arr((cx, cy - 110), (cx, cy + 220), stroke: 1.2pt, scale: 0.75)
  txt(cx - 150, cy - 20, [$-90°$], size: 12pt)
  txt(cx + 160, cy - 20, [$90°$], size: 12pt)
  txt(cx, cy + 248, [$0°$], size: 12pt)
  draw.content(P(cx - 22, cy + 120), anchor: "center", text(size: 13pt, rotate(-90deg, reflow: true)[方位角]))
  // 红色弧箭头（从 90° 轴下方转向 0° 轴，逆时针）
  let r = 46
  let pts = ()
  for i in range(14) {
    let ang = (i / 13) * 90deg  // 从 0°（向右）到 -90°（向下）
    pts.push((cx + r * calc.cos(ang), cy + r * calc.sin(ang)))
  }
  ln(pts, stroke: (paint: rgb("#d02020"), thickness: 1.3pt), dash: "dashed")
  arr((pts.at(12).at(0), pts.at(12).at(1)), (pts.at(13).at(0), pts.at(13).at(1)), stroke: 1.5pt, fill: rgb("#d02020"), scale: 0.7)
  txt(cx, 380, [a], size: 12pt, weight: "bold")

  // ================= b：目标方位角 -40° =================
  let bx = 500; let by = 130
  // 黑色方块目标
  rect(bx - 44, by - 44, bx + 44, by + 44, fill: black, stroke: none)
  // 水平红色轴
  arr((bx - 160, by), (bx + 190, by), stroke: 1.2pt, fill: rgb("#d02020"), scale: 0.75)
  // 红色竖直轴向下
  arr((bx, by - 110), (bx, by + 210), stroke: 1.2pt, fill: rgb("#d02020"), scale: 0.75)
  txt(bx - 150, by - 20, [$-90°$], size: 12pt)
  txt(bx + 160, by - 20, [$90°$], size: 12pt)
  txt(bx, by + 238, [$0°$], size: 12pt)
  draw.content(P(bx - 22, by + 110), anchor: "center", text(size: 13pt, rotate(-90deg, reflow: true)[方位角]))
  // 斜虚线（目标航向轴，右上-左下）
  ln(((bx - 96, by + 96), (bx + 96, by - 96)), stroke: (paint: rgb("#555555"), thickness: 1.2pt), dash: "dashed")
  // -40° 标注（在方块左下区域）
  txt(bx - 24, by + 22, [$-40°$], size: 12pt, fill: rgb("#d02020"))
  // 小弧线指示
  ln(((bx + 8, by + 44), (bx - 4, by + 30), (bx - 10, by + 16)), stroke: (paint: rgb("#d02020"), thickness: 1.2pt))
  // 延长虚线（右上方向）
  ln(((bx + 96, by - 96), (bx + 118, by - 122)), stroke: (paint: rgb("#888888"), thickness: 0.9pt), dash: "dashed")
  ln(((bx - 96, by + 96), (bx - 116, by + 120)), stroke: (paint: rgb("#888888"), thickness: 0.9pt), dash: "dashed")
  txt(bx, 380, [b], size: 12pt, weight: "bold")
})
