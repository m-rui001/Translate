// =====================================================================
// 图 4.8 —— 初始锯齿波（x=0）与其在 x 处的演化波形
// 原图：figures/fig_4.8.png（877×319 px）
//   左：x=0 处的对称锯齿波，峰值 p₀、周期 ±T₀
//   右：传播距离 x = 3p₀c₀³T₀/(βp₀) 处的锯齿波，峰值 p_sh、周期 ±T
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 877
#let H = 319
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图：x = 0 =================
  // 坐标轴
  draw.line(P(18, 100), P(200, 100), stroke: 1.2pt)
  draw.line(P(200, 100), P(188, 94), stroke: 1.2pt)
  draw.line(P(200, 100), P(188, 106), stroke: 1.2pt)
  draw.line(P(112, 100), P(112, 12), stroke: 1.2pt)
  draw.line(P(112, 12), P(107, 25), stroke: 1.2pt)
  draw.line(P(112, 12), P(117, 25), stroke: 1.2pt)
  draw.content(P(112, 2), text(size: 11pt)[p], anchor: "south")
  draw.content(P(212, 110), text(size: 11pt)[t], anchor: "center")

  // 锯齿波：(-T0) 处竖直跃升 → 斜降过零 → T 处跃降
  draw.line(P(22, 100), P(22, 42), stroke: 1.8pt)
  draw.line(P(22, 42), P(176, 185), stroke: 1.8pt)
  draw.line(P(176, 185), P(176, 100), stroke: 1.8pt)
  // 峰值水平虚线 p₀
  draw.line(P(22, 42), P(108, 42), stroke: (paint: black, thickness: 1pt, dash: (6pt, 5pt)))
  draw.content(P(120, 55), text(size: 10.5pt)[p#sub[0]], anchor: "west")
  // 横轴标注 -T₀、T₀
  draw.content(P(22, 117), text(size: 10.5pt)[-T#sub[0]], anchor: "center")
  draw.content(P(176, 88), text(size: 10.5pt)[T#sub[0]], anchor: "center")
  // 下方标题
  draw.content(P(105, 285), text(size: 11pt)[x = 0], anchor: "center")

  // ================= 右图：x = 3p₀c₀³T₀/(βp₀) =================
  draw.line(P(405, 100), P(590, 100), stroke: 1.2pt)
  draw.line(P(590, 100), P(578, 94), stroke: 1.2pt)
  draw.line(P(590, 100), P(578, 106), stroke: 1.2pt)
  draw.line(P(500, 100), P(500, 12), stroke: 1.2pt)
  draw.line(P(500, 12), P(495, 25), stroke: 1.2pt)
  draw.line(P(500, 12), P(505, 25), stroke: 1.2pt)
  draw.content(P(500, 2), text(size: 11pt)[p], anchor: "south")
  draw.content(P(606, 110), text(size: 11pt)[τ], anchor: "center")

  // 演化锯齿波：(-T) 跃升到 p_sh → 缓斜降至负值 → T 处竖直跃升
  draw.line(P(410, 100), P(410, 68), stroke: 1.8pt)
  draw.line(P(410, 68), P(568, 153), stroke: 1.8pt)
  draw.line(P(568, 153), P(568, 100), stroke: 1.8pt)
  // p_sh 水平虚线
  draw.line(P(410, 68), P(496, 68), stroke: (paint: black, thickness: 1pt, dash: (6pt, 5pt)))
  draw.content(P(508, 78), text(size: 10.5pt)[p#sub[sh]], anchor: "west")
  // 标注 -T、T
  draw.content(P(407, 117), text(size: 10.5pt)[-T], anchor: "center")
  draw.content(P(570, 88), text(size: 10.5pt)[T], anchor: "center")
  // 公式
  draw.content(P(478, 282), text(size: 11pt)[x = #h(3pt) #math.frac([$3 p_0 c_0^3 T_0$], [$β p_0$])], anchor: "center")
})
