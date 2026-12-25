// 图 8-1　人脑矢状切面示意图（CeTZ 重绘，灰度矢量示意近似）
// 标注：SMA（辅助运动区）、Pre-SMA（前辅助运动区）、PMG、Thalamus（丘脑）、
// Putamen（壳核）、Auditory Cortex（听觉皮层）、Cerebellum（小脑）。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 11cm, height: 313 / 351 * 11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let W = 351
#let H = 313
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 灰度辅助：按 0–255 取值转换为 Typst 的 luma 0–100%
#let g(v) = luma(calc.clamp(v, 0, 255) / 255 * 100%)

// Catmull-Rom 平滑曲线
#let catmull(pts, closed: false, seg: 6) = {
  let n = pts.len()
  let res = ()
  let pick(i) = if closed { calc.rem(calc.rem(i, n) + n, n) } else { calc.max(0, calc.min(n - 1, i)) }
  let m = if closed { n } else { n - 1 }
  for i in range(m) {
    let p0 = pts.at(pick(i - 1))
    let p1 = pts.at(pick(i))
    let p2 = pts.at(pick(i + 1))
    let p3 = pts.at(pick(i + 2))
    for k in range(seg) {
      let t = k / seg
      let t2 = t * t
      let t3 = t2 * t
      let f(a, b, c, d) = 0.5 * (2 * b + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
      res.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  if not closed { res.push(pts.last()) }
  res
}

// 大脑外轮廓（矢状面，前方朝右）
#let outline = (
  (95, 12), (170, 6), (245, 22), (305, 62), (336, 118), (343, 180),
  (332, 232), (300, 268), (255, 286), (205, 288), (160, 282),
  (118, 292), (75, 286), (38, 262), (15, 228), (8, 186),
  (12, 140), (28, 92), (58, 42),
)
// 皮层脑沟（深灰曲线）
#let sulci = (
  ((60, 60), (80, 48), (96, 62), (112, 46), (132, 58)),
  ((95, 28), (120, 40), (138, 28), (160, 42), (182, 28)),
  ((185, 22), (200, 40), (222, 30), (240, 46), (262, 38)),
  ((250, 46), (268, 62), (286, 52), (300, 74), (318, 68)),
  ((292, 92), (310, 108), (296, 124), (316, 138), (302, 156)),
  ((326, 160), (312, 176), (330, 190), (314, 208), (328, 222)),
  ((265, 200), (282, 216), (268, 232), (286, 246), (270, 262)),
  ((220, 236), (240, 248), (256, 238), (272, 256)),
  ((30, 150), (52, 140), (68, 158), (88, 146), (104, 164)),
  ((22, 196), (46, 188), (62, 206), (84, 194), (100, 212)),
)
// 小脑叶片
#let folia = (
  ((28, 252), (52, 236), (78, 246)),
  ((22, 268), (54, 252), (88, 262)),
  ((30, 284), (60, 270), (96, 278)),
  ((42, 296), (68, 284), (98, 292)),
)

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 基底：灰质皮层
  let op = catmull(outline, closed: true, seg: 5)
  line(..op.map(p => P(p.at(0), p.at(1))), close: true, fill: g(128), stroke: 1.2pt + g(40))

  // 内侧亮色白质与深部结构
  let inner = catmull(
    ((120, 120), (165, 92), (215, 90), (258, 110), (282, 150),
     (276, 200), (240, 238), (190, 252), (140, 246), (105, 220), (95, 180), (100, 145)),
    closed: true, seg: 5,
  )
  line(..inner.map(p => P(p.at(0), p.at(1))), close: true, fill: g(176), stroke: 1pt + g(90))
  //  thalamus / putamen 区（更深一层的椭圆区）
  let deep = catmull(
    ((130, 165), (160, 150), (210, 152), (250, 168), (262, 190),
     (240, 214), (190, 222), (145, 214), (120, 195)),
    closed: true, seg: 5,
  )
  line(..deep.map(p => P(p.at(0), p.at(1))), close: true, fill: g(150), stroke: 0.8pt + g(80))

  // 脑沟与脑回线条
  for f in sulci {
    let fp = catmull(f, seg: 5).map(p => P(p.at(0), p.at(1)))
    line(..fp, stroke: 1.8pt + g(62), line-cap: "round", line-join: "round")
  }
  // 小脑
  let cb = catmull(
    ((30, 236), (58, 228), (86, 240), (98, 264), (88, 288), (62, 298),
     (36, 290), (22, 268), (20, 250)),
    closed: true, seg: 5,
  )
  line(..cb.map(p => P(p.at(0), p.at(1))), close: true, fill: g(122), stroke: 1pt + g(55))
  for f in folia {
    let fp = catmull(f, seg: 5).map(p => P(p.at(0), p.at(1)))
    line(..fp, stroke: 1pt + g(70), line-cap: "round")
  }

  // 三个功能子区椭圆（浅灰半透明效果用实心浅灰 + 细边）
  let regions = (
    ((198, 58), (30, 19), -28deg, "SMA", 8pt),
    ((228, 96), (27, 17), -30deg, "前-", 6.6pt),
    ((264, 48), (22, 12), -30deg, "PMG", 7pt),
  )
  for (c, r, ang, lab, fs) in regions {
    // 用多边形近似旋转椭圆
    let pts = range(36).map(i => {
      let th = i * 10deg
      let x = r.at(0) * calc.cos(th)
      let y = r.at(1) * calc.sin(th)
      (c.at(0) + x * calc.cos(ang) - y * calc.sin(ang), c.at(1) + x * calc.sin(ang) + y * calc.cos(ang))
    })
    line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: g(205), stroke: 0.7pt + g(120))
    if lab == "前-" {
      content(P(231, 93), anchor: "center", angle: -30deg, text(size: 6.6pt, fill: g(120))[前-])
      content(P(229, 107), anchor: "center", angle: -30deg, text(size: 6.6pt, fill: g(120))[SMA])
    } else {
      content(P(c.at(0), c.at(1)), anchor: "center", angle: -30deg, text(size: fs, fill: g(160))[#lab])
    }
  }

  // 解剖标签
  content(P(170, 170), anchor: "center", text(size: 8.6pt, fill: white, weight: "bold")[丘脑])
  content(P(192, 212), anchor: "center", text(size: 8.6pt, fill: white, weight: "bold")[壳核])
  content(P(148, 232), anchor: "center", angle: -24deg, text(size: 8.2pt, fill: white, weight: "bold")[听觉皮层])
  content(P(65, 262), anchor: "center", angle: 28deg, text(size: 8pt, fill: white, weight: "bold")[小脑])
})
