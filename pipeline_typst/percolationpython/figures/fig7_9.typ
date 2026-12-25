// 图 7.9：三角晶格上格点渗流的重整化方案示意图
// 上方为三角晶格的 8 个超格点（红色）及其连接；下方为 c = 1…4 的类别构型。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 10.81cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let W = 990
#let H = 973
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)

// 三角晶格：水平行 y = 12 + 125*m (m=0..5)，相邻行格点错开 71.4 px
#let rowy = (12, 137, 262, 387, 512, 636)
// 各条水平线在画面中延伸到的范围
#let hspan = ((12, 869), (57, 941), (13, 896), (57, 941), (13, 896), (83, 940))

// 8 个红色超格点位置（像素）
#let reds = (
  (441, 92.7), (226.9, 217.6), (655, 217.7), (441, 342.5),
  (869.1, 342.5), (226.9, 467.3), (655, 467.3), (441, 592.2),
)
// 红色超格点之间的键
#let red_edges = (
  (0,1), (0,2), (0,3), (1,3), (1,5), (2,3), (2,4),
  (2,6), (3,5), (3,6), (3,7), (4,6), (5,7), (6,7),
)
// 黑色格点：4 行 × 6 个（行 0/2 与行 1/3 交错）
#let blacks = (
  (84, 137), (227, 137), (370, 137), (512, 137), (655, 137), (798, 137),
  (155, 262), (298, 262), (441, 262), (583, 262), (726, 262), (869, 262),
  (84, 387), (227, 387), (370, 387), (512, 387), (655, 387), (798, 387),
  (155, 512), (298, 512), (441, 512), (583, 512), (726, 512), (869, 512),
)
// 点线六边形中心（按三角晶格的三角中心呈蜂窝状排列）
#let hexes = (
  (155, 95), (441, 95), (727, 95),
  (298, 220), (584, 220), (869, 220),
  (155, 345), (441, 345), (727, 345),
  (298, 470), (584, 470), (869, 470),
  (155, 595), (441, 595), (727, 595),
)

// 画一个扁平六边形（用于点线轮廓）
#let hex_path(cx, cy, rx, ry) = {
  let pts = ()
  for k in range(6) {
    let a = 60deg * k
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pts
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 三角晶格线 ----
  // 水平线
  for m in range(6) {
    let (x0, x1) = hspan.at(m)
    draw.line(P(x0, rowy.at(m)), P(x1, rowy.at(m)), stroke: (thickness: 0.55pt, paint: luma(40)))
  }
  // 两组斜线：格点间距 142.8，每下降一行横向偏移 71.4
  // 线段裁剪到晶格区域 x ∈ [12, 941]、y ∈ [12, 636]，避免撑大画布
  let dx = 71.4
  let period = 142.8
  let ytop = 12
  let ybot = 636
  let clip_seg(x0, y0, x1, y1) = {
    let vx = x1 - x0
    let vy = y1 - y0
    let t0 = 0.0
    let t1 = 1.0
    let ps = (-vx, vx, -vy, vy)
    let qs = (x0 - 12, 941 - x0, y0 - 12, 636 - y0)
    for k in range(4) {
      let pk = ps.at(k)
      let qk = qs.at(k)
      if pk == 0 {
        if qk < 0 { t0 = 2.0 }
      } else {
        let r = qk / pk
        if pk < 0 {
          if r > t1 { t0 = 2.0 } else if r > t0 { t0 = r }
        } else {
          if r < t0 { t0 = 2.0 } else if r < t1 { t1 = r }
        }
      }
    }
    if t0 <= t1 { (x0 + vx * t0, y0 + vy * t0, x0 + vx * t1, y0 + vy * t1) } else { none }
  }
  for i in range(-1, 8) {
    // 族 1：自左上向右下倾斜
    let xa = 12 + period * i
    let seg1 = clip_seg(xa, ytop, xa + dx * 5, ybot)
    if seg1 != none {
      draw.line(P(seg1.at(0), seg1.at(1)), P(seg1.at(2), seg1.at(3)), stroke: (thickness: 0.55pt, paint: luma(40)))
    }
    // 族 2：自右上向左下倾斜
    let xb = 155 + period * i
    let seg2 = clip_seg(xb, ytop, xb - dx * 5, ybot)
    if seg2 != none {
      draw.line(P(seg2.at(0), seg2.at(1)), P(seg2.at(2), seg2.at(3)), stroke: (thickness: 0.55pt, paint: luma(40)))
    }
  }
  // 点线六边形
  for (cx, cy) in hexes {
    draw.line(..hex_path(cx, cy, 55, 47), close: true,
      stroke: (thickness: 0.55pt, paint: luma(110), dash: (2pt, 2.5pt)))
  }
  // 红色键
  for (a, b) in red_edges {
    let p = reds.at(a)
    let q = reds.at(b)
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (thickness: 1.0pt, paint: rgb("#df3224")))
  }
  // 黑色格点
  for (x, y) in blacks {
    draw.circle(P(x, y), radius: 26.4 * u, fill: black, stroke: none)
  }
  // 红色超格点
  for (x, y) in reds {
    draw.circle(P(x, y), radius: 27 * u, fill: rgb("#df3224"), stroke: (thickness: 0.8pt, paint: black))
  }

  // ---- 下方 4 个类别构型 c = 1…4 ----
  // 三角形顶点：底边 y=869，顶点 y=744，底边宽度 143
  let bases = (93, 334, 566, 798)
  // 每个构型中三个顶点是否占据：[顶点, 左下, 右下]
  let occ = ((1, 1, 1), (0, 1, 1), (0, 1, 0), (0, 0, 0))
  for k in range(4) {
    let x0 = bases.at(k)
    let vx = x0 + 71.5
    let vy = 744
    let vl = x0
    let vr = x0 + 143
    let by = 869
    // 三角形边
    draw.line(P(vx, vy), P(vl, by), P(vr, by), close: true, stroke: (thickness: 0.7pt, paint: black))
    // 三个顶点圆圈
    let o = occ.at(k)
    let vs = ((vx, vy, o.at(0)), (vl, by, o.at(1)), (vr, by, o.at(2)))
    for (cx, cy, filled) in vs {
      draw.circle(P(cx, cy), radius: 26 * u, fill: if filled == 1 { black } else { white },
        stroke: (thickness: 0.7pt, paint: black))
    }
    draw.content(P(x0 + 71.5, 941), text(size: 12pt, style: "italic")[c=#(k + 1)])
  }
})
