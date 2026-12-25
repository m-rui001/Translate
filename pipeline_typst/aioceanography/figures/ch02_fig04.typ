// =====================================================================
// 图 ch02_fig04 —— 海表温度（SST）序列、异常与纬向滞后互相关分析
// 原图 925×563：a SST 时间序列；b SST 异常（红/蓝柱）；c 纬向滞后互相关；
// d 粗搜互相关（-4°~4°）；e 拟合曲线求精确滞后
// 数据曲线按原图量取要点后以折线近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 563
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 坐标轴辅助：矩形框 + 刻度
#let axis-box(x0, y0, x1, y1) = {
  rect(x0, y0, x1, y1, fill: white, stroke: 0.7pt)
}
// 折线（数据点数组 + 坐标映射函数）
#let curve(map, data, stroke: 0.8pt, fill: none, close: false) = {
  let pp = ()
  for d in data { pp.push(P(map(d.at(0)), map2(d.at(1)))) }
}

// 各面板手写坐标映射：x 轴数据域 [a,b] → 像素 [x0,x1]
#let X(x0, x1, a, b, v) = x0 + (v - a) / (b - a) * (x1 - x0)
// y 轴数据域 [a,b] → 像素 [y1(下), y0(上)]
#let Y(y0, y1, a, b, v) = y1 - (v - a) / (b - a) * (y1 - y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ a：SST 时间序列（红蓝点线叠合） ============
  let ax0 = 34; let ax1 = 286; let ay0 = 30; let ay1 = 310
  axis-box(ax0, ay0, ax1, ay1)
  // y 轴 24.5~28，x 轴 160°W~120°W
  for i in range(8) {
    let val = 24.5 + i * 0.5
    let y = Y(ay0 + 8, ay1 - 12, 24.5, 28, val)
    ln(((ax0, y), (ax0 + 4, y)), stroke: 0.6pt)
    txt(ax0 - 4, y, str(val), size: 6.5pt, anchor: "east")
  }
  // 横轴刻度
  let lx = ("160°W", "168°W", "156°W", "144°W", "132°W", "120°W")
  for i in range(6) {
    let x = ax0 + 12 + i * (ax1 - ax0 - 20) / 5
    ln(((x, ay1), (x, ay1 + 4)), stroke: 0.6pt)
    txt(x, ay1 + 12, lx.at(i), size: 6.5pt)
  }
  // 拟合曲线（红点连线近似下降 + 起伏）
  let pts-a = (
    (0.0, 27.9), (0.06, 27.75), (0.12, 27.7), (0.18, 27.3), (0.25, 27.15),
    (0.32, 27.05), (0.4, 26.75), (0.48, 26.55), (0.56, 26.2), (0.62, 25.75),
    (0.7, 25.95), (0.78, 25.3), (0.86, 25.15), (0.94, 25.3), (1.0, 25.15),
  )
  // 竖向红色柱（表示离散采样点）
  for i in range(0, 30) {
    let t = i / 29
    // 在拟合曲线附近插值
    let j = calc.min(calc.floor(t * (pts-a.len() - 1)), pts-a.len() - 2)
    let frac = t * (pts-a.len() - 1) - j
    let v = pts-a.at(j).at(1) * (1 - frac) + pts-a.at(j + 1).at(1) * frac
    let x = X(ax0 + 6, ax1 - 6, 0, 1, t)
    let yv = Y(ay0 + 8, ay1 - 12, 24.5, 28, v)
    ln(((x, ay1 - 6), (x, yv)), stroke: (paint: rgb("#e05050"), thickness: 2.4pt))
  }
  // 蓝色折线（更平滑的拟合）
  let bluepts = ()
  for i in range(30) {
    let t = i / 29
    let j = calc.min(calc.floor(t * (pts-a.len() - 1)), pts-a.len() - 2)
    let frac = t * (pts-a.len() - 1) - j
    let v = pts-a.at(j).at(1) * (1 - frac) + pts-a.at(j + 1).at(1) * frac
    bluepts.push((X(ax0 + 6, ax1 - 6, 0, 1, t), Y(ay0 + 8, ay1 - 12, 24.5, 28, v)))
  }
  ln(bluepts, stroke: (paint: rgb("#3050c0"), thickness: 0.9pt))
  txt(ax0 / 2 - 2, (ay0 + ay1) / 2, [SST HA（°C）], size: 8pt)
  // 旋转坐标轴标题（用 reflow 避免 bbox 偏移）
  draw.content(P(14, (ay0 + ay1) / 2), anchor: "center", text(size: 8pt, rotate(-90deg, reflow: true)[SST HA（°C）]))
  txt((ax0 + ax1) / 2, 584 - 30, [a], size: 11pt, weight: "bold")

  // ============ b：SST 异常（红蓝柱） ============
  let bx0 = 350; let bx1 = 590; let by0 = 30; let by1 = 310
  axis-box(bx0, by0, bx1, by1)
  // y 轴 -0.6 ~ 0.4
  for i in range(6) {
    let val = -0.6 + i * 0.2
    let y = Y(by0 + 6, by1 - 10, -0.6, 0.4, val)
    ln(((bx0, y), (bx0 + 4, y)), stroke: 0.6pt)
    txt(bx0 - 4, y, str(val), size: 6.5pt, anchor: "east")
  }
  let zero-y = Y(by0 + 6, by1 - 10, -0.6, 0.4, 0)
  ln(((bx0, zero-y), (bx1, zero-y)), stroke: 0.5pt)
  for i in range(6) {
    let x = bx0 + 12 + i * (bx1 - bx0 - 20) / 5
    ln(((x, by1), (x, by1 + 4)), stroke: 0.6pt)
    txt(x, by1 + 12, lx.at(i), size: 6.5pt)
  }
  // 异常柱：约 9 组正负交替峰
  let periods = (0.05, 0.17, 0.29, 0.41, 0.53, 0.65, 0.77, 0.9)
  let amp = (0.12, 0.25, 0.38, 0.2, -0.42, 0.35, 0.28, -0.35)
  for p in range(periods.len()) {
    let center = periods.at(p)
    for j in range(-3, 4) {
      let t = center + j * 0.014
      let a = amp.at(p) * (1 - calc.abs(j) * 0.22)
      if a > 0 {
        let x = X(bx0 + 6, bx1 - 6, 0, 1, t)
        let yv = Y(by0 + 6, by1 - 10, -0.6, 0.4, a)
        ln(((x, zero-y), (x, yv)), stroke: (paint: rgb("#d05050"), thickness: 2.0pt))
        ln(((x + 4, zero-y), (x + 4, yv + 10)), stroke: (paint: rgb("#3050c0"), thickness: 1.0pt))
      } else {
        let x = X(bx0 + 6, bx1 - 6, 0, 1, t)
        let yv = Y(by0 + 6, by1 - 10, -0.6, 0.4, a)
        ln(((x, zero-y), (x, yv)), stroke: (paint: rgb("#3050c0"), thickness: 2.0pt))
        ln(((x + 4, zero-y), (x + 4, yv - 10)), stroke: (paint: rgb("#d05050"), thickness: 1.0pt))
      }
    }
  }
  draw.content(P(340, (by0 + by1) / 2), anchor: "center", text(size: 8pt, rotate(-90deg, reflow: true)[去趋势 SST HA（°C）]))
  txt((bx0 + bx1) / 2, 558, [b], size: 11pt, weight: "bold")

  // ============ c：纬向滞后互相关曲线（-30~30） ============
  let cx0 = 640; let cx1 = 900; let cy0 = 30; let cy1 = 310
  axis-box(cx0, cy0, cx1, cy1)
  for i in range(6) {
    let val = -1 + i * 0.4
    let y = Y(cy0 + 6, cy1 - 10, -1, 1, val)
    ln(((cx0, y), (cx0 + 4, y)), stroke: 0.6pt)
    txt(cx0 - 4, y, str(val), size: 6.5pt, anchor: "east")
  }
  let zero-c = Y(cy0 + 6, cy1 - 10, -1, 1, 0)
  ln(((cx0, zero-c), (cx1, zero-c)), stroke: 0.5pt)
  for i in range(7) {
    let val = -30 + i * 10
    let x = X(cx0 + 10, cx1 - 10, -35, 35, val)
    ln(((x, cy1), (x, cy1 + 4)), stroke: 0.6pt)
    txt(x, cy1 + 12, str(val), size: 6.5pt)
  }
  // 粉色竖线（离散相关值）
  for i in range(-34, 35) {
    let t = i
    // 余弦型振荡（周期约 11°）
    let v = 0.85 * calc.cos(t * 360 / 11.2 * 1deg) * calc.exp(-calc.abs(t) / 46)
    let x = X(cx0 + 10, cx1 - 10, -35, 35, t)
    let yv = Y(cy0 + 6, cy1 - 10, -1, 1, v)
    ln(((x, zero-c), (x, yv)), stroke: (paint: rgb("#c060c0"), thickness: 1.8pt))
  }
  // 绿色小框标记峰顶
  let px = X(cx0 + 10, cx1 - 10, -35, 35, -1.2)
  let py = Y(cy0 + 6, cy1 - 10, -1, 1, 0.86)
  rect(px - 10, py - 10, px + 10, py + 12, fill: none, stroke: (paint: rgb("#40b040"), thickness: 1.2pt))
  draw.content(P(620, (cy0 + cy1) / 2), anchor: "center", text(size: 8pt, rotate(-90deg, reflow: true)[互相关]))
  txt((cx0 + cx1) / 2, 560, [c], size: 11pt, weight: "bold")

  // ============ d：粗搜互相关（-4~4） ============
  let dx0 = 48; let dx1 = 296; let dy0 = 344; let dy1 = 528
  axis-box(dx0, dy0, dx1, dy1)
  for i in range(5) {
    let val = 0.75 + i * 0.05
    let y = Y(dy0 + 6, dy1 - 12, 0.75, 0.95, val)
    ln(((dx0, y), (dx0 + 4, y)), stroke: 0.6pt)
    txt(dx0 - 4, y, str(val), size: 6.5pt, anchor: "east")
  }
  for i in range(9) {
    let val = -4 + i
    let x = X(dx0 + 8, dx1 - 8, -4, 4, val)
    ln(((x, dy1), (x, dy1 + 4)), stroke: 0.6pt)
    txt(x, dy1 + 12, str(val), size: 6.5pt)
  }
  // 粉色柱：钟形，峰值在 -1.5 附近
  for i in range(31) {
    let t = -3.6 + i * 0.24
    let v = 0.78 + 0.11 * calc.exp(-((t + 1.45) / 0.9) * ((t + 1.45) / 0.9))
    let x = X(dx0 + 8, dx1 - 8, -4, 4, t)
    let yv = Y(dy0 + 6, dy1 - 12, 0.75, 0.95, v)
    ln(((x, dy1 - 10), (x, yv)), stroke: (paint: rgb("#c060c0"), thickness: 1.6pt))
  }
  // 绿色星号标记峰顶
  let sx = X(dx0 + 8, dx1 - 8, -4, 4, -1.45)
  let sy = Y(dy0 + 6, dy1 - 12, 0.75, 0.95, 0.89)
  ln(((sx - 5, sy), (sx + 5, sy)), stroke: (paint: rgb("#40b040"), thickness: 1.4pt))
  ln(((sx, sy - 5), (sx, sy + 5)), stroke: (paint: rgb("#40b040"), thickness: 1.4pt))
  draw.content(P(14, (dy0 + dy1) / 2), anchor: "center", text(size: 8pt, rotate(-90deg, reflow: true)[互相关]))
  txt((dx0 + dx1) / 2, dy1 + 32, [纬向滞后（°）], size: 8pt)
  txt((dx0 + dx1) / 2, 570 - 6, [d], size: 11pt, weight: "bold")

  // ============ e：抛物线拟合求精确滞后 ============
  let ex0 = 350; let ex1 = 598; let ey0 = 344; let ey1 = 528
  axis-box(ex0, ey0, ex1, ey1)
  for i in range(6) {
    let val = 0.84 + i * 0.01
    let y = Y(ey0 + 6, ey1 - 12, 0.84, 0.90, val)
    ln(((ex0, y), (ex0 + 4, y)), stroke: 0.6pt)
    txt(ex0 - 4, y, str(val), size: 6.5pt, anchor: "east")
  }
  for i in range(5) {
    let val = -3 + i * 0.5
    let x = X(ex0 + 8, ex1 - 8, -3, -1, val)
    ln(((x, ey1), (x, ey1 + 4)), stroke: 0.6pt)
    txt(x, ey1 + 12, str(val), size: 6.5pt)
  }
  // 抛物线曲线（灰）
  let par = ()
  for i in range(40) {
    let t = -3 + i * 0.05
    let v = 0.8885 - 0.012 * (t + 2.05) * (t + 2.05)
    if v >= 0.84 {
      par.push((X(ex0 + 8, ex1 - 8, -3, -1, t), Y(ey0 + 6, ey1 - 12, 0.84, 0.90, v)))
    }
  }
  ln(par, stroke: (paint: rgb("#666666"), thickness: 1.1pt))
  // 峰顶绿色点
  let fx = X(ex0 + 8, ex1 - 8, -3, -1, -2.05)
  let fy = Y(ey0 + 6, ey1 - 12, 0.84, 0.90, 0.8885)
  circ(fx, fy, 3.2, fill: rgb("#40b040"), stroke: none)
  // 蓝色虚线垂直引线
  ln(((fx, fy), (fx, ey1 - 12)), stroke: (paint: rgb("#3050c0"), thickness: 0.8pt), dash: "dashed")
  txt(fx + 42, ey1 - 44, [最终估计], size: 8pt, fill: rgb("#3050c0"))
  txt(fx + 42, ey1 - 32, [精确滞后], size: 8pt, fill: rgb("#3050c0"))
  draw.content(P(316, (ey0 + ey1) / 2), anchor: "center", text(size: 8pt, rotate(-90deg, reflow: true)[互相关]))
  txt((ex0 + ex1) / 2, dy1 + 32, [纬向滞后（°）], size: 8pt)
  txt((ex0 + ex1) / 2, 570 - 6, [e], size: 11pt, weight: "bold")
})
