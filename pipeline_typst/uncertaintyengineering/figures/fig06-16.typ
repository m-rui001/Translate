// =====================================================================
// 图 6.16 —— 不同预钻孔深度（0 / 1.25 / 2.5 / 3.75 mm）下切削面积 A 与扭矩
//             随时间的变化（实验 vs 仿真，刃带 A/B/C 与总计）
// 原图：figures/fig06-16.png（915×528）
// 说明：四列 (a)–(d)；曲线按原图台阶/上升时刻与幅值近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 915
#let H = 528
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm + 0.89 * 1cm, height: H * u * 1cm + 0.50 * 1cm + 0.89 * 1cm, margin: 0.70cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))

// 3D 孔口渲染小图（灰度示意）
#let inset(x, y) = {
  draw.rect(P(x, y), P(x + 68, y + 40), fill: rgb("#e8e8e8"), stroke: st(0.4pt, rgb("#aaaaaa")))
  for k in range(4) {
    draw.circle(P(x + 34, y + 22 - k * 4), radius: ((28 - k * 5) * u, (12 - k * 2.5) * u), fill: rgb(int(150 - k * 18), int(150 - k * 18), int(150 - k * 18)), stroke: none)
  }
  draw.line(P(x + 2, y + 36), P(x + 66, y + 36), stroke: st(1.2pt, rgb("#777777")))
}

