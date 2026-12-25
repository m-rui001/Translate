// ============================================================
//  图 13.7（原 ch13_fig7.png） 恒牙龋经历到生命第四个十年的轨迹模式
//  （来源：Broadbent et al.）。三条潜类别轨迹（高/中/低），
//  竖条为四分位距，点线为 95% CI；原图 1045×797。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1045
#let H = 797
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  // 坐标映射：y(0)=690，y(50)=20；x 按原图年龄刻度位置
  let y0 = 690
  let y(v) = y0 - v * (y0 - 20) / 50
  let xs = ((5, 96), (9, 187), (15, 422), (18, 500), (26, 810), (32, 1015))

  // ---------- 坐标轴与刻度 ----------
  ln((90, 20), (90, y0), stroke: st(c-ink, 1.4pt))
  ln((90, y0), (1030, y0), stroke: st(c-ink, 1.4pt))
  for v in (0, 10, 20, 30, 40, 50) {
    ln((80, y(v)), (90, y(v)), stroke: st(c-ink, 1.2pt))
    txt(68, y(v), str(v), size: 8.0pt, anchor: "east")
  }
  for (age, xx) in xs {
    ln((xx, y0), (xx, y0 + 8), stroke: st(c-ink, 1.2pt))
    txt(xx, y0 + 22, str(age), size: 8.0pt)
  }
  txt(28, 330, [DMFS], size: 9.4pt, weight: "bold", angle: -90deg)
  txt(555, 742, [年龄（岁）], size: 8.6pt, weight: "bold")

  // ---------- 三条轨迹（点 + 平滑线）与 95%CI 点线 ----------
  // 高轨迹
  let high-pts = ((96, 0.5), (187, 1.0), (422, 12.0), (500, 19.2), (810, 35.4), (1015, 42.5))
  let high-ci-hi = ((422, 14.0), (500, 21.5), (810, 37.5), (1015, 44.5))
  let high-ci-lo = ((422, 10.0), (500, 17.0), (810, 33.2), (1015, 40.2))
  // 中轨迹
  let med-pts = ((96, 0.5), (187, 0.8), (422, 6.0), (500, 9.0), (810, 15.2), (1015, 19.0))
  let med-ci-hi = ((422, 7.0), (500, 10.0), (810, 16.3), (1015, 20.0))
  let med-ci-lo = ((422, 5.0), (500, 8.0), (810, 14.2), (1015, 18.0))
  // 低轨迹
  let low-pts = ((96, 0.4), (187, 0.5), (422, 1.5), (500, 2.2), (810, 4.2), (1015, 5.4))
  let low-ci-hi = ((422, 2.2), (500, 3.0), (810, 5.2), (1015, 6.4))
  let low-ci-lo = ((422, 0.8), (500, 1.4), (810, 3.2), (1015, 4.4))

  let mappts(pts) = pts.map(p => (p.at(0), y(p.at(1))))
  curve(mappts(high-pts), stroke: st(luma(40), 1.6pt))
  curve(mappts(high-ci-hi), stroke: st(luma(80), 0.8pt, dash: "dotted"))
  curve(mappts(high-ci-lo), stroke: st(luma(80), 0.8pt, dash: "dotted"))
  curve(mappts(med-pts), stroke: st(luma(40), 1.6pt))
  curve(mappts(med-ci-hi), stroke: st(luma(80), 0.8pt, dash: "dotted"))
  curve(mappts(med-ci-lo), stroke: st(luma(80), 0.8pt, dash: "dotted"))
  curve(mappts(low-pts), stroke: st(luma(40), 1.6pt))
  curve(mappts(low-ci-hi), stroke: st(luma(80), 0.8pt, dash: "dotted"))
  curve(mappts(low-ci-lo), stroke: st(luma(80), 0.8pt, dash: "dotted"))

  // ---------- 各年龄的四分位距竖条与点标记 ----------
  // 高轨迹（三角）
  let high-bar = ((9, 0.5, 2.4), (15, 3.0, 16.8), (18, 13.2, 23.0), (26, 27.0, 42.2), (32, 32.0, 50.0))
  let med-bar = ((9, 0.4, 1.6), (15, 2.4, 8.2), (18, 5.2, 10.2), (26, 10.6, 19.2), (32, 13.0, 22.8))
  let low-bar = ((9, 0.2, 1.0), (15, 0.5, 2.3), (18, 1.2, 3.4), (26, 2.6, 6.6), (32, 3.4, 7.8))

  let ages = (9, 15, 18, 26, 32)
  let xcoord = ("9": 187, "15": 422, "18": 500, "26": 810, "32": 1015)
  let bar(xx, lo, hi) = {
    ln((xx, y(lo)), (xx, y(hi)), stroke: st(luma(60), 0.9pt))
    ln((xx - 5, y(lo)), (xx + 5, y(lo)), stroke: st(luma(60), 0.9pt))
    ln((xx - 5, y(hi)), (xx + 5, y(hi)), stroke: st(luma(60), 0.9pt))
  }
  for (age, lo, hi) in high-bar {
    bar(xcoord.at(str(age)), lo, hi)
  }
  for (age, lo, hi) in med-bar {
    bar(xcoord.at(str(age)), lo, hi)
  }
  for (age, lo, hi) in low-bar {
    bar(xcoord.at(str(age)), lo, hi)
  }

  // 标记：高=实心三角，中=空心方块，低=空心圆
  let marker-ages = (9, 15, 18, 26, 32)
  for (i, age) in marker-ages.enumerate() {
    let xx = xcoord.at(str(age))
    let yh = y(high-pts.at(i + 1).at(1))
    let ym = y(med-pts.at(i + 1).at(1))
    let yl = y(low-pts.at(i + 1).at(1))
    // 高：三角形
    pl(((xx, yh - 6), (xx + 6, yh + 5), (xx - 6, yh + 5)), fill: c-ink, stroke: none, close: true)
    // 中：空心方块
    rect(xx - 5, ym - 5, xx + 5, ym + 5, fill: white, stroke: st(luma(50), 1.2pt))
    // 低：空心圆
    circle(xx, yl, 5, fill: white, stroke: st(luma(50), 1.2pt))
  }
  // 年龄 5 处的起始小标记
  circle(96, y(0.5), 5, fill: none, stroke: st(luma(50), 1.2pt))

  // ---------- 右侧轨迹文字 ----------
  mtext(868, 236, ([高轨迹], [N = 144（15.1%）]), dy: 24, size: 7.8pt, anchor: "west")
  mtext(868, 486, ([中轨迹], [N = 427（44.7%）]), dy: 24, size: 7.8pt, anchor: "west")
  mtext(868, 644, ([低轨迹], [N = 384（40.2%）]), dy: 24, size: 7.8pt, anchor: "west")

  // ---------- 底部注释 ----------
  txt(8, 764, [竖条表示四分位距，虚线表示 95% CI], size: 7.4pt, anchor: "west")
  txt(8, 784, [DMFS：龋坏、缺失和充填牙面], size: 7.4pt, anchor: "west")
}, length: 1cm))
