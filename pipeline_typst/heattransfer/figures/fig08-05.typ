// 图 8.5 低 Gr 时自然对流边界层增厚（二维物体干涉图中的等温线，矢量示意近似）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 16.48cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1979
#let ph = 2174
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
// 圆角胶囊路径（用于等温线）
#let capsule(cx, cy, hw, hh, r, n: 64) = {
  let pts = ()
  for i in range(0, n + 1) {
    let t = 2 * calc.pi * i / n
    // 超椭圆近似（指数 4）
    let c = calc.cos(t)
    let s = calc.sin(t)
    let x = cx + hw * (if c >= 0 { calc.pow(c, 0.45) } else { -calc.pow(-c, 0.45) })
    let y = cy + hh * (if s >= 0 { calc.pow(s, 0.45) } else { -calc.pow(-s, 0.45) })
    pts.push(P(x, y))
  }
  pts
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ a) 圆头平板（胶囊状） ============
  let ax = 500.0
  let ay = 450.0
  // 外轮廓与多层等温线
  for k in range(0, 12) {
    let sc = 1.0 + k * 0.055
    draw.line(..capsule(ax, ay, 150 * sc, 420 * sc, 150, n: 72), stroke: if k == 0 { 4.0pt } else { 1.4pt })
  }
  // 中心深色区
  draw.line(..capsule(ax, ay, 108, 380, 108, n: 64), close: true, fill: rgb("#2a2a2a"), stroke: rgb("#111") + 2pt)
  // 左上被截断（板向上延伸出画面）
  draw.rect(P(0, 0), P(ax + 420, 40), fill: white, stroke: none)
  // 标注
  L(30, 1015, [  宽 1.34 cm、前缘圆滑的平板], size: 15pt, anchor: "start")
  L(35, 1070, [置于空气中，$T_w = 46.5 degree "C"$，$Delta T = 17.0 degree "C"$，$"Gr"_"半径" approx 2250$], size: 15pt, anchor: "start")

  // ============ b) 方形柱（菱形等温线，带上升羽流） ============
  let bx = 1470.0
  let by = 1080.0
  // 方形柱实心
  draw.line(P(bx, by - 190), P(bx + 230, by), P(bx, by + 190), P(bx - 230, by), close: true, fill: rgb("#111"), stroke: rgb("#111") + 2pt)
  // 周围多层菱形等温线
  for k in range(1, 9) {
    let sc = 1.0 + k * 0.16
    draw.line(P(bx, by - 190 * sc), P(bx + 230 * sc, by), P(bx, by + 190 * sc), P(bx - 230 * sc, by), close: true, stroke: if k == 1 { 3.6pt } else { 1.5pt })
  }
  // 上升羽流：两侧粗黑曲线与中心细线
  draw.line(P(bx - 250, by + 50), P(bx - 290, by - 250), P(bx - 300, 500), P(bx - 320, 90), stroke: 10pt)
  draw.line(P(bx + 250, by + 50), P(bx + 290, by - 250), P(bx + 300, 500), P(bx + 320, 90), stroke: 10pt)
  // 羽流内尖峰形等温线
  for k in range(0, 5) {
    let w = 38 - k * 4
    let topy = 470 - k * 55
    let pts = ()
    for i in range(0, 31) {
      let t = i / 30.0
      let y = by - 220 - (by - 220 - topy) * t
      let halfw = w * (1 - calc.pow(t, 3.5)) + 8
      if i == 0 { pts.push(P(bx - halfw, y)) }
      // 右侧
    }
    let full = ()
    for i in range(0, 31) {
      let t = i / 30.0
      let y = by - 220 - (by - 220 - topy) * t
      let halfw = w * (1 - calc.pow(t, 3.5)) + 8 + 14 * calc.sin(calc.pi * t)
      full.push(P(bx + halfw, y))
    }
    for i in range(0, 31) {
      let t = 1 - i / 30.0
      let y = by - 220 - (by - 220 - topy) * t
      let halfw = w * (1 - calc.pow(t, 3.5)) + 8 + 14 * calc.sin(calc.pi * t)
      full.push(P(bx - halfw, y))
    }
    draw.line(..full, stroke: 2.4pt)
  }
  // 外圈包络（包围方形和羽流的等温线）
  for k in range(0, 4) {
    let sc = 2.0 + k * 0.18
    draw.line(P(bx, by - 190 * sc - 180), P(bx + 230 * sc + 40, by), P(bx, by + 190 * sc), P(bx - 230 * sc - 40, by), close: true, stroke: 2.2pt)
  }
  // 羽流上方细线
  draw.line(P(bx - 30, 460), P(bx - 20, 90), stroke: 1.8pt)
  draw.line(P(bx + 30, 460), P(bx + 20, 90), stroke: 1.8pt)
  // 标注
  L(1050, 1665, [  低 Gr 值方柱], size: 15pt, anchor: "start")
  L(1065, 1720, [（图中显示干涉图], size: 15pt, anchor: "start")
  L(1065, 1775, [in [8.7].)], size: 15pt, anchor: "start")

  // ============ c) 空气中圆柱的等温线 ============
  let cx = 500.0
  let cy = 1905.0
  // 中轴线（细线）
  draw.line(P(cx, 1480), P(cx, 2125), stroke: 1.6pt, dash: (10pt, 8pt))
  // 圆柱
  draw.circle(P(cx, cy), radius: 78 * u, stroke: 4.0pt, fill: white)
  // 多层梨形等温线（上窄下宽/圆）
  let pear(cx, cy, w, h, n: 72) = {
    let pts = ()
    for i in range(0, n + 1) {
      let t = 2 * calc.pi * i / n
      let c = calc.cos(t)
      let s = calc.sin(t)
      // 上半拉长变窄
      let yy = cy + h * s * (if s < 0 { 1.85 } else { 1.0 })
      let ww = w * (if s < 0 { 1.0 - 0.55 * calc.pow(-s, 1.4) } else { 1.0 + 0.12 * s })
      pts.push(P(cx + ww * c, yy))
    }
    pts
  }
  for k in range(1, 11) {
    let sc = 1.0 + k * 0.20
    draw.line(..pear(cx, cy, 82 * sc, 88 * sc), stroke: if k == 1 { 3.2pt } else { 1.5pt })
  }
  // 温度数字标注（沿不同等温线顶部）
  L(cx, cy + 10, [$101.4 degree "C"$], size: 14pt)
  let tlabs = ((94, 1760), (86.9, 1725), (79.7, 1688), (72.5, 1650), (65.3, 1608), (58.1, 1560), (50.9, 1505))
  for lb in tlabs {
    L(cx + 52, lb.at(1) + 30, str(lb.at(0)), size: 13pt)
  }
  L(cx + 260, 1480, [$36.5$], size: 13pt)
  L(cx + 90, 1500, [$43.7$], size: 13pt)
  L(cx + 480, 1500, [$29.3 degree "C"$], size: 13pt)
  // 比例尺 1 cm（左侧）
  draw.line(P(180, 1650), P(180, 1880), stroke: 2.6pt)
  for k in range(0, 10) {
    let y = 1650 + k * 25.5
    draw.line(P(180, y), P(230, y), stroke: 1.8pt)
  }
  draw.line(P(215, 1650), P(215, 1880), stroke: 1.8pt)
  for k in range(1, 10) {
    let y = 1650 + k * 25.5
    draw.line(P(180, y), P(230, y), stroke: 1.8pt)
  }
  L(130, 1815, [1 cm], size: 14pt, rot: -90deg)
  // 标注
  L(30, 2140, [  空气中圆柱周围实测等温线], size: 15pt, anchor: "start")
  L(35, 2195, [$"when" "Gr"_D approx 585 " (from [8.7])."$], size: 15pt, anchor: "start")
})
