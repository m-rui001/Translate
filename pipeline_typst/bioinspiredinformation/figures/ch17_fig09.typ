// =====================================================================
//  图 ch17_fig09 —— 忆阻器件的 SET/RESET 开关特性与突触权重更新
//  (a) 半对数 I–V 曲线：正偏压 SET（蓝色箭头）、负偏压 RESET（红色箭头）；
//  (b) 权重 w 的时域更新（0–40 a.u.）；(c) 电导 G 的时域衰减/更新
//  原图：figures/ch17_fig09.png（685×400）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 400, wcm: 13.0)
#let (P, rect, txt, pl, arr, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.arr, kit.u)
#set page(width: 13.0cm, height: 400 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f6fb0")
#let redc = rgb("#c04040")

#context canvas({
  draw.rect(P(0, 0), P(685, 400), fill: white, stroke: none)

  // ================= (a) I-V 半对数曲线 =================
  txt(4, 16, [(a)], size: 10pt)
  let x0 = 72
  let x1 = 270
  let y0 = 28
  let y1 = 186
  let X(v) = x0 + (v + 1) / 2 * (x1 - x0)
  let Y(lg) = y1 - (lg + 11) / 9 * (y1 - y0) // log10 |I|: -11 .. -2
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.8pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.8pt))
  for v in (-1, -0.5, 0, 0.5, 1) {
    let x = X(v)
    txt(x, y1 + 12, [#(calc.round(v, digits: 1))], size: 7pt)
  }
  for lg in (-11, -9, -7, -5, -3) {
    let y = Y(lg)
    draw.line(P(x0, y), P(x0 - 4, y), stroke: st(ink, 0.6pt))
    txt(x0 - 5, y, [10#super[#lg]], size: 6.5pt, anchor: "east")
  }
  txt((x0 + x1) / 2, y1 + 30, [电压 [V]], size: 8pt)
  txt(24, 110, [|电流| [A]], size: 8pt, angle: 90deg)

  // 双支路滞回曲线
  let c1 = ((-1, -8.5), (-0.5, -7.2), (-0.2, -6.5), (0, -7.0), (0.2, -5.5), (0.5, -3.8), (0.8, -2.6), (1.0, -2.2))
  let c2 = ((-1, -6.5), (-0.8, -2.8), (-0.5, -3.2), (-0.2, -4.2), (0, -5.8), (0.2, -6.6), (0.5, -6.3), (0.8, -4.8), (1.0, -2.2))
  pl(c1.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(redc, 1.1pt))
  pl(c2.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(bluec, 1.1pt))
  // SET / RESET 标注与箭头
  txt(214, 50, [置位], size: 8pt, fill: bluec)
  arr((228, 60), (232, 84), col: bluec, t: 0.8pt, scale: 0.35)
  txt(90, 50, [复位], size: 8pt, fill: redc)
  arr((104, 60), (100, 84), col: redc, t: 0.8pt, scale: 0.35)

  // ================= (b) 权重更新 =================
  txt(300, 16, [(b)], size: 10pt)
  let bx0 = 322
  let bx1 = 512
  let by0 = 28
  let by1 = 170
  let BX(w) = bx0 + w / 40 * (bx1 - bx0)
  let BY(v) = by1 - v * (by1 - by0)
  draw.line(P(bx0, by0), P(bx0, by1), stroke: st(ink, 0.8pt))
  draw.line(P(bx0, by1), P(bx1, by1), stroke: st(ink, 0.8pt))
  for w in (0, 20, 40) {
    let x = BX(w)
    txt(x, by1 + 12, [#w], size: 7pt)
  }
  for v in (0, 0.5, 1) {
    let y = BY(v)
    txt(bx0 - 4, y, [#(calc.round(v, digits: 1))], size: 6.5pt, anchor: "east")
  }
  txt((bx0 + bx1) / 2, by1 + 28, [时间 [任意单位]], size: 8pt)
  txt(bx0 - 24, (by0 + by1) / 2, [w], size: 9pt, style: "italic", angle: 90deg)
  // 权重：先上升后下降（红色更新线 + 黑线）
  let wpts = ((0, 0.25), (6, 0.45), (12, 0.72), (18, 0.9), (22, 0.82), (28, 0.62), (34, 0.44), (40, 0.32))
  pl(wpts.map(p => (BX(p.at(0)), BY(p.at(1)))), stroke: st(redc, 1.1pt))
  let wpts2 = ((0, 0.25), (6, 0.44), (12, 0.70), (18, 0.88), (22, 0.80), (28, 0.60), (34, 0.42), (40, 0.31))
  pl(wpts2.map(p => (BX(p.at(0)), BY(p.at(1)))), stroke: st(ink, 0.8pt))

  // ================= (c) 电导时域 =================
  txt(540, 16, [(c)], size: 10pt)
  let cx0 = 568
  let cx1 = 668
  let cy0 = 28
  let cy1 = 170
  let CX(w) = cx0 + w / 40 * (cx1 - cx0)
  let CY(lg) = cy1 - (lg + 7) / 2.2 * (cy1 - cy0) // log10 G: -7 .. -4.8
  draw.line(P(cx0, cy0), P(cx0, cy1), stroke: st(ink, 0.8pt))
  draw.line(P(cx0, cy1), P(cx1, cy1), stroke: st(ink, 0.8pt))
  for w in (0, 20, 40) {
    let x = CX(w)
    txt(x, cy1 + 12, [#w], size: 7pt)
  }
  for lg in (-7, -6, -5) {
    let y = CY(lg)
    txt(cx0 - 4, y, [10#super[#lg]], size: 6.5pt, anchor: "east")
  }
  txt((cx0 + cx1) / 2, cy1 + 28, [时间 [任意单位]], size: 8pt)
  txt(cx0 - 30, (cy0 + cy1) / 2, [G [S]], size: 8pt, angle: 90deg)
  // 电导曲线：上升至峰值后缓慢衰减
  let gpts = ((0, -5.6), (4, -5.0), (8, -4.6), (12, -4.7), (16, -5.1), (20, -5.5), (26, -5.9), (32, -6.2), (40, -6.5))
  pl(gpts.map(p => (CX(p.at(0)), CY(p.at(1)))), stroke: st(bluec, 1.1pt))

  // ================= 底部方程 =================
  // dw/dt = (y - k*w)*x_u*? - y_v? 原图给出两条微分方程，重绘为可读公式文字
  txt(220, 360, [dw/dt = (y − k·w)·x_u·u], size: 9pt, style: "italic")
  txt(430, 360, [dw/dt = (y(1 − x_u)·x_u − w)], size: 9pt, style: "italic")
  draw.line(P(120, 376), P(560, 376), stroke: st(rgb("#dddddd"), 0.8pt))
})