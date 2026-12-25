// =====================================================================
// 图 7.4 —— 频率响应/共振曲线的双阶梯（两级跃升）与两条参考虚线
// 原图：pipeline_typst/understandingacoustics/figures/fig_7_4.png（857×514 px）
// 绘图区为对数频率横轴（四边均有主/次刻度线，原图未标数字）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 857
#let Hp = 514
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(25)
#let frame = luma(120)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 外框
  draw.rect(P(10, 12), P(852, 496), stroke: 0.7pt + frame, fill: none)
  // 横轴对数刻度（主刻度 + 次刻度，上下两边）
  let majors = (55, 365, 690)
  for m in majors {
    for edge in (12, 496) {
      draw.line(P(m, edge), P(m, edge + (if edge == 12 { 22 } else { -22 })), stroke: 0.7pt + frame)
    }
  }
  // 次刻度：按对数间距铺开（示意）
  let minors = (
    35, 47, 66, 78, 90, 118, 142, 176, 208, 244, 276, 310, 342, 372, 388, 404, 426, 452, 480, 512, 548, 586, 628, 676, 700, 740, 792, 826,
  )
  for m in minors {
    for edge in (12, 496) {
      draw.line(P(m, edge), P(m, edge + (if edge == 12 { 13 } else { -13 })), stroke: 0.5pt + frame)
    }
  }
  // 纵轴刻度（左右两侧，等间隔小刻度）
  for i in range(0, 7) {
    let y = 44 + i * 68
    draw.line(P(10, y), P(30, y), stroke: 0.5pt + frame)
    draw.line(P(852, y), P(832, y), stroke: 0.5pt + frame)
  }

  // 三条水平虚线（低平台、中平台、高平台）
  draw.line(P(10, 390), P(852, 390), stroke: (paint: ink, thickness: 0.9pt, dash: (7pt, 5pt)))
  draw.line(P(396, 205), P(852, 205), stroke: (paint: ink, thickness: 0.9pt, dash: (7pt, 5pt)))
  draw.line(P(590, 76), P(852, 76), stroke: (paint: ink, thickness: 0.9pt, dash: (7pt, 5pt)))

  // 实线：两级平滑跃升
  let f(x) = {
    // 第一级：中心 300，幅度 185，宽度 ~50
    let s1 = 1 / (1 + calc.exp(-(x - 300) / 32))
    // 第二级：中心 560，幅度 129，宽度 ~45
    let s2 = 1 / (1 + calc.exp(-(x - 560) / 38))
    390 - 185 * s1 - 129 * s2
  }
  let M = 320
  for i in range(0, M) {
    let a = 10 + (842 - 10) * i / M
    let b = 10 + (842 - 10) * (i + 1) / M
    let ya = f(a)
    let yb = f(b)
    // 高平台右侧改为虚线（原图最右一段为虚线）
    if a < 668 {
      draw.line(P(a, ya), P(b, yb), stroke: 1.8pt + ink)
    }
  }
  // 高平台右侧虚线延伸（从曲线末端到右边界）
  draw.line(P(640, 77), P(852, 77), stroke: (paint: ink, thickness: 1.8pt, dash: (6pt, 4pt)))
})
