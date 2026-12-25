// =====================================================================
// 图 8-6 —— 大西洋底栖有孔虫 δ¹⁸O 记录（0–70 Ma）
// 原图：figures/ch8_fig6.png（886×963）
// 纵轴为年龄（百万年，向下增大），顶部横轴为 δ¹⁸O（反向）；
// 散点为多站位（397、522、523、525、527、528、529、558、563、608）数据，
// 黑线为综合趋势；右侧标注各纪/世，底部标注冰盖状态。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 886
#let H = 963
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")

#let X(v) = 105 + (3.3 - v) * 141.0
#let Y(a) = 80 + a * (850 - 80) / 70.0

#let trend = ((0, 3.05), (3, 2.9), (5, 2.65), (8, 2.5), (10, 2.25), (12, 2.0), (15, 1.75), (18, 1.6), (20, 1.42), (22, 1.22), (25, 1.35), (28, 1.5), (30, 1.45), (33, 1.55), (35, 1.72), (37, 1.18), (40, 1.0), (43, 0.78), (46, 0.62), (49, 0.34), (52, 0.18), (55, -0.12), (57, 0.28), (60, 0.02), (63, -0.22), (65, -0.12), (68, 0.2), (70, 0.18))
#let interp(pts, a) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (a0, v0) = pts.at(i)
    let (a1, v1) = pts.at(i + 1)
    if a >= a0 and a <= a1 { v = v0 + (v1 - v0) * (a - a0) / (a1 - a0) }
  }
  v
}

// 各类站点符号
#let marker(kind, x, y, s: 6, fill: ink) = {
  if kind == 0 {
    // 倒三角
    pl(((x - s, y - s), (x + s, y - s), (x, y + s)), fill: fill, stroke: none, close: true)
  } else if kind == 1 {
    // ×
    ln((x - s, y - s), (x + s, y + s), stroke: st(fill, 1.1pt))
    ln((x - s, y + s), (x + s, y - s), stroke: st(fill, 1.1pt))
  } else if kind == 2 {
    // 倒实心三角
    pl(((x - s * 1.2, y - s * 0.9), (x + s * 1.2, y - s * 0.9), (x, y + s * 1.2)), fill: fill, stroke: none, close: true)
  } else if kind == 3 {
    // 空心方块
    rect(x - s, y - s, x + s, y + s, stroke: st(fill, 1.1pt), fill: none)
  } else if kind == 4 {
    // 菱形
    pl(((x, y - s), (x + s, y), (x, y + s), (x - s, y)), stroke: st(fill, 1.1pt), fill: none, close: true)
  } else if kind == 5 {
    circle(x, y, s * 0.85, fill: fill, stroke: none)
  } else if kind == 6 {
    // 空心圆
    circle(x, y, s * 0.9, stroke: st(fill, 1.1pt), fill: none)
  } else if kind == 7 {
    rect(x - s * 0.8, y - s * 0.8, x + s * 0.8, y + s * 0.8, fill: fill, stroke: none)
  } else if kind == 8 {
    circle(x, y, s * 0.5, fill: fill, stroke: none)
  } else {
    // +
    ln((x - s, y), (x + s, y), stroke: st(fill, 1.1pt))
    ln((x, y - s), (x, y + s), stroke: st(fill, 1.1pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(470, 18, [大西洋], size: 18pt)
  txt(470, 56, [δ¹⁸O], size: 18pt)

  // 图框
  rect(105, 80, 860, 850, stroke: st(ink, 0.9pt))
  // 顶部 δ18O 刻度
  for v in (3.0, 2.0, 1.0, 0.0, -1.0, -2.0) {
    ln((X(v), 80), (X(v), 90), stroke: st(ink, 0.8pt))
    txt(X(v), 70, if v == 0.0 { "0.0" } else if v < 0 { "-" + str(calc.round(-v, digits: 1)) } else { str(calc.round(v, digits: 1)) }, size: 8.0pt)
  }
  // 左侧年龄刻度 0..70
  for a in range(0, 71, step: 10) {
    ln((105, Y(a)), (115, Y(a)), stroke: st(ink, 0.8pt))
    txt(92, Y(a), str(a), size: 8.4pt, anchor: "east")
  }
  txt(34, 480, [年龄（百万年）], size: 11pt, angle: 90deg)

  // 70 Ma 处（白垩纪）标签
  txt(830, Y(68), [白垩纪], size: 8.0pt, anchor: "east")
  txt(830, Y(59.5), [古新世], size: 9.0pt, anchor: "east")
  txt(830, Y(48), [始新世], size: 9.0pt, anchor: "east")
  txt(830, Y(30), [渐新世], size: 9.0pt, anchor: "east")
  txt(830, Y(15), [中新世], size: 9.0pt, anchor: "east")
  txt(830, Y(3), [上新世—更新世], size: 8.6pt, anchor: "east")
  for a in (5.3, 23.0, 33.9, 56.0, 66.0) {
    ln((720, Y(a)), (860, Y(a)), stroke: st(ink, 0.8pt))
  }

  // 数据散点：沿趋势线加入多站位的离散（确定性伪随机）
  let sites = ((397, 0), (522, 1), (523, 2), (525, 3), (527, 4), (528, 5), (529, 6), (558, 7), (563, 8), (608, 9))
  for si in range(sites.len()) {
    let (name, kind) = sites.at(si)
    for k in range(42) {
      let a = 0.6 + (k * 1.63 + si * 0.77) * 1.6
      if a <= 69 {
        let base = interp(trend, a)
        let off = 0.32 * calc.sin(k * 2.1 + si * 1.3) + 0.18 * calc.sin(k * 4.7 + si * 0.6)
        // 某些站点在特定年代缺失
        if not (a > 57.5 and a < 65 and si > 4) {
          marker(kind, X(base + off), Y(a) + 4 * calc.sin(k * 3.3 + si), s: 4.6)
        }
      }
    }
  }
  // 综合趋势黑线
  let tp = ()
  for i in range(0, 701) {
    let a = i * 0.1
    let v = interp(trend, a) + 0.08 * calc.sin(a * 4.3) + 0.05 * calc.sin(a * 9.1 + 0.7)
    tp.push((X(v), Y(a)))
  }
  pl(tp, stroke: st(ink, 1.8pt))

  // 垂直参考线（约 56 Ma 及冰盖界限）
  ln((X(2.1), Y(0)), (X(2.1), Y(57)), stroke: st(ink, 0.9pt))
  ln((X(2.1), Y(63)), (X(2.1), Y(69)), stroke: st(ink, 0.9pt))

  // 左下角站点图例
  txt(195, 610, [站位], size: 10pt)
  for si in range(sites.len()) {
    let (name, kind) = sites.at(si)
    let y = 635 + si * 24
    marker(kind, 165, y, s: 5.5)
    txt(188, y, str(name), size: 9.0pt, anchor: "west")
  }
  // 中部文字
  txt(350, 705, [底栖有孔虫], size: 14pt)
  // 底部说明
  txt(240, 905, [冰盖], size: 8.4pt)
  txt(360, 898, [←], size: 10pt)
  txt(500, 905, [可能无冰], size: 8.4pt)
  ln((X(2.1), 850), (X(2.1), 870), stroke: st(ink, 1.0pt))
})
