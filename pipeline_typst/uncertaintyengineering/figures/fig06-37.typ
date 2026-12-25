// =====================================================================
// 图 6.37 —— (a) 不同表面粗糙度下效率 η 随运行时间 t(h) 的变化；
//            (b) 各段（参考 / -5 / -28 / 32 / 85 μm）颗粒负载(mg/kg)散点
// 原图：figures/fig06-37.png（985×387）
// 说明：数据点按原图逐点近似；标记为圆/三角/方/叉/五边形。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 985
#let H = 387
#let wcm = 16.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.65 * 1cm, height: H * u * 1cm + 0.65 * 1cm, margin: 0.32cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]),
  anchor: anchor, padding: 0pt,
)
// 标记绘制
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

// 左图坐标：t 0~12 h → x 100..492；η 0~1 → y 356..22
#let XA(t) = 100 + t / 12 * 392
#let YA(v) = 356 - v * 334
// 右图坐标
#let XB(x) = x
#let YB(v) = 330 - v / 150 * 270

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 左图 =================
  draw.line(P(100, 356), P(498, 356), stroke: st(1pt, black))
  draw.line(P(100, 356), P(100, 16), stroke: st(1pt, black))
  for i in range(7) {
    let t = i * 2
    draw.line(P(XA(t), 356), P(XA(t), 363), stroke: st(0.8pt, black))
    txt(XA(t), 376, str(t), size: 13pt)
  }
  for i in range(6) {
    let v = i * 0.2
    draw.line(P(100, YA(v)), P(311 - 218, YA(v)), stroke: st(0.8pt, black))
    txt(80, YA(v), if i == 0 { "0" } else { str(v) }, size: 13pt)
  }
  txt(60, 180, [$eta$], size: 15pt)
  draw.content(P(60, 190), text(size: 15pt, rotate(-90deg, reflow: true)[效率]), anchor: "center", padding: 0pt)
  txt(290, 342, [运行时间], size: 15pt)
  txt(372, 342, [$t$], size: 15pt, style: "italic")
  txt(398, 342, [以], size: 15pt)
  txt(422, 342, [h], size: 15pt)
  txt(284, 372, [(a)], size: 15pt)

  // 数据：32 μm（圆，平稳在高位）
  let s32 = ((0, 0.78), (0.5, 0.76), (1, 0.75), (1.5, 0.73), (2, 0.73), (3, 0.74), (4, 0.72),
    (5, 0.73), (6, 0.73), (7, 0.74), (8, 0.75), (9, 0.78), (10, 0.76), (11, 0.74), (11.5, 0.75))
  // -5 μm（三角，0.75→0.6）
  let s5 = ((0, 0.75), (0.5, 0.74), (1, 0.72), (1.5, 0.72), (2, 0.68), (3, 0.70), (4, 0.66),
    (5, 0.64), (6, 0.63), (7, 0.60), (8, 0.61), (9, 0.62), (10, 0.61), (11, 0.59), (11.5, 0.60))
  // 85 μm（方，0.72→0.55）
  let s85 = ((0, 0.72), (0.5, 0.71), (1, 0.70), (1.5, 0.67), (2, 0.66), (3, 0.67), (4, 0.65),
    (5, 0.60), (6, 0.59), (7, 0.55), (8, 0.57), (9, 0.55), (10, 0.54), (11, 0.53), (11.5, 0.55))
  // -28 μm（叉，0.78→0.30）
  let s28 = ((0, 0.78), (0.5, 0.77), (1, 0.75), (1.5, 0.74), (2, 0.75), (3, 0.74), (4, 0.68),
    (5, 0.66), (6, 0.62), (7, 0.60), (8, 0.52), (9, 0.42), (10, 0.34), (11, 0.29), (11.5, 0.30))
  for (tab, kind) in ((s32, "o"), (s5, "t"), (s85, "s"), (s28, "x")) {
    for (t, v) in tab {
      mark(kind, XA(t), YA(v), r: 3.4)
    }
  }
  // 曲线引线与标签
  txt(432, 58, [32 μm], size: 14pt)
  draw.line(P(410, 62), P(XA(10.5), YA(0.77)), stroke: st(0.8pt, black))
  txt(438, 128, [−5 μm], size: 14pt)
  draw.line(P(410, 132), P(XA(10.8), YA(0.62)), stroke: st(0.8pt, black))
  txt(432, 190, [85 μm], size: 14pt)
  draw.line(P(410, 182), P(XA(10.2), YA(0.58)), stroke: st(0.8pt, black))
  txt(432, 222, [−28 μm], size: 14pt)
  draw.line(P(408, 212), P(XA(10.2), YA(0.40)), stroke: st(0.8pt, black))

  // ================= (b) 右图 =================
  draw.line(P(640, 330), P(966, 330), stroke: st(1pt, black))
  draw.line(P(640, 330), P(640, 20), stroke: st(1pt, black))
  for i in range(4) {
    let v = i * 50
    draw.line(P(640, YB(v)), P(632, YB(v)), stroke: st(0.8pt, black))
    txt(612, YB(v), str(v), size: 13pt)
  }
  draw.content(P(588, 172), text(size: 15pt, style: "italic", rotate(-90deg, reflow: true)[颗粒负载（mg/kg）]),
    anchor: "center", padding: 0pt)
  let xs = (648, 706, 772, 840, 915)
  let labs = ([参考], [−5 μm], [−28 μm], [32 μm], [85 μm])
  for (i, x0) in xs.enumerate() {
    draw.line(P(x0, 330), P(x0, 337), stroke: st(0.8pt, black))
    txt(x0, 350, labs.at(i), size: 14pt)
  }
  txt(776, 378, [段], size: 15pt)
  // 散点数据（段索引, 值, 标记）
  let pts = (
    (648, 0, "s"),
    (706, 160, "o"), (706, 8, "s"), (706, 55, "t"),
    (772, 8, "s"), (772, 30, "t"), (772, 143, "o"),
    (840, 3, "s"), (840, 60, "o"), (840, 30, "t"),
    (915, 173, "o"), (915, 12, "s"), (915, 45, "t"),
  )
  for (x0, v, kind) in pts {
    mark(kind, x0, YB(v), r: 3.2)
  }
  // 材料标签与引线
  txt(848, 16, [铜], size: 15pt)
  draw.line(P(836, 26), P(790, 74), stroke: st(0.8pt, black))
  txt(854, 158, [铝], size: 15pt)
  draw.line(P(842, 130), P(840, 80), stroke: st(0.8pt, black))
  txt(878, 280, [锡], size: 15pt)
  draw.line(P(858, 302), P(812, 322), stroke: st(0.8pt, black))
  txt(774, 376, [(b)], size: 15pt)
})
