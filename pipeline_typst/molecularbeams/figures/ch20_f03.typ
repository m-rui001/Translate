// 图 20.3：飞行时间（TOF）谱随实验条件的变化（多条堆叠谱线）及左上角宇称分量能级图
// 原图 1137×1553 px；横轴 飞行时间 0–4.0 ms，蓝色虚线标出 t=0 与同步分子主峰参考线。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1137
#let H = 1700
#let w-cm = 14.5
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let guide = rgb("#3568b8")

  // 主坐标框：时间 0…4.0 ms，谱线堆叠（y 像素 1510…45）
  let x0 = 92
  let x1 = 1110
  let ytop = 45
  let ybot = 1510
  let X(t) = x0 + t / 4.0 * (x1 - x0)
  draw.rect(P(x0, ytop), P(x1, ybot), stroke: 1.2pt + black)
  // 横轴刻度（每 0.5 ms）；页面高度已留出刻度与轴标题的空间
  for k in range(0, 9) {
    let t = k * 0.5
    let xx = X(t)
    draw.line(P(xx, ybot), P(xx, ybot - 10), stroke: 1.0pt + black)
    draw.line(P(xx, ytop), P(xx, ytop + 8), stroke: 0.8pt + black)
    draw.content(P(xx, ybot + 38), anchor: "north", text(size: 11pt, font: "Times New Roman")[#calc.round(t, digits: 1)])
  }
  draw.content(P(600, ybot + 95), text(size: 13pt, font: "Times New Roman")[飞行时间（ms）])

  // 竖直虚线：t=0 参考线
  draw.line(P(X(0.2), 560), P(X(0.2), ybot), stroke: (paint: guide, thickness: 1.3pt, dash: "dashed"))

  // ---- 7 条堆叠谱线（自下而上基线分别在 y = 1330, 1230, 1125, 1015, 905, 795, 670） ----
  let bases = (1330, 1230, 1125, 1015, 905, 795, 670)
  // 每条谱线的主峰中心时间、峰高、以及梳状精细峰的起始/结束时间
  let specs = (
    (2.55, 55, 0.0, 0.0, 0),
    (2.50, 65, 0.0, 0.0, 0),
    (2.42, 150, 0.25, 0.78, 40),
    (2.44, 175, 0.25, 1.15, 42),
    (2.47, 210, 0.25, 1.38, 44),
    (2.49, 220, 0.25, 1.55, 46),
    (2.52, 340, 0.25, 1.90, 60),
  )
  for (si, (tc, amp, c0, c1, ncomb)) in specs.enumerate() {
    let base = bases.at(si)
    let pts = ()
    for k in range(0, 500) {
      let t = 0.05 + k * 0.0079
      // 多峰结构：主峰 + 左侧伴峰
      let yv = 0
      yv += amp * calc.exp(-calc.pow((t - tc) / 0.055, 2))
      yv += 0.18 * amp * calc.exp(-calc.pow((t - (tc - 0.13)) / 0.05, 2))
      yv += 0.10 * amp * calc.exp(-calc.pow((t - (tc - 0.42)) / 0.07, 2))
      yv += 0.07 * amp * calc.exp(-calc.pow((t - (tc + 0.22)) / 0.06, 2))
      // 梳状精细峰（仅在对应时间段内出现）
      if ncomb > 0 and t >= c0 and t <= c1 {
        let ph = (t - c0) / (c1 - c0) * ncomb
        let frac = ph - calc.floor(ph)
        let env = 0.5 + 0.5 * calc.sin(t * 4 + si)
        yv += 0.55 * amp * env * calc.pow(calc.max(0, 1 - frac * 1.6), 2)
        // 梳齿顶部噪声
        yv += 0.12 * amp * rv(k * 7 + si * 1000 + 3)
      }
      // 基线噪声
      yv += 8 * rv(k * 3 + si * 100 + 1)
      pts.push(P(X(t), base - yv))
    }
    draw.line(..pts, stroke: 1.3pt + black)
  }
  // 蓝色斜虚线（同步分子主峰随条件位移）
  draw.line(P(X(2.38), 1050), P(X(2.78), 520), stroke: (paint: guide, thickness: 1.3pt, dash: "dashed"))

  // ============ 左上角插图：能级 vs 电场 ============
  let ix0 = 118
  let ix1 = 630
  let iy0 = 42
  let iy1 = 455
  draw.rect(P(ix0, iy0), P(ix1, iy1), fill: white, stroke: 0.9pt + black)
  // 插图坐标：x 0..150 kV/cm，y -1.55..1.2 cm^-1；右侧留出曲线标签区
  let ax0 = ix0 + 80
  let ax1 = ix1 - 108
  let ayb = iy1 - 72
  let ayt = iy0 + 28
  let IX(v) = ax0 + v / 155 * (ax1 - ax0)
  let IY(v) = ayb - (v + 1.55) / 2.75 * (ayb - ayt)
  // 坐标轴
  draw.line(P(ax0, ayt), P(ax0, ayb), stroke: 0.8pt + black)
  draw.line(P(ax0, ayb), P(ax1 + 8, ayb), stroke: 0.8pt + black)
  // 横轴刻度与标签
  for v in (0, 50, 100, 150) {
    draw.line(P(IX(v), ayb), P(IX(v), ayb + 8), stroke: 0.8pt + black)
    draw.content(P(IX(v), ayb + 15), anchor: "north", text(size: 6.2pt)[#v])
  }
  draw.content(P((ax0 + ax1) / 2, iy1 - 25), anchor: "center", text(size: 7pt)[电场（kV/cm）])
  // 纵轴刻度与标签
  for v in (-1.5, -1, -0.5, 0, 0.5, 1) {
    draw.line(P(ax0, IY(v)), P(ax0 - 8, IY(v)), stroke: 0.8pt + black)
    let lab = if v == -1.5 [−1.5] else if v == -1 [−1] else if v == -0.5 [−0.5] else if v == 0 [0] else if v == 0.5 [0.5] else [1]
    draw.content(P(ax0 - 13, IY(v)), anchor: "east", text(size: 6.2pt)[#lab])
  }
  draw.content(P(ix0 + 20, (ayt + ayb) / 2), rotate(-90deg, reflow: true, text(size: 7pt)[能量（cm#super[−1]）]))

  // 三条能级曲线：MΩ = -1（上斜），M = 0（近水平微降），MΩ = 1（下斜）
  let c1 = ()
  let c0 = ()
  let cm1 = ()
  for k in range(0, 61) {
    let e = k * 2.5
    let x = IX(e)
    c1.push(P(x, IY(0.0065 * e)))
    c0.push(P(x, IY(-0.0019 * e)))
    cm1.push(P(x, IY(-0.0098 * e)))
  }
  draw.line(..c1, stroke: 1.3pt + black)
  draw.line(..c0, stroke: 1.3pt + black)
  draw.line(..cm1, stroke: 1.3pt + black)
  // 数据点：实心圆点与实心方块分别表示两个宇称分量的测量值
  for k in range(0, 9) {
    let e = 10 + k * 17
    draw.circle(P(IX(e), IY(0.0065 * e)), radius: 3.6 * u, fill: black, stroke: none)
    draw.circle(P(IX(e), IY(-0.0019 * e)), radius: 3.6 * u, fill: black, stroke: none)
    draw.circle(P(IX(e), IY(-0.0098 * e)), radius: 3.6 * u, fill: black, stroke: none)
    if k < 6 {
      let yv = IY(0.0065 * e)
      draw.rect(P(IX(e) - 4 * u, yv - 4 * u), P(IX(e) + 4 * u, yv + 4 * u), fill: black, stroke: none)
    }
  }
  // 曲线标签统一放在图框右侧空白区，避免压线和互相重叠
  draw.content(P(ax1 + 12, IY(0.72)), anchor: "west", text(size: 6.5pt)[MΩ=−1])
  draw.content(P(ax1 + 12, IY(-0.22)), anchor: "west", text(size: 6.5pt)[M=0])
  draw.content(P(ax1 + 12, IY(-1.15)), anchor: "west", text(size: 6.5pt)[MΩ=1])
  // 图例放在左下空白区
  draw.circle(P(ax0 + 14, ayb - 42), radius: 3.6 * u, fill: black, stroke: none)
  draw.content(P(ax0 + 24, ayb - 42), anchor: "west", text(size: 6.4pt)[− 宇称分量])
  draw.rect(P(ax0 + 10 * u, ayb - 66 * u), P(ax0 + 18 * u, ayb - 58 * u), fill: black, stroke: none)
  draw.content(P(ax0 + 24, ayb - 62), anchor: "west", text(size: 6.4pt)[+ 宇称分量])
})
