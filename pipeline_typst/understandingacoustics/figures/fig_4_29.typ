// =====================================================================
// 图 4.29 —— 动态模量 E1 与耗散比 E2/E1 随温度 T 和频率 ν 的三维曲面
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_29.png（1120×505 px）
// 左：E1, dynes/cm²（10^7～10^11）；右：E2/E1（0.01～10）；
// 两图横轴均为 T, °C（-40～40），斜轴均为 ν, cps（10^-2～10^8，对数）。
// 曲面按转变温区（τ 与频率的关系）做定性重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 505
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(15)
#let st = 1.1pt + ink

// 三维投影：像素 = O + a*U + b*V + h*W
#let pj(ox, oy, ux, uy, vx, vy, wz) = {
  ((a, b, h)) => (ox + a * ux + b * vx, oy + a * uy + b * vy + h * wz)
}

// 分段联曲面（u 方向：T；v 方向：logν）
#let surf(proj, fifn, n: 14, fillc: white) = {
  for iv in range(0, n) {
    // 从后向前（v 大者先画）
    let b0 = (n - 1 - iv) / n; let b1 = (n - iv) / n
    for iu in range(0, n) {
      let a0 = iu / n; let a1 = (iu + 1) / n
      let pts = (
        P(..proj((a0, b0, fifn(a0, b0)))),
        P(..proj((a1, b0, fifn(a1, b0)))),
        P(..proj((a1, b1, fifn(a1, b1)))),
        P(..proj((a0, b1, fifn(a0, b1)))),
      )
      draw.line(..pts, close: true, fill: fillc, stroke: 0.85pt + luma(35%))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ================= 左图：E1 =================
  let p1 = pj(60, 390, 295, 75, 180, -175, -200)
  // 无量纲高度：w = (log10(E1) - 7) / 4
  let e1(a, b) = {
    // 转变温度随频率升高：b=0 时 a≈0.38（约 -10°C），b=1 时 a≈1.0
    let ac = 0.38 + 0.62 * b
    let step = 1 / (1 + calc.exp((a - ac) / 0.055))
    let w = 0.05 + 0.86 * step
    // 高温端轻微流变下降
    w - 0.05 * a * a
  }
  surf(p1, e1, n: 16)
  // 右侧面（u=1）深色幕墙
  let n = 16
  for iv in range(0, n) {
    let b0 = iv / n; let b1 = (iv + 1) / n
    let pts = (
      P(..p1((1, b0, 0))),
      P(..p1((1, b0, e1(1, b0)))),
      P(..p1((1, b1, e1(1, b1)))),
      P(..p1((1, b1, 0))),
    )
    draw.line(..pts, close: true, fill: luma(22%), stroke: 0.5pt + ink)
  }
  // 前面（b=0）深色幕墙
  for iu in range(0, n) {
    let a0 = iu / n; let a1 = (iu + 1) / n
    let pts = (
      P(..p1((a0, 0, 0))),
      P(..p1((a0, 0, e1(a0, 0)))),
      P(..p1((a1, 0, e1(a1, 0)))),
      P(..p1((a1, 0, 0))),
    )
    draw.line(..pts, close: true, fill: luma(18%), stroke: 0.5pt + ink)
  }

  // Z 轴（左）刻度与标题
  for k in range(7, 12) {
    let h = (k - 7) / 4
    let lp = p1((0, 0, h))
    draw.line(P(lp.at(0), lp.at(1)), P(lp.at(0) - 8, lp.at(1)), stroke: 0.9pt + ink)
    draw.content(P(lp.at(0) - 11, lp.at(1)), anchor: "east", text(size: 9.5pt)[10#super[#k]])
  }
  draw.content(P(12, 330), anchor: "center", text(size: 10pt, rotate(-90deg, reflow: true)[E#sub[1], dynes / cm#super[2]]))
  // T 轴刻度
  for (i, lbl) in ((-40, "-40"), (-20, "-20"), (0, "0"), (20, "20"), (40, "40")) {
    let a = (i + 40) / 80
    let pt = p1((a, 0, 0))
    draw.line(P(pt.at(0), pt.at(1)), P(pt.at(0) - 2, pt.at(1) + 8), stroke: 0.8pt + ink)
    draw.content(P(pt.at(0) - 6, pt.at(1) + 14), anchor: "north-east", text(size: 11pt)[#lbl])
  }
  draw.content(P(200, 480), anchor: "center", text(size: 11.5pt, style: "italic")[T, °C])
  // ν 轴刻度（V 方向，从 10^-2 到 10^8）
  for (b, lbl) in ((0.0, "10\u{207B}\u{00B2}"), (0.2, "1"), (0.4, "10\u{00B2}"), (0.6, "10\u{2074}"), (0.8, "10\u{2076}"), (1.0, "10\u{2078}")) {
    let pt = p1((1, b, 0))
    draw.line(P(pt.at(0), pt.at(1)), P(pt.at(0) + 10, pt.at(1) + 2), stroke: 0.8pt + ink)
    draw.content(P(pt.at(0) + 24, pt.at(1) + 16), anchor: "west", text(size: 10pt)[#lbl])
  }
  draw.content(P(485, 420), anchor: "center", text(size: 11.5pt, rotate(-38deg, reflow: true)[ν, cps]))

  // ================= 右图：E2/E1 =================
  let p2 = pj(650, 390, 285, 72, 172, -170, -160)
  // 高度：w = (log10(E2/E1) - (-2)) / 3
  let e2(a, b) = {
    // 耗散峰沿转变曲线移动
    let ac = 0.26 + 0.58 * b
    let peak = calc.exp(-((a - ac) / 0.17) * ((a - ac) / 0.17))
    let base = 0.10 + 0.12 * (1 - a) + 0.08 * b
    0.08 + 0.72 * peak + base
  }
  surf(p2, e2, n: 16)
  // 右侧面深色
  for iv in range(0, n) {
    let b0 = iv / n; let b1 = (iv + 1) / n
    let pts = (
      P(..p2((1, b0, 0))),
      P(..p2((1, b0, e2(1, b0)))),
      P(..p2((1, b1, e2(1, b1)))),
      P(..p2((1, b1, 0))),
    )
    draw.line(..pts, close: true, fill: luma(22%), stroke: 0.5pt + ink)
  }
  // 前面（b=0）深色
  for iu in range(0, n) {
    let a0 = iu / n; let a1 = (iu + 1) / n
    let pts = (
      P(..p2((a0, 0, 0))),
      P(..p2((a0, 0, e2(a0, 0)))),
      P(..p2((a1, 0, e2(a1, 0)))),
      P(..p2((a1, 0, 0))),
    )
    draw.line(..pts, close: true, fill: luma(16%), stroke: 0.5pt + ink)
  }

  // Z 轴（左）刻度：10, 1, 0.1, 0.1?, 0.01（原图刻度 4 级）
  for (h, lbl, shown) in ((1.0, "10", "10"), (0.667, "1.0", "1.0"), (0.333, "0.1", "0.1"), (0.0, "0.01", "0.01")) {
    let lp = p2((0, 0, h))
    draw.line(P(lp.at(0), lp.at(1)), P(lp.at(0) - 12, lp.at(1)), stroke: 0.9pt + ink)
    draw.content(P(lp.at(0) - 11, lp.at(1)), anchor: "east", text(size: 9.5pt)[#shown])
  }
  draw.content(P(607, 320), anchor: "center", text(size: 10pt, rotate(-90deg, reflow: true)[E#sub[2] / E#sub[1]]))
  // T 轴刻度
  for (i, lbl) in ((-40, "-40"), (-20, "-20"), (0, "0"), (20, "20"), (40, "40")) {
    let a = (i + 40) / 80
    let pt = p2((a, 0, 0))
    draw.line(P(pt.at(0), pt.at(1)), P(pt.at(0) - 2, pt.at(1) + 8), stroke: 0.8pt + ink)
    draw.content(P(pt.at(0) - 6, pt.at(1) + 14), anchor: "north-east", text(size: 11pt)[#lbl])
  }
  draw.content(P(790, 480), anchor: "center", text(size: 11.5pt, style: "italic")[T, °C])
  // ν 轴刻度
  for (b, lbl) in ((0.0, "10\u{207B}\u{00B2}"), (0.2, "1"), (0.4, "10\u{00B2}"), (0.6, "10\u{2074}"), (0.8, "10\u{2076}"), (1.0, "10\u{2078}")) {
    let pt = p2((1, b, 0))
    draw.line(P(pt.at(0), pt.at(1)), P(pt.at(0) + 10, pt.at(1) + 2), stroke: 0.8pt + ink)
    draw.content(P(pt.at(0) + 24, pt.at(1) + 16), anchor: "west", text(size: 10pt)[#lbl])
  }
  draw.content(P(1068, 420), anchor: "center", text(size: 11.5pt, rotate(-38deg, reflow: true)[ν, cps]))
})
