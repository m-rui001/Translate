// 图 20.3：飞行时间（TOF）谱随实验条件的变化（多条堆叠谱线）及左上角宇称分量能级图
// 原图 1137×1553 px；横轴 Time Of Flight (ms) 0–4.0 ms，虚线标出 t=0 与各谱线主峰位置。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1137
#let H = 1553
#let w-cm = 14.5
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 主坐标框：时间 0…4.0 ms，谱线堆叠（y 像素 1510…60）
  let x0 = 92
  let x1 = 1110
  let ytop = 45
  let ybot = 1510
  let X(t) = x0 + t / 4.0 * (x1 - x0)
  draw.rect(P(x0, ytop), P(x1, ybot), stroke: 1.2pt + black)
  // 横轴刻度（每 0.5 ms）
  for k in range(0, 9) {
    let t = k * 0.5
    let xx = X(t)
    draw.line(P(xx, ybot), P(xx, ybot - 10), stroke: 1.0pt + black)
    draw.line(P(xx, ytop), P(xx, ytop + 8), stroke: 0.8pt + black)
    draw.content(P(xx, ybot + 44), text(size: 12pt, font: "Times New Roman")[#calc.round(t, digits: 1)])
  }
  draw.content(P(600, ybot + 122), text(size: 13pt, font: "Times New Roman")[飞行时间（ms）])

  // 竖直虚线：t=0 与主峰参考线（约 2.58 ms）
  draw.line(P(X(0.2), 560), P(X(0.2), ybot), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))

  // ---- 7 条堆叠谱线（自下而上基线分别在 y = 1330, 1230, 1120, 1010, 900, 790, 660） ----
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
  // 斜虚线（主峰随条件位移）
  draw.line(P(X(2.38), 1050), P(X(2.78), 520), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))

  // ============ 左上角插图：能级 vs 电场 ============
  let ix0 = 118
  let ix1 = 615
  let iy0 = 42
  let iy1 = 432
  draw.rect(P(ix0, iy0), P(ix1, iy1), fill: white, stroke: 0.9pt + black)
  // 插图坐标：x 0..150 kV/cm，y -1.5..1.2 cm^-1
  let IX(v) = ix0 + 60 + v / 155 * (ix1 - ix0 - 85)
  let IY(v) = iy1 - 42 - (v + 1.5) / 2.7 * (iy1 - iy0 - 80)
  // 刻度
  for v in (0, 50, 100, 150) {
    draw.line(P(IX(v), iy1 - 42), P(IX(v), iy1 - 34), stroke: 0.8pt + black)
    draw.content(P(IX(v), iy1 - 20), anchor: "north", text(size: 6pt)[#v])
  }
  for v in (-1.5, -1, -0.5, 0, 0.5, 1) {
    draw.line(P(ix0 + 60, IY(v)), P(ix0 + 68, IY(v)), stroke: 0.8pt + black)
    draw.content(P(ix0 + 54, IY(v) - 5), anchor: "north-east", text(size: 6pt)[#if v == 0 [0] else if v == -1 [−1] else if v == -1.5 [−1.5] else if v == -0.5 [−0.5] else if v == 0.5 [0.5] else [1]])
  }
  draw.content(P(ix0 + 13, (iy0 + iy1) / 2), text(size: 6pt, rotate(-90deg, reflow: true)[能量 (cm#super[−1])]))
  draw.content(P((ix0 + ix1) / 2, iy1 + 27), anchor: "north", text(size: 6.5pt)[电场 (kV/cm)])
  // 三条能级曲线：MΩ = -1（上斜），MΩ = 0（近水平微降），MΩ = 1（下斜）
  let c1 = ()
  let c0 = ()
  let cm1 = ()
  for k in range(0, 61) {
    let e = k * 2.5
    let x = IX(e)
    c1.push(P(x, IY(0.0095 * e)))
    c0.push(P(x, IY(-0.0019 * e - 0.000004 * e * e)))
    cm1.push(P(x, IY(-0.0105 * e)))
  }
  draw.line(..c1, stroke: 1.3pt + black)
  draw.line(..c0, stroke: 1.3pt + black)
  draw.line(..cm1, stroke: 1.3pt + black)
  // 数据点（实心方块=负宇称，实心圆=正宇称）
  for k in range(0, 9) {
    let e = 10 + k * 17
    draw.circle(P(IX(e), IY(0.0095 * e)), radius: 5 * u, fill: black, stroke: none)
    draw.circle(P(IX(e), IY(-0.0019 * e - 0.000004 * e * e)), radius: 5 * u, fill: black, stroke: none)
    draw.circle(P(IX(e), IY(-0.0105 * e)), radius: 5 * u, fill: black, stroke: none)
    // 负宇称分量用小方块（叠加在部分点上）
    if k < 5 {
      draw.rect(P(IX(e) - 3 * u, IY(0.0095 * e) - 3 * u), P(IX(e) + 3 * u, IY(0.0095 * e) + 3 * u), fill: black, stroke: none)
    }
  }
  // 曲线标注
  draw.content(P(IX(115), IY(1.0)), text(size: 6.5pt)[MΩ=−1])
  draw.content(P(IX(100), IY(-0.38)), text(size: 6.5pt)[M=0])
  draw.content(P(IX(120), IY(-1.35)), text(size: 6.5pt)[MΩ=1])
  // 图例
  draw.rect(P(IX(14), IY(-1.20)), P(IX(16), IY(-1.16)), fill: black, stroke: none)
  draw.content(P(IX(18), IY(-1.20)), text(size: 6pt)[− 宇称分量])
  draw.rect(P(IX(14), IY(-1.34)), P(IX(16), IY(-1.30)), fill: black, stroke: none)
  draw.content(P(IX(18), IY(-1.34)), text(size: 6pt)[+ 宇称分量])
})
