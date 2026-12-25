// =====================================================================
// 图 8.10 —— 书页扫描：张力膜实验说明与 Helmholtz 共振球（FIG. 16 a）插图
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_10.png（1117×612 px）
// 说明：保留原图全部英文正文、图号与球体剖面示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1117
#let Hp = 612
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.2pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 页眉残字
  draw.content(P(650, 8), text(size: 9pt)[2], anchor: "center")
  draw.content(P(760, 8), text(size: 9pt)[3], anchor: "center")

  // ================= 正文 =================
  let lh = 27
  // 顶部通栏两行
  draw.content(P(60, 30), [这种张紧膜非常适用于此类以及类似的], anchor: "west")
  draw.content(P(60, 30 + lh), [复合音分音实验。它们的一大优点是], anchor: "west")

  // 右侧栏正文
  let right-lines = (
    "不依赖人耳，但对较弱的简单音",
    "不够灵敏。其灵敏度远低于",
    "我引入的共振器。后者是空心玻璃",
    "或金属球，或两端开口的管，",
    "如图 16a 和 16b 所示。一个开口",
    "（a）边缘锐利，另一个（b）呈漏斗形，",
    "适于插入耳中。这个较小端我通常",
    "涂上熔化的封蜡，当蜡冷却到",
    "不烫手指时，",
  )
  for (i, line) in right-lines.enumerate() {
    draw.content(P(528, 88 + i * lh), [#line], anchor: "west")
  }

  // 底部通栏三行
  draw.content(P(24, 512), [趁尚软时将其压入我的耳孔。], anchor: "west")
  draw.content(P(24, 512 + lh), [封蜡于是贴合该开口内表面，], anchor: "west")
  draw.content(P(24, 512 + 2 * lh), [此后使用共振器时，它便贴合且气密。], anchor: "west")

  // ================= 插图：共振球 =================
  // 图号
  draw.content(P(270, 78), text(size: 8.5pt)[图 16 a], anchor: "center")
  // 球体（浅灰底 + 边缘阴影）
  draw.circle(P(270, 292), radius: 196 * u, stroke: 1.2pt + ink, fill: luma(190))
  // 用细密点模拟玻璃球阴影（外圈深、中心浅）
  for i in range(0, 140) {
    let a = 2 * calc.pi * i / 140 * 7
    let rr = 190 * (0.55 + 0.45 * calc.sin(i * 1.7))
    let px = 270 + rr * calc.cos(a)
    let py = 292 + rr * calc.sin(a)
    draw.circle(P(px, py), radius: 1.0 * u, fill: luma(120), stroke: none)
  }
  // 球面三个网格斑块（倾斜的弯曲网格）
  let patch(cx, cy, ang, rows, cols) = {
    let pts = ()
    // 每块用 4×5 小四边形近似弯曲的网格，随倾角旋转
    for r in range(0, rows) {
      for c in range(0, cols) {
        let x0 = cx + (c * 17) * calc.cos(ang) - (r * 13) * calc.sin(ang) + (c - cols / 2) * 0
        let y0 = cy + (c * 17) * calc.sin(ang) + (r * 13) * calc.cos(ang)
        // 弯曲：越靠外越弯
        let curve = (c - cols / 2) * 1.2
        let bx = cx + (c - cols / 2) * 17 * calc.cos(ang) - (r - rows / 2) * 13 * calc.sin(ang) + curve * (r - rows / 2) * 0.4
        let by = cy + (c - cols / 2) * 17 * calc.sin(ang) + (r - rows / 2) * 13 * calc.cos(ang) + curve * 1.4
        let sz = 16
        let pa = (
          P(bx, by),
          P(bx + sz * calc.cos(ang), by + sz * calc.sin(ang)),
          P(bx + sz * calc.cos(ang) + 12 * calc.sin(ang), by + sz * calc.sin(ang) - 12 * calc.cos(ang)),
          P(bx + 12 * calc.sin(ang), by - 12 * calc.cos(ang)),
        )
        draw.line(..pa, close: true, fill: luma(225), stroke: 0.7pt + ink)
      }
    }
  }
  patch(202, 232, -35deg, 5, 4)
  patch(330, 320, -45deg, 4, 4)
  // 左颈（直管）
  draw.line(P(28, 268), P(86, 268), stroke: 1.2pt + ink)
  draw.line(P(28, 326), P(86, 326), stroke: 1.2pt + ink)
  draw.line(P(28, 268), P(28, 274), stroke: 1.2pt + ink)
  draw.line(P(28, 326), P(28, 320), stroke: 1.2pt + ink)
  draw.line(P(28, 268), P(12, 274), stroke: 1.2pt + ink)
  draw.line(P(28, 326), P(12, 320), stroke: 1.2pt + ink)
  // 右颈（漏斗形）
  draw.line(P(466, 258), P(500, 270), stroke: 1.2pt + ink)
  draw.line(P(466, 326), P(500, 314), stroke: 1.2pt + ink)
  draw.line(P(500, 270), P(500, 314), stroke: 1.2pt + ink)
  draw.line(P(466, 258), P(466, 266), stroke: 1.2pt + ink)
  // a、b 标记
  draw.content(P(20, 302), text(size: 11pt)[a], anchor: "east")
  draw.content(P(512, 292), text(size: 11pt)[b], anchor: "west")
})
