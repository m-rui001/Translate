// =====================================================================
// 图 17.5 —— 低氧通气反应（CeTZ 手绘矢量重绘）
// 原图：figures/fig17.5.png（1500×2034 px）
// 横轴：肺泡 PO2（mmHg）；纵轴：通气量（L/min BTPS）
// 曲线自 32 mmHg 附近陡升，在 80 mmHg 以上趋于 10 L/min 的平坦基线。
// 坐标沿用原图像素（左上原点、y 向下），由 P(x, y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 2034
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 配色（取自原图）：浅灰底、黑色坐标轴、深栗色曲线
#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")

// 文本：像素坐标定位 + 锚点
#let t(x, y, body, size: 14pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}

// 折线：像素坐标数组 → CeTZ 线
#let pl(pts, col: INK, th: 1pt, dash: none) = {
  let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// Catmull-Rom 样条：把稀疏控制点加密为平滑折线
#let cr(pts, n: 12) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < pts.len() { pts.at(i + 2) } else { pts.at(i + 1) }
    for k in range(n) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * s + (2 * a0 - 5 * a1 + 4 * a2 - a3) * s2 + (-a0 + 3 * a1 - 3 * a2 + a3) * s3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.at(pts.len() - 1))
  out
}

#context canvas({
  // 白色满幅底板，固定画布 bbox
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 351        // 纵轴 x
  let ax-y = 1649       // 横轴 y
  let ax-right = 1462   // 横轴右端
  let ax-top = 24       // 纵轴顶端
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.1pt)

  // 横轴刻度（mmHg）：20–140，步长 20
  let xt = ((351, "20"), (530, "40"), (709, "60"), (895, "80"), (1081, "100"), (1266, "120"), (1462, "140"))
  for (x, s) in xt {
    pl(((x, ax-y - 45), (x, ax-y + 45)), th: 1pt)
    t(if x == 1462 { 1450 } else { x }, ax-y + 115, s, size: 14pt)
  }
  // 纵轴刻度（L/min BTPS）：0–70，步长 10
  let yt = ((1649, "0"), (1405, "10"), (1183, "20"), (949, "30"), (716, "40"), (493, "50"), (257, "60"), (24, "70"))
  for (y, s) in yt {
    pl(((ax-x - 48, y), (ax-x + 48, y)), th: 1pt)
    t(ax-x - 75, y, s, size: 14pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(100, 900), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 16pt, weight: "bold", fill: INK)[通气量 (L/分钟 BTPS)]))
  t(905, 1920, [Alveolar PO#sub[2]], size: 16pt, weight: "bold")
  t(905, 2010, [(mmHg)], size: 16pt)

  // ---------- 低氧反应曲线 ----------
  // 控制点逐点量自原图（陡升段用行采样、平坦段用列采样）
  let curve = (
    (461, 164), (464, 300), (469, 400), (475, 480), (481, 640), (491, 800),
    (505, 960), (516, 1040), (531, 1120), (553, 1200), (589, 1280),
    (659, 1360), (720, 1393), (800, 1414), (880, 1423), (960, 1425),
    (1040, 1424), (1120, 1423), (1200, 1421), (1280, 1420), (1400, 1420),
  )
  pl(cr(curve, n: 10), col: MAR, th: 3.4pt)
})
