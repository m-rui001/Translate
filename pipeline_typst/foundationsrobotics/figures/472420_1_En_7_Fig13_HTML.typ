// 图 7.13  用 RANSAC 检测代表两个平面的两组三维点
// 原图 1358×737（左：两组带标记的点；右：拟合出的两个平面）
#import "_kit.typ": *
#fig(1358, 737, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl)
  let blue = rgb("#1c3f9e")
  let redc = rgb("#d62728")
  let gray = rgb("#8a8a8a")

  // 伪随机哈希（确定性，避免点聚集）
  let rnd(n) = {
    let x = calc.sin(n * 12.9898 + 78.233) * 43758.5453
    x - calc.floor(x)
  }

  // 3D → 2D 投影；面板宽约 680
  let draw-panel(ox, with-planes) = {
    let F = (ox + 300, 700)      // 前下角 (a=0, b=0, c=-40)
    let ea = (-8.4, -2.2)
    let eb = (8.2, -2.7)
    let ec = (0, -7.2)
    let Q(a, b, c) = (
      F.at(0) + a * ea.at(0) + b * eb.at(0),
      F.at(1) + a * ea.at(1) + b * eb.at(1) + (c + 40) * ec.at(1),
    )
    let ca = 25
    let cb = 30
    let cmin = -40
    let cmax = 40
    // 立方体线框
    let corners = ((0, 0), (ca, 0), (ca, cb), (0, cb))
    for (a, b) in corners {
      ln(Q(a, b, cmin), Q(a, b, cmax), stroke: st(rgb("#c9c9c9"), 1pt))
    }
    for c in (cmin, cmax) {
      pl((Q(0, 0, c), Q(ca, 0, c), Q(ca, cb, c), Q(0, cb, c)), stroke: st(rgb("#c9c9c9"), 1pt), close: true)
    }
    // 地面网格
    for a in range(0, 26, step: 5) {
      ln(Q(a, 0, cmin), Q(a, cb, cmin), stroke: st(rgb("#dddddd"), 0.8pt))
    }
    for b in range(0, 31, step: 6) {
      ln(Q(0, b, cmin), Q(ca, b, cmin), stroke: st(rgb("#dddddd"), 0.8pt))
    }
    // 坐标轴（z 轴在左后角 a=25,b=0；底边 a 轴、b 轴）
    ln(Q(ca, 0, cmin), Q(ca, 0, cmax), stroke: st(ink, 1.3pt))
    ln(Q(ca, 0, cmin), Q(0, 0, cmin), stroke: st(ink, 1.3pt))
    ln(Q(0, 0, cmin), Q(0, cb, cmin), stroke: st(ink, 1.3pt))
    for v in (-40, -30, -20, -10, 0, 10, 20, 30, 40) {
      let q = Q(ca, 0, v)
      ln((q.at(0) - 8, q.at(1)), (q.at(0), q.at(1)), stroke: st(ink, 0.9pt))
      txt(q.at(0) - 13, q.at(1), str(v), size: 8pt, anchor: "east")
    }
    for v in (5, 10, 15, 20, 25) {
      let q = Q(v, 0, cmin)
      txt(q.at(0) - 8, q.at(1) + 16, str(v), size: 8pt)
    }
    let q0 = Q(0, 0, cmin)
    txt(q0.at(0) - 8, q0.at(1) + 16, [0], size: 8pt, anchor: "east")
    for v in (-10, 0, 10, 20, 30) {
      let q = Q(0, (v + 10) * 0.6, cmin)
      txt(q.at(0) + 10, q.at(1) + 16, str(v), size: 8pt, anchor: "west")
    }
    // 右侧图：两个拟合平面（灰色网格平行四边形）
    if with-planes {
      let plane(c) = {
        let a0 = 4
        let a1 = 22
        let b0 = 1
        let b1 = 24
        pl((Q(a0, b0, c), Q(a1, b0, c), Q(a1, b1, c), Q(a0, b1, c)), fill: rgb("#dcdfe3"), stroke: st(gray, 1.2pt), close: true)
        for a in range(0, 13) {
          let aa = a0 + a * 1.5
          ln(Q(aa, b0, c), Q(aa, b1, c), stroke: st(rgb("#8f8f8f"), 0.6pt))
        }
        for b in range(0, 13) {
          let bb = b0 + b * 2
          ln(Q(a0, bb, c), Q(a1, bb, c), stroke: st(rgb("#8f8f8f"), 0.6pt))
        }
      }
      plane(18)
      plane(-12)
    }
    // 两组确定性点
    for i in range(0, 100) {
      let u1 = rnd(i + 1)
      let u2 = rnd(i + 137)
      let u3 = rnd(i + 311)
      // 上平面点（蓝）：c 约 10..35
      let aa = 4 + 16 * u1
      let bb = 1 + 19 * u2
      let cc = 10 + 24 * u3
      let qu = Q(aa, bb, cc)
      circle(qu.at(0), qu.at(1), 4, fill: white, stroke: st(blue, 1.4pt))
      // 下平面点（红）：c 约 -25..-5
      let a2 = 4 + 16 * u2
      let b2 = 1 + 19 * u3
      let c2 = -25 + 18 * u1
      let qd = Q(a2, b2, c2)
      circle(qd.at(0), qd.at(1), 4, fill: white, stroke: st(redc, 1.4pt))
      // 少量离群点（右侧图中显示为小点）
      if with-planes and i >= 92 {
        let oc = if calc.rem(i, 2) == 0 { 30 } else { -30 }
        let qo = Q(u1 * 20 + 3, u2 * 20 + 2, oc)
        circle(qo.at(0), qo.at(1), 2.6, fill: if calc.rem(i, 2) == 0 { blue } else { redc })
      }
    }
  }

  draw-panel(0, false)
  draw-panel(680, true)
})
