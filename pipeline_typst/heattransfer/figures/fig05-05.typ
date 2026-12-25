// 图 5.5 通过接触热阻串联导热的两块平板及其温度响应
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 8.9cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1461
#let ph = 814
#let u = 16.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#let hatch(x0, y0, x1, y1, step: 14, stroke: 0.5pt) = {
  // 斜线剖面线，限制在给定矩形内
  let len = x1 - x0
  let n = int((y1 - y0 + len) / step)
  for i in range(1, n) {
    let yy = y0 + i * step
    let xa = calc.max(x0, x1 - (yy - y0))
    let ya = yy - (xa - x0)
    let yb = calc.min(y1, yy)
    let xb = x0 + (yy - yb)
    if xb <= x1 and ya >= y0 and yb >= y0 {
      draw.line(P(xa, calc.min(y1, yy - (xa - x0))), P(xb, yb), stroke: stroke)
    }
  }
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ===== 左图：两块平板串联与温度分布 =====
  // T 轴（竖向）与 x 轴（底部）
  arrow((176, 728), (176, 40), stroke: 1.3pt)
  L(148, 48, [T], size: 12pt)
  arrow((330, 706), (640, 706), stroke: 1.2pt)
  L(548, 742, [x], size: 11pt)
  // 绝热壁（左侧）
  draw.line(P(176, 244), P(176, 712), stroke: 1.6pt)
  for k in range(0, 33) {
    let yy = 250 + k * 14
    draw.line(P(176, yy), P(158, yy + 12), stroke: 0.7pt)
  }
  L(116, 440, [绝热壁], size: 10pt, rot: -90deg)
  // 左右两板之间的接触界面（锯齿线）与右壁
  let zig = ()
  for k in range(0, 55) {
    let yy = 85 + k * 12.3
    let xx = 323 + (if calc.even(k) { 4 } else { -4 })
    zig = zig + (P(xx, yy),)
  }
  draw.line(..zig, stroke: 1.1pt)
  draw.line(P(484, 42), P(484, 756), stroke: 1.8pt)
  // 顶部与底部剖面板
  draw.line(P(180, 82), P(700, 82), stroke: 0.8pt)
  draw.line(P(180, 142), P(700, 142), stroke: 0.8pt)
  for k in range(0, 40) {
    let x0 = 184 + k * 13
    draw.line(P(x0, 142), P(x0 + 28, 82), stroke: 0.6pt)
  }
  draw.line(P(180, 706), P(700, 706), stroke: 0.8pt)
  draw.line(P(180, 762), P(700, 762), stroke: 0.8pt)
  for k in range(0, 40) {
    let x0 = 184 + k * 13
    draw.line(P(x0, 762), P(x0 + 28, 706), stroke: 0.6pt)
  }
  // 温度曲线：T1 平台 → 接触界面突降 → 板内斜降 → 外侧对流衰减到 T∞
  draw.line(P(176, 205), P(323, 205), stroke: 1.4pt)
  draw.line(P(323, 205), P(323, 414), stroke: 1.4pt)
  draw.line(P(323, 414), P(484, 470), stroke: 1.4pt)
  let curve = ()
  for i in range(0, 41) {
    let t = i / 40.0
    // 从右壁温度 470 指数衰减到 T∞=702
    let xx = 484 + 145 * t
    let yy = 702 - (702 - 470) * calc.exp(-5.5 * t)
    curve = curve + (P(xx, yy),)
  }
  draw.line(..curve, stroke: 1.4pt)
  // Ti 参考虚线与 T1 参考线
  draw.line(P(176, 180), P(530, 180), stroke: 1.0pt, dash: (5pt, 4pt))
  L(548, 180, $T_i$, size: 12pt)
  L(58, 205, $T_1$, size: 12pt)
  L(600, 442, $T_2$, size: 12pt)
  draw.line(P(364, 442), P(600, 442), stroke: 0.9pt)
  L(636, 722, $T_infinity$, size: 12pt)
  // 传热系数 h̄
  L(516, 220, $overline(h)$, size: 11pt)
  // 尺寸标注 L1、L2
  arrow((182, 648), (318, 648), stroke: 0.9pt, mark: "stealth")
  arrow((328, 648), (478, 648), stroke: 0.9pt, mark: "stealth")
  draw.line(P(176, 636), P(176, 660), stroke: 0.8pt)
  draw.line(P(323, 636), P(323, 660), stroke: 0.8pt)
  draw.line(P(484, 636), P(484, 660), stroke: 0.8pt)
  L(246, 634, $L_1$, size: 11pt)
  L(402, 634, $L_2$, size: 11pt)
  // 热容标注
  L(258, 435, $(rho c V)_1$, size: 11pt)
  L(405, 318, $(rho c V)_2$, size: 11pt)

  // ===== 右图：两个串联热容的温度响应 =====
  arrow((806, 702), (806, 48), stroke: 1.3pt)
  L(782, 56, [T], size: 12pt)
  arrow((806, 702), (1410, 702), stroke: 1.2pt)
  L(1285, 748, [时间 t], size: 11pt)
  L(792, 690, $T_infinity$, size: 11pt)
  L(806, 214, $T_i$, size: 11pt)
  draw.line(P(790, 214), P(818, 214), stroke: 0.9pt)
  L(806, 744, [0], size: 10pt)
  // 两条冷却曲线：T1 较慢，T2 较快
  let e1 = ()
  let e2 = ()
  for i in range(0, 61) {
    let t = i / 60.0
    let xx = 806 + 530 * t
    let y1 = 702 - (702 - 212) * calc.exp(-2.3 * t)
    let y2 = 702 - (702 - 212) * calc.exp(-4.6 * t)
    e1 = e1 + (P(xx, y1),)
    e2 = e2 + (P(xx, y2),)
  }
  draw.line(..e1, stroke: 2.2pt)
  draw.line(..e2, stroke: 2.2pt)
  // 引线标注 T1、T2
  L(1195, 355, $T_1$, size: 12pt)
  draw.line(P(1090, 407), P(1160, 360), stroke: 1.0pt)
  arrow((1128, 378), (1090, 407), stroke: 1.0pt)
  L(1195, 428, $T_2$, size: 12pt)
  draw.line(P(1035, 510), P(1160, 432), stroke: 1.0pt)
  arrow((1100, 464), (1035, 510), stroke: 1.0pt)
})
