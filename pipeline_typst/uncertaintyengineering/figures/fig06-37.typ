// =====================================================================
// 图 6.37 —— (a) 不同表面粗糙度下效率 η 随运行时间 t(h) 的变化；
//            (b) 各段（参考 / -5 / -28 / 32 / 85 μm）颗粒负载(mg/kg)散点
// 原图：figures/fig06-37.png（985×387）
// 说明：数据点按原图逐点量取；坐标轴位置按原图像素校准，
//       刻度标签用字符串给出（避免浮点误差），左右面板标签互不重叠。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 985
#let H = 387
#let wcm = 16.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 标记绘制（圆/方/三角/叉）
#let mark(kind, x, y, r: 3.2) = {
  if kind == "o" {
    draw.circle(P(x, y), radius: r * u, fill: white, stroke: st(0.9pt, black))
  } else if kind == "s" {
    draw.rect(P(x - r, y - r), P(x + r, y + r), fill: white, stroke: st(0.9pt, black))
  } else if kind == "t" {
    draw.line(P(x, y - r), P(x + r, y + r * 0.9), P(x - r, y + r * 0.9), close: true, fill: white, stroke: st(0.9pt, black))
  } else if kind == "x" {
    draw.line(P(x - r, y - r), P(x + r, y + r), stroke: st(0.9pt, black))
    draw.line(P(x - r, y + r), P(x + r, y - r), stroke: st(0.9pt, black))
  } else if kind == "p" {
    let pts = ()
    for i in range(5) {
      let a = -90deg + i * 72deg
      pts.push(P(x + r * 1.15 * calc.cos(a), y + r * 1.15 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: white, stroke: st(0.9pt, black))
  }
}

// 左图坐标：t 0..12 h → x 91..428；η 0..1 → y 282..20
#let XA(t) = 91 + t / 12 * 337
#let YA(v) = 282 - v * 262
// 右图坐标：5 个类别 x = 621, 704, 786, 869, 951；负载 0..150 → y 281..68
#let YB(v) = 281 - v * 1.42
#let XS = (621, 704, 786, 869, 951)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 左图 =================
  draw.line(P(91, 282), P(428, 282), stroke: st(1pt, black))
  draw.line(P(91, 282), P(91, 20), stroke: st(1pt, black))
  for i in range(7) {
    let t = i * 2
    draw.line(P(XA(t), 282), P(XA(t), 290), stroke: st(0.8pt, black))
    txt(XA(t), 306, str(t), size: 11pt)
  }
  let ylabels = ("0", "0.2", "0.4", "0.6", "0.8", "1")
  for (i, label) in ylabels.enumerate() {
    let v = i * 0.2
    draw.line(P(91, YA(v)), P(83, YA(v)), stroke: st(0.8pt, black))
    txt(68, YA(v), label, size: 11pt)
  }
  draw.content(P(34, 150), text(size: 12.5pt, rotate(-90deg, reflow: true)[效率 $eta$]), anchor: "center", padding: 0pt)
  txt(258, 330, [运行时间 $t$ 以 h], size: 12pt)
  txt(260, 362, [(a)], size: 13pt)

  // 数据：32 μm（圆）、-5 μm（三角）、85 μm（方）、-28 μm（叉）
  let s32 = ((0, 0.78), (0.5, 0.76), (1, 0.75), (1.5, 0.73), (2, 0.73), (3, 0.74), (4, 0.72),
    (5, 0.73), (6, 0.73), (7, 0.74), (8, 0.75), (9, 0.78), (10, 0.76), (11, 0.74), (11.5, 0.75))
  let s5 = ((0, 0.75), (0.5, 0.74), (1, 0.72), (1.5, 0.72), (2, 0.68), (3, 0.70), (4, 0.66),
    (5, 0.64), (6, 0.63), (7, 0.60), (8, 0.61), (9, 0.62), (10, 0.61), (11, 0.59), (11.5, 0.60))
  let s85 = ((0, 0.72), (0.5, 0.71), (1, 0.70), (1.5, 0.67), (2, 0.66), (3, 0.67), (4, 0.65),
    (5, 0.60), (6, 0.59), (7, 0.55), (8, 0.57), (9, 0.55), (10, 0.54), (11, 0.53), (11.5, 0.55))
  let s28 = ((0, 0.78), (0.5, 0.77), (1, 0.75), (1.5, 0.74), (2, 0.75), (3, 0.74), (4, 0.68),
    (5, 0.66), (6, 0.62), (7, 0.60), (8, 0.52), (9, 0.42), (10, 0.34), (11, 0.29), (11.5, 0.30))
  for (tab, kind) in ((s32, "o"), (s5, "t"), (s85, "s"), (s28, "x")) {
    for (t, v) in tab {
      mark(kind, XA(t), YA(v), r: 3.4)
    }
  }
  // 曲线标签与引线（位于绘图区右侧空白处）
  txt(478, 54, [32 μm], size: 12pt)
  draw.line(P(448, 58), P(XA(10.5), YA(0.77)), stroke: st(0.8pt, black))
  txt(480, 116, [−5 μm], size: 12pt)
  draw.line(P(450, 120), P(XA(10.8), YA(0.62)), stroke: st(0.8pt, black))
  txt(478, 184, [85 μm], size: 12pt)
  draw.line(P(448, 188), P(XA(10.2), YA(0.58)), stroke: st(0.8pt, black))
  txt(482, 224, [−28 μm], size: 12pt)
  draw.line(P(452, 220), P(XA(10.2), YA(0.36)), stroke: st(0.8pt, black))

  // ================= (b) 右图 =================
  draw.line(P(621, 281), P(951, 281), stroke: st(1pt, black))
  draw.line(P(621, 281), P(621, 22), stroke: st(1pt, black))
  for i in range(4) {
    let v = i * 50
    draw.line(P(621, YB(v)), P(629, YB(v)), stroke: st(0.8pt, black))
    txt(602, YB(v), str(v), size: 11pt)
  }
  draw.content(P(560, 155), text(size: 12pt, rotate(-90deg, reflow: true)[颗粒负载（mg/kg）]),
    anchor: "center", padding: 0pt)
  let labs = ([参考], [−5 μm], [−28 μm], [32 μm], [85 μm])
  for (i, x0) in XS.enumerate() {
    draw.line(P(x0, 281), P(x0, 289), stroke: st(0.8pt, black))
    txt(x0, 303, labs.at(i), size: 9.5pt)
  }
  txt(786, 330, [段], size: 12pt)
  // 散点数据（类别 x, 值, 标记）
  let pts = (
    (621, 0, "s"),
    (704, 160, "o"), (704, 8, "s"), (704, 55, "t"),
    (786, 8, "s"), (786, 30, "t"), (786, 143, "o"),
    (869, 3, "s"), (869, 60, "o"), (869, 30, "t"),
    (951, 173, "o"), (951, 12, "s"), (951, 45, "t"),
  )
  for (x0, v, kind) in pts {
    mark(kind, x0, YB(v), r: 3.2)
  }
  // 材料标签与引线
  txt(897, 33, [铜], size: 13pt)
  draw.line(P(873, 42), P(792, 76), stroke: st(0.8pt, black))
  txt(860, 162, [铝], size: 13pt)
  txt(892, 262, [锡], size: 13pt)
  draw.line(P(850, 260), P(797, 271), stroke: st(0.8pt, black))
  txt(786, 362, [(b)], size: 12.5pt)
})
