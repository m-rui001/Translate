// 图 20.4：环形静电/磁阱中 ND₃ 分子团多次往返的密度峰（100th–1025th RT）及衰减/单峰宽度插图
// 原图 1452×763 px；主图横轴为时间（断裂轴，6 段），左上为中空环形线圈装置照片（灰阶示意）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1452
#let H = 763
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

// 主图六段的时间范围
#let segs = (
  ("1.27440", "1.27460", 1.27440, 1.27460, 160, 380),
  ("3.82350", "3.82370", 3.82350, 3.82370, 490, 704),
  ("6.37260", "6.37280", 6.37260, 6.37280, 818, 1030),
  ("8.15690", "8.15710", 8.15690, 8.15710, 1142, 1352),
)

// 画一个高斯峰（基线 y0，中心 cx，高 h，宽 w）
#let peak(cx, y0, h, w) = {
  let pts = ()
  for k in range(0, 50) {
    let xx = cx - w * 2.2 + k * w * 4.4 / 49
    let yy = y0 - h * calc.exp(-calc.pow((xx - cx) / w, 2)) - 4 * rv(k + 5)
    pts.push(P(xx, yy))
  }
  draw.line(..pts, stroke: 1.5pt + black)
}

#context canvas({
  // 椭圆辅助（CeTZ 0.5.3 无 draw.ellipse；以 48 边折线逼近，坐标均为 Canvas 单位）
  let ell(c, rx, ry, fill: none, stroke: none) = {
    let pts = ()
    for k in range(0, 49) {
      let t = 2 * calc.pi * k / 48
      pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 主图坐标轴（断裂横轴） ----
  let y0 = 630
  let yTop = 110
  draw.line(P(70, y0), P(1400, y0), stroke: 1.3pt + black)
  draw.line(P(70, y0), P(70, yTop), stroke: 1.3pt + black)
  draw.content(P(24, 370), text(size: 8pt, rotate(-90deg, reflow: true)[ND#sub[3] density (arb. units)]))
  draw.content(P(700, 738), anchor: "north", text(size: 8pt)[time (s)])
  // y 轴刻度 0 与 1
  draw.line(P(62, y0), P(78, y0), stroke: 1.0pt + black)
  draw.line(P(62, yTop), P(78, yTop), stroke: 1.0pt + black)
  draw.content(P(56, y0 - 10), anchor: "north-east", text(size: 8pt)[0])
  draw.content(P(56, yTop - 10), anchor: "north-east", text(size: 8pt)[1])
  // 六段并排（断裂横轴）：(起点, 终点, 峰值中心, 峰高, 峰宽, 左标签, 右标签)
  let segs2 = (
    (105, 300, 185, 515, 9.0, "1.27440", "1.27460"),
    (420, 580, 505, 265, 8.0, "3.82350", "3.82370"),
    (700, 850, 790, 145, 7.0, "6.37260", "6.37280"),
    (915, 1065, 995, 105, 6.5, "8.15690", "8.15710"),
    (1105, 1245, 1175, 55, 5.5, "10.19620", "10.19640"),
    (1270, 1410, 1320, 34, 5.0, "13.06390", "13.06410"),
  )
  for (xa, xb, cx, hh, ww, la, lb) in segs2 {
    draw.line(P(xa, y0), P(xb, y0), stroke: 1.0pt + black)
    draw.line(P(xa, y0 + 10), P(xa, y0), stroke: 1.0pt + black)
    draw.line(P(xb, y0 + 10), P(xb, y0), stroke: 1.0pt + black)
    draw.content(P(xa, y0 + 16), anchor: "north-west", text(size: 4.8pt)[#la])
    draw.content(P(xb, y0 + 16), anchor: "north-east", text(size: 4.8pt)[#lb])
    // 断裂符号
    draw.line(P(xb + 8, y0 - 6), P(xb + 14, y0), P(xb + 6, y0 + 6))
    peak(cx, y0, hh, ww)
  }
  // 峰标注（置于各峰顶上方）
  draw.content(P(150, 28), anchor: "north-west", text(size: 7.5pt)[100#super[th]])
  draw.content(P(100, 58), anchor: "north-west", text(size: 7.2pt)[round trip (RT)])
  draw.content(P(392, 340), anchor: "north-west", text(size: 7.2pt)[300#super[th] RT])
  draw.content(P(742, 462), anchor: "north-west", text(size: 7.2pt)[500#super[th] RT])
  draw.content(P(948, 512), anchor: "north-west", text(size: 7.2pt)[640#super[th] RT])
  draw.content(P(1120, 562), anchor: "north-west", text(size: 7.2pt)[800#super[th] RT])
  draw.content(P(1275, 582), anchor: "north-west", text(size: 7.2pt)[1025#super[th] RT])
  // 虚线连接（单峰放大示意）
  draw.line(P(1245, 588), P(1200, 505), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(1415, 588), P(1420, 505), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))

  // ============ 装置照片（灰阶示意）：中空环形线圈阵列 ============
  let px0 = 470
  let py0 = 40
  let px1 = 1000
  let py1 = 330
  draw.rect(P(px0, py0), P(px1, py1), fill: rgb("#1c1c1c"), stroke: none)
  // 环形平台（金属亮边）
  ell(P(735, 298), 238 * u, 30 * u, fill: rgb("#9a9a9a"), stroke: none)
  ell(P(735, 295), 232 * u, 31 * u, fill: rgb("#5a5a5a"), stroke: none)
  ell(P(735, 291), 204 * u, 26 * u, fill: rgb("#2a2a2a"), stroke: none)
  // 环形排列的铜线圈（约 26 个）
  for k in range(0, 26) {
    let ang = k / 26 * 2 * calc.pi
    let cx = 735 + 190 * calc.cos(ang)
    let cy = 215 + 78 * calc.sin(ang)
    let wdt = if calc.sin(ang) > -0.2 { 26 } else { 20 }
    ell(P(cx, cy), wdt * 0.55 * u, 32 * u, fill: rgb("#d9a05a"), stroke: rgb("#8a5a2a") + 0.8pt)
    draw.circle(P(cx, cy), radius: 8 * u, fill: rgb("#3a2a1a"), stroke: none)
  }
  // 中心金属柱
  draw.rect(P(712, 130), P(758, 290), fill: rgb("#c0c0c0"), stroke: rgb("#666666") + 0.8pt)
  draw.rect(P(700, 280), P(770, 310), fill: rgb("#888888"), stroke: none)
  // 照片底部亮平台
  ell(P(735, 316), 205 * u, 11 * u, fill: rgb("#b8b8b8"), stroke: none)

  // ============ 右上插图：对数衰减曲线 ============
  let sx0 = 1050
  let sy0 = 26
  let sx1 = 1420
  let sy1 = 250
  draw.line(P(sx0, sy0), P(sx0, sy1), stroke: 1.0pt + black)
  draw.line(P(sx0, sy1), P(sx1, sy1), stroke: 1.0pt + black)
  // y 对数刻度 0.01, 0.1, 1
  for (lab, yy) in (("1", 46), ("0.1", 132), ("0.01", 218)) {
    draw.line(P(sx0, yy), P(sx0 + 8, yy), stroke: 0.8pt + black)
    draw.content(P(sx0 - 8, yy - 6), anchor: "north-east", text(size: 7pt)[#lab])
  }
  draw.content(P(992, 130), text(size: 7.5pt, rotate(-90deg, reflow: true)[ND#sub[3] density (arb. units)]))
  for (lab, xx) in (("0", 1050), ("2", 1098), ("4", 1147), ("6", 1196), ("8", 1244), ("10", 1293), ("12", 1342), ("14", 1390)) {
    draw.content(P(xx, sy1 + 18), anchor: "north", text(size: 7pt)[#lab])
  }
  draw.content(P(1240, sy1 + 46), anchor: "north", text(size: 8pt)[time (s)])
  // 红色拟合线
  let r1 = P(1048, 34)
  let r2 = P(1420, 232)
  draw.line(r1, r2, stroke: 1.4pt + rgb("#d62728"))
  // 数据点（带误差棒）
  for (k, (xx, yy, err)) in ((0, (1120, 54, 6)), (1, (1188, 96, 8)), (2, (1232, 122, 9)), (3, (1278, 136, 9)), (4, (1322, 158, 10)), (5, (1388, 186, 14))) {
    draw.line(P(xx, yy - err), P(xx, yy + err), stroke: 1.0pt + black)
    draw.rect(P(xx - 4, yy - 4), P(xx + 4, yy + 4), fill: black, stroke: none)
  }
  draw.content(P(1340, 60), anchor: "north-east", text(size: 8pt)[τ = 3.2 s])

  // ============ 右中插图：单峰 21 μs 宽度 ============
  let wx0 = 1090
  let wy0 = 340
  let wx1 = 1430
  let wy1 = 500
  draw.line(P(wx0, wy1), P(wx1, wy1), stroke: 1.0pt + black)
  draw.line(P(wx0, wy1), P(wx0, wy0), stroke: 1.0pt + black)
  // 峰形
  let pp = ()
  for k in range(0, 100) {
    let t = k / 99
    let xx = wx0 + 20 + t * 300
    let yv = 0.88 * calc.exp(-calc.pow((t - 0.52) / 0.1, 2)) + 0.02 * rv(k + 11)
    pp.push(P(xx, wy1 - yv * (wy1 - wy0)))
  }
  draw.line(..pp, stroke: 1.3pt + black)
  // 宽度箭头 21 μs
  draw.line(P(1200, 398), P(1292, 398), stroke: 1.0pt + black)
  draw.line(P(1210, 392), P(1200, 398), stroke: 1.0pt + black)
  draw.line(P(1210, 404), P(1200, 398), stroke: 1.0pt + black)
  draw.line(P(1282, 392), P(1292, 398), stroke: 1.0pt + black)
  draw.line(P(1282, 404), P(1292, 398), stroke: 1.0pt + black)
  draw.content(P(1325, 380), anchor: "north-west", text(size: 8pt)[21 μs])
  for (lab, xx) in (("13.06390", 1115), ("13.06400", 1250), ("13.06410", 1385)) {
    draw.content(P(xx, wy1 + 18), anchor: "north", text(size: 5.2pt)[#lab])
  }
  draw.content(P(1250, wy1 + 46), anchor: "north", text(size: 8pt)[time (s)])
})
