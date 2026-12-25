// =====================================================================
// 图 6.31 —— 冗余/韧性设计的投资—能耗—可用性权衡：
//   (a) 投资成本 vs 能耗（k-resilient = 0..4）；
//   (b) 方案成本（运行/投资）vs 缓冲能力 k=0..3；
//   (c) 最大体积流量 vs 最坏情况失效数（虚线为最小功能需求）
// 原图：figures/fig06-31.png（1000×917）
// 说明：(a) 左为三维散点、右为二维投影；散点按原图数值近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 917
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let marker(k, x, y, s: 5.5) = {
  // k 对应形状：0 圆、1 三角、2 方、3 五边形、4 菱形
  let r = s * u
  if k == 0 {
    draw.circle(P(x, y), radius: r, fill: black, stroke: none)
  } else if k == 1 {
    draw.line(P(x, y - s), P(x + s * 0.95, y + s * 0.75), P(x - s * 0.95, y + s * 0.75), close: true, fill: black, stroke: none)
  } else if k == 2 {
    draw.rect(P(x - s * 0.85, y - s * 0.85), P(x + s * 0.85, y + s * 0.85), fill: black, stroke: none)
  } else if k == 3 {
    draw.line(P(x, y - s), P(x + s * 0.95, y - s * 0.25), P(x + s * 0.6, y + s * 0.85), P(x - s * 0.6, y + s * 0.85),
      P(x - s * 0.95, y - s * 0.25), close: true, fill: black, stroke: none)
  } else {
    draw.line(P(x, y - s), P(x + s, y), P(x, y + s), P(x - s, y), close: true, fill: black, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 投资成本 vs 能耗 ============
  // ---------- 左：三维散点 ----------
  let ox3 = 70
  let oy3 = 320
  // 竖直轴（投资成本）
  ln((ox3, oy3), (ox3, 20), t: 0.8pt, paint: rgb("#666666"))
  // 能耗轴
  ln((ox3, oy3), (ox3 + 240, oy3 + 30), t: 0.8pt, paint: rgb("#666666"))
  // 深度轴（k）
  ln((ox3 + 240, oy3 + 30), (ox3 + 400, oy3 - 10), t: 0.8pt, paint: rgb("#666666"))
  // 轴标签
  draw.content(P(34, 170), text(size: 13pt, style: "italic", rotate(-90deg, reflow: true)[投资成本（千欧元）]), anchor: "center", padding: 0pt)
  draw.content(P(120, 396), text(size: 13pt, style: "italic")[能耗（kW）], anchor: "center", padding: 0pt)
  draw.content(P(400, 362), text(size: 13pt, style: "italic")[k-resilient], anchor: "center", padding: 0pt)
  // 刻度
  for (v, yy) in ((25, 300), (75, 250), (125, 197), (175, 144), (225, 92)) {
    txt(ox3 - 24, yy, str(v), size: 12.5pt)
  }
  for e in (9, 10, 11, 12) {
    let px = ox3 + (e - 9) * 76
    txt(px, oy3 + 46, str(e), size: 12.5pt)
  }
  for k in (0, 1, 2, 3, 4) {
    let px = ox3 + 250 + k * 36
    txt(px, oy3 + 30 - k * 10 + 34, str(k), size: 12.5pt)
  }
  // 散点：每 k 一组（x 能耗 9..12；成本随能耗下降）
  for k in range(5) {
    let x0 = ox3 + 40 + k * 28
    let y0 = oy3 + 6 - k * 10
    for j in range(9) {
      let e = 0.35 + j * 0.42
      let cost = 25 + (175 - k * 18) * calc.exp(-e * 0.65) + (6 - k) * 4
      let px = x0 + e * 36
      let py = y0 - cost
      marker(k, px, py, s: 5)
    }
  }

  // ---------- 右：二维投影 ----------
  let ox2 = 640
  let oy2 = 320
  let X2(e) = ox2 + (e - 9) / 3 * 310
  let Y2(c) = oy2 - c / 225 * 290
  ln((ox2, oy2), (ox2 + 320, oy2), t: 0.8pt, paint: rgb("#666666"))
  ln((ox2, oy2), (ox2, 20), t: 0.8pt, paint: rgb("#666666"))
  for (v, yy) in ((25, Y2(25)), (75, Y2(75)), (125, Y2(125)), (175, Y2(175)), (225, Y2(225))) {
    txt(ox2 - 24, yy, str(v), size: 12.5pt)
  }
  for e in (9, 10, 11, 12) {
    txt(X2(e), oy2 + 18, str(e), size: 12.5pt)
  }
  draw.content(P(ox2 + 150, oy2 + 46), text(size: 13pt, style: "italic")[能耗（kW）], anchor: "center", padding: 0pt)
  draw.content(P(ox2 - 52, oy2 - 150), text(size: 13pt, style: "italic", rotate(-90deg, reflow: true)[投资成本（千欧元）]), anchor: "center", padding: 0pt)
  // 各 k 散点与点线趋势
  for k in range(5) {
    let pts = ()
    let base = 22 + k * 6
    for j in range(14) {
      let e = 8.9 + j * 0.22
      let c = base + (150 - k * 16) * calc.exp(-(e - 8.9) * 0.95) + 3 * calc.sin(j * 1.7 + k)
      marker(k, X2(e), Y2(c), s: 4.8)
      pts.push(P(X2(e), Y2(base + (150 - k * 16) * calc.exp(-(e - 8.9) * 0.95))))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 0.6pt, dash: (1.5pt, 2.5pt)))
  }
  // 图例（右上）
  let ly = 36
  for k in range(5) {
    let yy = ly + k * 28
    draw.line(P(ox2 + 160, yy), P(ox2 + 180, yy), stroke: (paint: black, thickness: 0.6pt, dash: (1.5pt, 2.5pt)))
    marker(k, ox2 + 200, yy, s: 5)
    draw.content(P(ox2 + 216, yy), text(size: 12.5pt, style: "italic")[#(str(k) + "-resilient")], anchor: "west", padding: 0pt)
  }
  txt(486, 448, [(a)], size: 15pt)

  // ============ (b) 方案成本 vs 缓冲能力 k ============
  let bx = 98
  let by = 760
  let bw = 360
  let bh = 250
  ln((bx, by), (bx + bw, by), t: 0.8pt, paint: rgb("#666666"))
  ln((bx, by), (bx, by - bh - 30), t: 0.8pt, paint: rgb("#666666"))
  for (v, label) in ((0, "0"), (20, "20"), (40, "40"), (60, "60"), (80, "80")) {
    let yy = by - v / 100 * bh
    ln((bx, yy), (bx - 6, yy), t: 0.7pt, paint: rgb("#666666"))
    txt(bx - 22, yy, label, size: 12.5pt)
  }
  for k in range(4) {
    txt(bx + 34 + k * 92, by + 18, str(k), size: 13pt)
  }
  draw.content(P(44, 630), text(size: 13pt, style: "italic", rotate(-90deg, reflow: true)[方案成本（千欧元）]), anchor: "center", padding: 0pt)
  draw.content(P(bx + bw / 2, by + 48), text(size: 13pt, style: "italic")[缓冲能力 $k$], anchor: "center", padding: 0pt)
  // 堆叠柱（下：运行=斜线，上：投资=空白）
  let opv = (48, 52, 47, 53)
  let tot = (73, 77, 82, 94)
  for k in range(4) {
    let x0 = bx + 14 + k * 92
    let x1 = x0 + 40
    let y_op = by - opv.at(k) / 100 * bh
    let y_tot = by - tot.at(k) / 100 * bh
    // 运行（斜线）
    draw.rect(P(x0, y_op), P(x1, by), fill: white, stroke: st(0.9pt, black))
    let d = -40
    let hh = by - y_op
    while d < 40 {
      let xs = calc.max(0, d)
      let ys = xs - d
      let xe = calc.min(40, d + hh)
      let ye = xe - d
      draw.line(P(x0 + xs, y_op + ys), P(x0 + xe, y_op + ye), stroke: st(0.5pt, black))
      d += 8
    }
    // 投资（空白）
    draw.rect(P(x0, y_tot), P(x1, y_op), fill: white, stroke: st(0.9pt, black))
  }
  // 图例（左上）
  draw.rect(P(bx + 50, by - bh - 18), P(bx + 92, by - bh + 10), fill: white, stroke: st(0.9pt, black))
  for k2 in range(6) {
    draw.line(P(bx + 54 + k2 * 6, by - bh + 10), P(bx + 62 + k2 * 6, by - bh - 14), stroke: st(0.5pt, black))
  }
  draw.content(P(bx + 104, by - bh - 2), text(size: 12.5pt, style: "italic")[运行], anchor: "west", padding: 0pt)
  draw.rect(P(bx + 50, by - bh + 26), P(bx + 92, by - bh + 54), fill: white, stroke: st(0.9pt, black))
  draw.content(P(bx + 104, by - bh + 42), text(size: 12.5pt, style: "italic")[投资], anchor: "west", padding: 0pt)
  txt(300, 894, [(b)], size: 15pt)

  // ============ (c) 最大体积流量 vs 最坏情况失效数 ============
  let cx = 590
  let cy = 760
  let XC(f) = cx + (f + 0.3) / 3.8 * 390
  let YC(v) = cy - v / 45 * 240
  ln((cx, cy), (cx + 400, cy), t: 0.8pt, paint: rgb("#666666"))
  ln((cx, cy), (cx, cy - 252), t: 0.8pt, paint: rgb("#666666"))
  for v in (0, 10, 20, 30, 40) {
    ln((cx, YC(v)), (cx - 6, YC(v)), t: 0.7pt, paint: rgb("#666666"))
    txt(cx - 22, YC(v), str(v), size: 12.5pt)
  }
  for f in (0, 1, 2, 3) {
    txt(XC(f), cy + 18, str(f), size: 13pt)
  }
  draw.content(P(566, 630), text(size: 13pt, style: "italic", rotate(-90deg, reflow: true)[最大体积流量（m³/h）]), anchor: "center", padding: 0pt)
  draw.content(P(cx + 200, cy + 48), text(size: 13pt, style: "italic")[最坏失效次数], anchor: "center", padding: 0pt)
  // 最小功能需求 虚线
  ln((cx, YC(23)), (cx + 390, YC(23)), t: 1.2pt, paint: black)
  draw.line(P(cx, YC(23)), P(cx + 390, YC(23)), stroke: (paint: black, thickness: 1.2pt, dash: (7pt, 4pt)))
  // 散点（各失效数下不同 k 的流量）
  let data = (
    (0, 0, 31.5), (0, 1, 32.0), (0, 2, 38.5), (0, 3, 32.2), (0, 4, 31.8),
    (1, 0, 0.3), (1, 1, 24.5), (1, 2, 28.0), (1, 3, 27.2), (1, 4, 0.0),
    (2, 0, 0.4), (2, 1, 0.2), (2, 2, 26.0), (2, 3, 25.5), (2, 4, 0.0),
    (3, 0, 0.2), (3, 1, 0.4), (3, 2, 0.2), (3, 3, 23.8), (3, 4, 0.2),
  )
  for (f, k, v) in data {
    marker(k, XC(f) + (k - 2) * 7, YC(v), s: 6)
  }
  // 图例
  let lgx = cx + 80
  let lgy = 498
  for (k, label, col) in ((0, [0-resilient], 0), (1, [1-resilient], 1), (2, [2-resilient], 0), (3, [3-resilient], 1)) {
    let yy = lgy + calc.rem(k, 2) * 28
    let xx = lgx + int(k / 2) * 170
    marker(k, xx, yy, s: 6)
    draw.content(P(xx + 14, yy), text(size: 12.5pt, style: "italic")[#label], anchor: "west", padding: 0pt)
  }
  draw.line(P(lgx, lgy + 58), P(lgx + 54, lgy + 58), stroke: (paint: black, thickness: 1.2pt, dash: (7pt, 4pt)))
  draw.content(P(lgx + 66, lgy + 58), text(size: 12.5pt, style: "italic")[最低功能], anchor: "west", padding: 0pt)
  txt(800, 894, [(c)], size: 15pt)
})
