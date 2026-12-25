// =====================================================================
// 图 4.7 —— 能量增量（Energy increase）随应变（Strain s/s_c）的变化
// 原图：figures/fig_4_7.png（669×505 px）
// 实线+空心圆：总能量增量（0 → 0.085 eV/atom）；
// 虚线：弹性（Hertzian）贡献，从 0.085 单调降至 0；
// 竖直虚线箭头表示两者之差（每 0.05 应变一步）；内插图为变形单元示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 669
#let H = 505
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 16pt, lang: "en")

#let ink = rgb("#111111")

// 坐标框
#let x0 = 94
#let x1 = 649
#let y0 = 21
#let y1 = 427
#let DX(d) = x0 + d * (x1 - x0)
#let DY(v) = y1 - v / 0.09 * (y1 - y0)

// 折线
#let pline(pts, col: ink, th: 1.8pt, dash: none) = {
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)
  }
}

// 位移箭头（细杆 + 实心三角头）
#let varrow(a, b, th: 1.4pt, head: 10, hw: 4.0) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(a.at(0), a.at(1)), P(b.at(0) - ux * head * 0.8, b.at(1) - uy * head * 0.8), stroke: ink + th)
  let tip = (b.at(0), b.at(1))
  let base = (b.at(0) - ux * head, b.at(1) - uy * head)
  let qx = -uy * hw
  let qy = ux * hw
  draw.line(
    P(tip.at(0), tip.at(1)), P(base.at(0) - qx, base.at(1) - qy), P(base.at(0) + qx, base.at(1) + qy),
    close: true, fill: ink, stroke: ink + 0.4pt,
  )
}

// 灰色原子 / 白色空位圈
#let grey-atom(c, r: 8.0) = {
  draw.circle(
    P(c.at(0), c.at(1)), radius: r * u,
    fill: gradient.radial(center: (35%, 35%), radius: 80%, (rgb("#d0d0d0"), 0%), (rgb("#8a8a8a"), 55%), (rgb("#6a6a6a"), 100%)),
    stroke: rgb("#444444") + 1.4pt,
  )
}
#let white-site(c, r: 8.0) = {
  draw.circle(P(c.at(0), c.at(1)), radius: r * u, fill: white, stroke: rgb("#333333") + 1.8pt)
}

// 总能量数据点（应变 0, 0.05, …, 1.00；按原图逐点量取）
#let data = (
  (0.00, 0.0000), (0.05, 0.0010), (0.10, 0.0012), (0.15, 0.0019), (0.20, 0.0033),
  (0.25, 0.0053), (0.30, 0.0072), (0.35, 0.0108), (0.40, 0.0141), (0.45, 0.0181),
  (0.50, 0.0214), (0.55, 0.0273), (0.60, 0.0325), (0.65, 0.0383), (0.70, 0.0445),
  (0.75, 0.0509), (0.80, 0.0574), (0.85, 0.0643), (0.90, 0.0713), (0.95, 0.0786),
  (1.00, 0.0855),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // —— 坐标框 ——
  draw.rect(P(x0, y0), P(x1, y1), stroke: ink + 1.2pt)

  // x 刻度：主刻度 0.2，次刻度 0.1
  for k in range(0, 6) {
    let d = k * 0.2
    let x = DX(d)
    draw.line(P(x, y1), P(x, y1 - 9), stroke: ink + 1.1pt)
    draw.line(P(x, y0), P(x, y0 + 9), stroke: ink + 1.1pt)
    let lbl = if k == 0 { "0" } else if k == 5 { "1" } else { "0." + str(k * 2) }
    draw.content(P(x, y1 + 19), text(size: 12pt)[#lbl], anchor: "center")
  }
  for k in range(5) {
    let kk = k * 2 + 1
    let x = DX(kk * 0.1)
    draw.line(P(x, y1), P(x, y1 - 4), stroke: ink + 0.9pt)
    draw.line(P(x, y0), P(x, y0 + 4), stroke: ink + 0.9pt)
  }
  // y 刻度：主刻度 0.01
  for k in range(0, 10) {
    let v = k * 0.01
    let y = DY(v)
    draw.line(P(x0, y), P(x0 + 8, y), stroke: ink + 1.1pt)
    draw.line(P(x1, y), P(x1 - 8, y), stroke: ink + 1.1pt)
    let lbl = if k == 0 { "0" } else if k == 2 { "0.02" } else if k == 4 { "0.04" } else if k == 6 { "0.06" } else if k == 8 { "0.08" } else { "0.0" + str(k) }
    draw.content(P(x0 - 6, y), text(size: 12pt)[#lbl], anchor: "east")
  }

  // —— 弹性贡献虚线（左高右低，从 0.085 降至 0）——
  let elast = ()
  for k in range(0, 41) {
    let s = k / 40
    elast.push((DX(s), DY(0.085 * calc.pow(1 - s, 1.85))))
  }
  pline(elast, th: 1.2pt, dash: (3pt, 2.5pt))

  // —— 主曲线与空心圆数据点 ——
  let pts = data.map(q => (DX(q.at(0)), DY(q.at(1))))
  pline(pts, th: 1.4pt)
  for c in pts {
    draw.circle(P(c.at(0), c.at(1)), radius: 4.3 * u, fill: white, stroke: ink + 1.0pt)
  }

  // —— 竖直虚线箭头（s = 0.70 … 1.00，每 0.05 一根）——
  for k in range(14, 20) {
    let s = k * 0.05
    let x = DX(s)
    // 上端：主曲线上（按数据点线性插值）
    let yt = DY(data.at(k).at(1))
    // 下端：弹性虚线上（s=1 时为 0）
    let yb = if k == 20 { DY(0) } else { DY(0.085 * calc.pow(1 - s, 1.85)) }
    draw.line(P(x, yt), P(x, yb - 7), stroke: (paint: ink, thickness: 1.1pt, dash: (4pt, 3pt)))
    // 实心三角箭头（朝下）
    draw.line(P(x, yb), P(x - 4.6, yb - 10), P(x + 4.6, yb - 10), close: true, fill: ink, stroke: ink + 0.3pt)
  }

  // —— 内插图：变形单元 ——
  varrow((333.8, 55), (350, 38.8))
  varrow((371.3, 95), (356.3, 112.5))
  varrow((446.3, 85), (462.5, 68.8))
  varrow((317.5, 127.5), (300, 145))
  varrow((412.5, 137.5), (430, 118.8))
  varrow((356.3, 168.8), (375, 150))
  varrow((281.3, 181.3), (263.8, 200))
  varrow((392.5, 211.3), (380, 227.5))

  draw.line(
    P(288, 49), P(455, 49), P(440, 215), P(273, 215),
    close: true, fill: none, stroke: ink + 1.2pt,
  )

  white-site((333.8, 55))
  grey-atom((371.3, 95))
  grey-atom((446.3, 85))
  white-site((317.5, 127.5))
  white-site((412.5, 137.5))
  grey-atom((356.3, 168.8))
  grey-atom((281.3, 181.3))
  white-site((392.5, 211.3))

  // —— 轴标题 ——
  draw.content(P(371, 480), text(size: 13pt)[应变（$s \/ s_c$）], anchor: "center")
  draw.content(
    P(25, 225),
    box(rotate(-90deg, reflow: true, text(size: 13pt)[能量升高（eV/原子）])),
    anchor: "center",
  )
})
