// =====================================================================
// 图 11.73 —— 八个主要任务工时的分布及两种距离的层次聚类
// 原图：figures/11.73.png（761×1493）
// 上：相关距离树状图；中：欧几里得距离树状图；下：工时堆叠面积图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 761
#let H = 1493
#let wcm = 11.9
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(29), lang: "zh", region: "cn")

#context canvas({
  bg()
  // 旋转竖排标签
  let vlab(x, y, s) = {
    draw.content(P(x, y), rotate(-90deg, text(font: ("Times New Roman", "Noto Serif SC"), size: 29 * K.u * 1cm, s)))
  }
  // ---------- 上：相关距离树状图 ----------
  let lab1 = ("hol_nonproj", "低级测试", "系统验收测试", "编码", "需求测试", "管理", "软件需求", "顶层设计")
  for i in range(8) {
    vlab(196 + i * 66, 470, lab1.at(i))
  }
  let Y1(v) = 420 - (v - 0.8) / 0.9 * 310
  // y 轴
  draw.line(P(170, Y1(0.8)), P(170, Y1(1.65)), stroke: st(c: ink, w: 3.0))
  for (v, sy) in ((0.8, "0.8"), (1.0, "1.0"), (1.2, "1.2"), (1.4, "1.4"), (1.6, "1.6")) {
    draw.line(P(164, Y1(v)), P(170, Y1(v)), stroke: st(c: ink, w: 2.4))
    txt(156, Y1(v), sy, px: 28, anchor: "east")
  }
  vlab(108, 300, [相关距离])
  // 树连线（叶索引 0..7）
  let xs(i) = 196 + i * 66 + 12
  let tl(a, b, y) = {
    draw.line(P(xs(a), Y1(y)), P(xs(b), Y1(y)), stroke: st(c: ink, w: 2.4))
  }
  let vl(i, ylo, yhi) = draw.line(P(xs(i), Y1(ylo)), P(xs(i), Y1(yhi)), stroke: st(c: ink, w: 2.4))
  // 叶节点从 y=1.65 下垂
  for i in range(8) { draw.line(P(xs(i), Y1(1.65)), P(xs(i), Y1(1.64)), stroke: st(c: ink, w: 2.4)) }
  vl(0, 1.58, 1.65); vl(1, 1.58, 1.65); tl(0, 1, 1.58)
  vl(2, 1.30, 1.65); vl(3, 1.30, 1.65); tl(2, 3, 1.30)
  vl(1, 1.30, 1.58)
  // 重画连接：用显式线段简化
  draw.line(P(xs(0), Y1(1.58)), P(xs(7), Y1(1.58)), stroke: st(c: ink, w: 2.4))
  // 第二组
  vl(4, 1.28, 1.65); vl(5, 1.28, 1.65); tl(4, 5, 1.28)
  vl(6, 1.10, 1.65); vl(7, 1.10, 1.65); tl(6, 7, 1.10)
  draw.line(P(xs(5), Y1(1.28)), P(xs(6), Y1(1.28)), stroke: st(c: ink, w: 2.4))
  draw.line(P(xs(1), Y1(1.48)), P(xs(6), Y1(1.48)), stroke: st(c: ink, w: 2.4))

  // ---------- 中：欧几里得距离树状图 ----------
  let lab2 = ("编码", "顶层设计", "管理", "系统验收测试", "软件需求", "需求测试", "低级测试", "hol_nonproj")
  for i in range(8) {
    vlab(196 + i * 66, 940, lab2.at(i))
  }
  let Y2(v) = 860 - v / 4500 * 310
  draw.line(P(170, Y2(0)), P(170, Y2(4300)), stroke: st(c: ink, w: 3.0))
  for (v, sy) in ((0, "0"), (2000, "2000"), (4000, "4000")) {
    draw.line(P(164, Y2(v)), P(170, Y2(v)), stroke: st(c: ink, w: 2.4))
    txt(156, Y2(v), sy, px: 28, anchor: "east")
  }
  vlab(108, 720, [欧几里得距离])
  let x2(i) = 196 + i * 66 + 12
  let t2(a, b, y) = draw.line(P(x2(a), Y2(y)), P(x2(b), Y2(y)), stroke: st(c: ink, w: 2.4))
  let v2(a, ylo, yhi) = draw.line(P(x2(a), Y2(ylo)), P(x2(a), Y2(yhi)), stroke: st(c: ink, w: 2.4))
  t2(0, 6, 900); v2(0, 0, 900); v2(6, 0, 2000)
  t2(1, 5, 600); v2(1, 0, 600); v2(5, 0, 1200)
  t2(2, 6, 1100); v2(2, 0, 1100)
  t2(3, 4, 2000); v2(3, 0, 2000); v2(4, 0, 1400)
  t2(7, 6, 1800); v2(7, 0, 1800)
  t2(0, 6, 3600); v2(0, 600, 3600)

  // ---------- 下：八个任务工时堆叠面积图 ----------
  let ax0 = 150
  let ax1 = 740
  let ayb = 1430
  let ayt = 1110
  let AX(v) = ax0 + v / 85 * (ax1 - ax0)
  let AY(v) = ayb - v / 1600 * (ayb - ayt)
  axes(ax0, ayb, ax1, ayt,
    xt: ((AX(0), "0"), (AX(20), "20"), (AX(40), "40"), (AX(60), "60"), (AX(80), "80")),
    yt: ((AY(0), "0"), (AY(500), "500"), (AY(1000), "1000"), (AY(1500), "1500")),
    w: 3.0, tick: 10, px: 28, xlabel: [周], ylabel: [工作量（人时）])
  let cols = (rgb("#d8a0a0"), rgb("#e0b080"), rgb("#9aa868"), rgb("#6aa070"), rgb("#4aa8b8"), rgb("#7a90c8"), rgb("#b080c8"), rgb("#d090c8"))
  // 各层累计高度（按周大致波形）
  let n = 48
  let vals = ()
  for k in range(8) {
    let arr = ()
    for i in range(n) {
      let t = i / (n - 1) * 85
      let dips = calc.exp(-calc.pow((t - 35) / 3, 2)) + 0.65 * calc.exp(-calc.pow((t - 53) / 2.5, 2)) + 0.4 * calc.exp(-calc.pow((t - 18) / 2, 2))
      let amp = (60 + 210 * calc.pow(calc.sin(i * 0.73 + k * 1.1), 2)) * (0.65 + 0.035 * k)
      let v = amp * (1 - 0.75 * dips)
      arr.push(v)
    }
    vals.push(arr)
  }
  // 自底向上填充
  let cum = range(n).map(i => 0.0)
  for k in range(8) {
    let lower = cum
    let upper = ()
    for i in range(n) {
      let nv = lower.at(i) + vals.at(k).at(i)
      upper.push(nv)
    }
    let poly = ()
    for i in range(n) { poly.push((AX(i / (n - 1) * 85), AY(lower.at(i)))) }
    for i in range(n) { poly.push((AX((n - 1 - i) / (n - 1) * 85), AY(upper.at(n - 1 - i)))) }
    line(poly, fill: cols.at(k), c: rgb(0, 0, 0, 0))
    // 上边界黑线
    let top = range(n).map(i => (AX(i / (n - 1) * 85), AY(upper.at(i))))
    line(top, c: rgb("#202020"), w: 2.0)
    cum = upper
  }
})
