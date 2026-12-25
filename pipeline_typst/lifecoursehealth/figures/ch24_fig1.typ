// ============================================================
//  图 24.1（原 ch24_fig1.png） 来自 CDS–TAS–Core PSID 的生命历程数据：
//  按年龄轴展示 CDS、TAS（两段）、PSID 的覆盖时期及生命阶段。
//  原图 1053×451；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1053
#let H = 451
#let wcm = 16.5
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let ink = rgb("#222222")
  let yel = rgb("#e5df2b")
  let psid = rgb("#274d94")
  let navy = rgb("#1f3a6e")

  // ---------- 时间跨度带外框 ----------
  rect(8, 6, 1035, 245, fill: white, stroke: st(ink, 1.4pt))
  ln((8, 72), (1035, 72), stroke: st(ink, 1.4pt))

  // CDS（黄色）
  rect(25, 75, 230, 243, fill: yel, stroke: st(ink, 1.0pt))
  // TAS 第一段（浅底斜线，线段裁剪在矩形内）
  rect(230, 75, 360, 243, fill: rgb("#f6f1b8"), stroke: st(ink, 1.0pt))
  for k in range(0, 34) {
    let x0 = 62 + k * 14
    let xs = calc.max(230, x0)
    let xe = calc.min(360, x0 + 168)
    if xe > xs {
      ln((xs, 243 - (xs - x0)), (xe, 243 - (xe - x0)), stroke: st(ink, 1.0pt))
    }
  }
  rect(230, 75, 360, 243, fill: none, stroke: st(ink, 1.0pt))
  // TAS 第二段（深蓝底斜线）
  rect(360, 75, 480, 243, fill: navy, stroke: st(ink, 1.0pt))
  for k in range(0, 24) {
    let x0 = 192 + k * 14
    let xs = calc.max(360, x0)
    let xe = calc.min(480, x0 + 168)
    if xe > xs {
      ln((xs, 243 - (xs - x0)), (xe, 243 - (xe - x0)), stroke: st(luma(150), 0.9pt))
    }
  }
  rect(360, 75, 480, 243, fill: none, stroke: st(ink, 1.0pt))
  // PSID（蓝色）
  rect(480, 75, 1030, 243, fill: psid, stroke: st(ink, 1.0pt))

  // 顶部标签
  txt(155, 38, [CDS], size: 14.0pt)
  txt(370, 38, [TA], size: 14.0pt)
  txt(750, 38, [PSID], size: 14.0pt)

  // ---------- 年龄轴 ----------
  ln((25, 285), (1025, 285), stroke: st(ink, 1.6pt))
  arr((980, 285), (1030, 285), ink: ink, t: 2.2pt, scale: 0.55)
  let ticks = ((25, [0]), (230, [18]), (480, [30]), (615, [50]), (780, [70]), (1000, [90]))
  for (xx, lab) in ticks {
    ln((xx, 277), (xx, 293), stroke: st(ink, 1.4pt))
    txt(xx, 263, lab, size: 10.6pt)
  }
  // 生命阶段标签
  txt(105, 342, [童年], size: 11.0pt, weight: "bold")
  txt(370, 342, [年轻成年期], size: 11.0pt, weight: "bold")
  txt(650, 342, [成年期], size: 11.0pt, weight: "bold")
  txt(955, 342, [死亡], size: 11.0pt, weight: "bold")
  txt(525, 412, [年龄], size: 15.0pt)
}, length: 1cm))
