// =====================================================================
// 图 4.3 —— follow-the-leader 的平均遗憾（带误差棒）
// 原图：figures/fig-4-3.png（946×516，R 风格绘图）
// 伯努利赌博机（μ1=0.5、μ2=0.6），时域 n=100..1000，1000 次试验的
// 平均伪遗憾与误差棒；遗憾随时域近似线性增长。
// 数据点按原图像素量取（纵轴刻度 0..100，横轴 200..1000）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 946
#let H = 516
#let WCM = 14.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 坐标换算：x 轴 200→118、1000→550；y 轴 0→499、100→57
#let xpx(n) = 118 + (n - 200) * 432 / 800
#let ypx(v) = 499 - 4.42 * v
#let xlim = (16, 598)
#let ylim = (16, 499)

// 各时域的均值与误差半宽（由原图量取）
#let means = (9.7, 18.9, 27.3, 40.8, 50.0, 56.9, 70.6, 79.9, 86.2, 94.7)
#let errs = (0.7, 1.0, 1.5, 2.1, 2.7, 3.3, 3.8, 4.3, 4.8, 5.3)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 误差棒（竖线 + 上下横帽）
  for i in range(10) {
    let n = 100 + 100 * i
    let x = xpx(n)
    let yt = ypx(means.at(i) + errs.at(i))
    let yb = ypx(means.at(i) - errs.at(i))
    draw.line(P(x, yt), P(x, yb), stroke: st(ink, 1.1pt))
    draw.line(P(x - 7, yt), P(x + 7, yt), stroke: st(ink, 1.1pt))
    draw.line(P(x - 7, yb), P(x + 7, yb), stroke: st(ink, 1.1pt))
  }

  // 均值折线
  let pts = ()
  for i in range(10) {
    let n = 100 + 100 * i
    pts.push((xpx(n), ypx(means.at(i))))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.8pt))

  // 绘图外框
  rect(xlim.at(0), ylim.at(0), xlim.at(1), ylim.at(1), fill: none, stroke: st(ink, 1.1pt))

  // 刻度线（朝内）与刻度值
  for v in (0, 20, 40, 60, 80, 100) {
    let y = ypx(v)
    ln((xlim.at(0), y), (xlim.at(0) + 10, y), stroke: st(ink, 1pt))
    ln((xlim.at(1), y), (xlim.at(1) - 10, y), stroke: st(ink, 1pt))
    txt(xlim.at(0) - 5, y, str(v), size: 10pt, anchor: "east")
  }
  for n in (200, 400, 600, 800, 1000) {
    let x = xpx(n)
    ln((x, ylim.at(1)), (x, ylim.at(1) - 10), stroke: st(ink, 1pt))
    ln((x, ylim.at(0)), (x, ylim.at(0) + 10), stroke: st(ink, 1pt))
    txt(x, ylim.at(1) + 20, str(n), size: 10pt)
  }

  // 图例框
  rect(617, 17, 932, 66, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(626, 45), P(690, 45), stroke: st(ink, 2.4pt))
  txt(700, 42, [跟随领先者], size: 9.4pt, anchor: "west")
})
