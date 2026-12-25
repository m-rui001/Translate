// =====================================================================
// 图 5.11 —— 连续低剂量率（LDR，点线）与分次高剂量率（HDR，实线）
// 照射的总剂量-存活曲线
// 原图：pipeline_typst/radiobiology/figures/fig_5.11.png（933×734 px）
// 纵轴 Cell survival (LOG 10)，横轴 Total dose (Gy)，E 水平线对应
// -10 对数杀伤；虚线给出不同分次数（#）与剂量率（Ḋ）下的曲线族。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 933
#set page(width: W * 1cm, height: 734 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(130, 45, 125)
#let c-blue = rgb(30, 100, 170)

// 映射：总剂量 0..100 Gy → x 135..910；对数值 0..-10 → y 80..550
#let gx(d) = 135 + d / 100 * 775
#let gy(v) = 80 - v / 10 * 470

#context canvas({
  draw.rect(P(0, 0), P(933, 734), fill: white, stroke: none)

  // ================= 图例（顶部） =================
  // 点线：连续 LDR
  for i in range(7) {
    draw.line(P(535 + i * 11, 22), P(541 + i * 11, 22), stroke: 1.8pt + c-blue)
  }
  draw.content(P(650, 22), text(size: 11pt)[连续低剂量率（LDR）点线], anchor: "mid-west")
  // 实线：分次 HDR
  draw.line(P(535, 78), P(600, 78), stroke: 2.2pt + c-purp)
  draw.content(P(650, 78), text(size: 11pt)[分次高剂量率（HDR）实线], anchor: "mid-west")
  // 符号说明
  draw.content(P(540, 133), text(size: 15pt)[\#], anchor: "center")
  draw.content(P(600, 133), text(size: 11pt)[分次数], anchor: "mid-west")
  draw.content(P(540, 188), text(size: 15pt)[Ḋ], anchor: "center")
  draw.content(P(600, 188), text(size: 11pt)[剂量率（Gy/h）], anchor: "mid-west")

  // ================= 坐标轴 =================
  draw.line(P(135, 160), P(135, 635), stroke: 2.4pt + black)
  draw.line(P(135, 628), P(930, 628), stroke: 2.4pt + black)
  for k in range(6) {
    let d = k * 20
    draw.line(P(gx(d), 628), P(gx(d), 640), stroke: 2pt + black)
    draw.content(P(gx(d), 685), rotate(90deg, reflow: true, text(size: 11pt)[#d]), anchor: "center")
  }
  // y 轴刻度
  for k in range(6) {
    let v = -k * 2
    let y = gy(v)
    draw.line(P(128, y), P(135, y), stroke: 2pt + black)
    draw.content(P(112, y), text(size: 11pt)[#v], anchor: "center")
  }
  draw.content(P(20, 360), rotate(-90deg, reflow: true, text(size: 13pt)[细胞存活（LOG 10）]), anchor: "center")
  draw.content(P(530, 725), text(size: 13pt)[总剂量 (Gy)], anchor: "center")

  // E = -10 水平线
  draw.line(P(135, gy(-10)), P(930, gy(-10)), stroke: 2.4pt + black)
  draw.content(P(165, gy(-9.6)), text(size: 13pt)[E], anchor: "center")

  // ================= 连续 LDR 点线（不同剂量率） =================
  // 由原点 (0,-0.2) 出发，到 (-10) 水平线的各剂量点
  for d_end in (31, 46, 65, 85, 100) {
    let pts = ()
    for i in range(41) {
      let t = i / 40
      let d = t * d_end
      // 轻微弯曲（LQ 二次项）
      let v = -0.2 - t * 9.8 - 0.0018 * d * d * (1 - t) * 4
      pts.push(P(gx(d), gy(v)))
    }
    draw.line(..pts, stroke: (paint: c-blue, thickness: 1.8pt, dash: "dotted"))
  }
  // 两条极浅斜率点线（大剂量率、平台）
  draw.line(P(gx(0), gy(-0.2)), P(gx(100), gy(-3.2)), stroke: (paint: c-blue, thickness: 1.8pt, dash: "dotted"))
  draw.line(P(gx(0), gy(-0.2)), P(gx(100), gy(-1.2)), stroke: (paint: c-blue, thickness: 1.8pt, dash: "dotted"))

  // ================= 分次 HDR 实线（不同分次数 #1 #2 #4 #8） =================
  // 各曲线的起始斜率相同（α），分次数越少弯曲越明显
  let curves = (
    (19, 0.05, 0.42),   // #1
    (24, 0.045, 0.30),  // #2
    (30, 0.04, 0.21),   // #4
    (38, 0.035, 0.145), // #8
    (52, 0.03, 0.095),  // 更细分次
  )
  for (d_end, a, b) in curves {
    let pts = ()
    for i in range(41) {
      let t = i / 40
      let d = t * d_end
      let v = -0.2 - a * d - b * d * d / d_end * 2.2
      pts.push(P(gx(d), gy(calc.max(v, -10.15))))
    }
    draw.line(..pts, stroke: 2.6pt + c-purp)
  }
  // 一条长的直实线（接近单次大剂量）
  draw.line(P(gx(0), gy(-0.2)), P(gx(100), gy(-10.0)), stroke: 2.6pt + c-purp)

  // ================= 标注文字 =================
  // 分次数标签
  draw.content(P(268, gy(-10) + 26), text(size: 13pt)[#1], anchor: "center")
  draw.content(P(388, gy(-10) + 26), text(size: 13pt)[#2], anchor: "center")
  draw.content(P(492, gy(-10) + 26), text(size: 13pt)[#4], anchor: "center")
  draw.content(P(596, gy(-10) + 26), text(size: 13pt)[#8], anchor: "center")
  // 剂量率标签
  draw.content(P(400, gy(-10) + 62), text(size: 13pt)[>60], anchor: "center")
  draw.content(P(548, gy(-10) + 62), text(size: 13pt)[8], anchor: "center")
  draw.content(P(652, gy(-10) + 62), text(size: 13pt)[4], anchor: "center")
  draw.content(P(752, gy(-10) + 62), text(size: 13pt)[2], anchor: "center")
  draw.content(P(828, gy(-10) + 62), text(size: 13pt)[1], anchor: "center")
  draw.content(P(878, gy(-10) + 62), text(size: 13pt)[0.5], anchor: "center")
  draw.content(P(920, gy(-10) + 62), text(size: 13pt)[0.25], anchor: "center")

  // Initial slope (α)
  draw.content(P(560, 305), text(size: 12pt)[初始斜率（α）], anchor: "center")
  draw.line(P(560, 320), P(520, 405), stroke: 1.8pt + black)
  draw.line(P(520, 405), P(530, 390), stroke: 1.8pt + black)
  draw.line(P(520, 405), P(532, 396), stroke: 1.8pt + black)

  // BED = E/α
  draw.content(P(870, 462), text(size: 12pt)[BED=E/α], anchor: "center")
  draw.line(P(875, 478), P(825, 525), stroke: 1.8pt + black)
  draw.line(P(825, 525), P(836, 508), stroke: 1.8pt + black)
  draw.line(P(825, 525), P(838, 514), stroke: 1.8pt + black)
})