// 单列：ox 左界，t0 起始时刻（s），mode 影响面积台阶
#let column(ox, t0, mode) = {
  let pw = 140
  let X(t) = ox + t / 0.6 * pw
  // 上图：A 0~0.35
  let y0 = 152
  let ph = 104
  let YA(v) = y0 - v / 0.35 * ph
  draw.line(P(ox, y0), P(ox + pw, y0), stroke: st(0.7pt, black))
  draw.line(P(ox, y0), P(ox, y0 - ph - 14), stroke: st(0.7pt, black))
  // y 刻度 0,0.1,0.2,0.3
  for v in (0, 0.1, 0.2, 0.3) {
    draw.line(P(ox, YA(v)), P(ox - 5, YA(v)), stroke: st(0.6pt, black))
    if ox < 120 { txt(ox - 26, YA(v), if v == 0 { "0" } else { str(v) }, size: 12pt) }
  }
  // 台阶曲线（刃带 A/B/C，总计）
  let step-curve(tab, t: 0.9pt, col: black, dash: none) = {
    let pts = ()
    for i in range(0, 240) {
      let tt = i / 239 * 0.58
      let v = 0
      // 分段线性插值
      for k in range(tab.len() - 1) {
        let a = tab.at(k)
        let b = tab.at(k + 1)
        if tt >= a.at(0) and tt < b.at(0) {
          let f = (tt - a.at(0)) / (b.at(0) - a.at(0))
          v = a.at(1) + f * (b.at(1) - a.at(1))
        }
      }
      if tt >= tab.at(tab.len() - 1).at(0) { v = tab.at(tab.len() - 1).at(1) }
      pts.push(P(X(tt), YA(v)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: t, dash: dash))
  }
  // 各列时间偏移（随预钻孔深度增大而推迟）
  let dA = if mode == 0 { 0.04 } else { t0 - 0.06 }
  let dB = if mode == 0 { 0.075 } else { t0 - 0.02 }
  let dC = if mode == 0 { 0.10 } else { t0 + 0.01 }
  let dT = if mode == 0 { 0.11 } else { t0 + 0.02 }
  // 刃带 A/B/C（实线/虚线/点划线），平台约 0.10~0.11
  step-curve(((0, 0), (dA, 0), (dA + 0.05, 0.07), (0.6, 0.07)), t: 0.8pt, col: rgb("#222222"))
  step-curve(((0, 0), (dB, 0), (dB + 0.05, 0.10), (0.6, 0.10)), t: 0.8pt, col: rgb("#222222"), dash: (5pt, 3pt))
  step-curve(((0, 0), (dC, 0), (dC + 0.05, 0.105), (0.6, 0.105)), t: 0.8pt, col: rgb("#222222"), dash: (7pt, 3pt, 1.5pt, 3pt))
  // 总计（灰点线）到 0.33
  step-curve(((0, 0), (dA, 0), (dT + 0.02, 0.10), (dT + 0.07, 0.33), (0.6, 0.33)), t: 1pt, col: rgb("#9a9a9a"), dash: (1.2pt, 2.5pt))
  // 小插图与标题
  inset(ox + 6, 8)

  // 下图：扭矩 0~5 Nm
  let yb = 402
  let phb = 114
  let YT(v) = yb - v / 5 * phb
  draw.line(P(ox, yb), P(ox + pw, yb), stroke: st(0.7pt, black))
  draw.line(P(ox, yb), P(ox, yb - phb - 14), stroke: st(0.7pt, black))
  for v in (0, 2, 4) {
    draw.line(P(ox, YT(v)), P(ox - 5, YT(v)), stroke: st(0.6pt, black))
    if ox < 120 { txt(ox - 26, YT(v), str(v), size: 12pt) }
  }
  // 实验（黑实线，带噪声）
  let exp-pts = ()
  for i in range(0, 300) {
    let tt = i / 299 * 0.58
    let v = 0
    let tr = t0
    if tt > tr {
      let w = tt - tr
      v = 4.25 * (1 - calc.exp(-w / 0.035)) + 0.09 * calc.sin(tt * 210) + 0.05 * calc.sin(tt * 370)
    }
    exp-pts.push(P(X(tt), YT(v)))
  }
  draw.line(..exp-pts, stroke: st(0.8pt, black))
  // 仿真（灰虚线）
  let sim-pts = ()
  for i in range(0, 300) {
    let tt = i / 299 * 0.58
    let v = if tt > t0 + 0.006 { 4.33 * (1 - calc.exp(-(tt - t0 - 0.006) / 0.03)) } else { 0 }
    sim-pts.push(P(X(tt), YT(v)))
  }
  draw.line(..sim-pts, stroke: st(1pt, rgb("#9a9a9a")), dash: (5pt, 3pt))
  // x 刻度 0, 0.2
  draw.line(P(X(0), yb), P(X(0), yb + 6), stroke: st(0.7pt, black))
  txt(X(0), yb + 22, "0", size: 12.5pt)
  draw.line(P(X(0.2), yb), P(X(0.2), yb + 6), stroke: st(0.7pt, black))
  txt(X(0.2), yb + 22, "0.2", size: 12.5pt)
  txt(ox + pw / 2, yb + 52, [时间（以s）], size: 13.5pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部总标题
  txt(34, 24, [预钻孔深度:], size: 15pt, anchor: "west")
  txt(114, 54, [0mm], size: 15pt)
  txt(318, 54, [1.25mm], size: 15pt)
  txt(524, 54, [2.5mm], size: 15pt)
  txt(724, 54, [3.75mm], size: 15pt)

  // 左总纵轴标签
  txt(22, 100, [$A$ 以mm#super[2]], size: 14pt, rot: 90deg)
  txt(22, 354, [$"扭矩"$ 以Nm], size: 14pt, rot: 90deg)

  // 四列
  column(84, 0.05, 0)
  column(288, 0.10, 1)
  column(494, 0.20, 2)
  column(694, 0.27, 3)

  // 右侧图例（上：刃带 A/B/C/总计）
  let lx = 842
  ln((lx, 128), (lx + 40, 128), t: 0.8pt, paint: black)
  txt(lx + 46, 128, [刃带 A], size: 14pt, anchor: "west")
  ln((lx, 156), (lx + 40, 156), t: 0.8pt, paint: black)
  draw.line(P(lx, 156), P(lx + 40, 156), stroke: (paint: black, thickness: 0.8pt, dash: (5pt, 3pt)))
  txt(lx + 46, 156, [刃带 B], size: 14pt, anchor: "west")
  draw.line(P(lx, 184), P(lx + 40, 184), stroke: (paint: black, thickness: 0.8pt, dash: (7pt, 3pt, 1.5pt, 3pt)))
  txt(lx + 46, 184, [刃带 C], size: 14pt, anchor: "west")
  draw.line(P(lx, 212), P(lx + 40, 212), stroke: (paint: rgb("#9a9a9a"), thickness: 1pt, dash: (1.2pt, 2.5pt)))
  txt(lx + 46, 212, [总计], size: 14pt, anchor: "west")
  // 右下图例（实验/仿真）
  ln((lx, 380), (lx + 40, 380), t: 0.8pt, paint: black)
  txt(lx + 46, 380, [实验], size: 14pt, anchor: "west")
  ln((lx, 408), (lx + 40, 408), t: 0.8pt, paint: rgb("#9a9a9a"))
  draw.line(P(lx, 408), P(lx + 40, 408), stroke: (paint: rgb("#9a9a9a"), thickness: 1pt, dash: (5pt, 3pt)))
  txt(lx + 46, 408, [仿真], size: 14pt, anchor: "west")

  // 子图标签
  txt(150, 506, [(a)], size: 14pt)
  txt(356, 506, [(b)], size: 14pt)
  txt(560, 506, [(c)], size: 14pt)
  txt(766, 506, [(d)], size: 14pt)
})
