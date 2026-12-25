// =====================================================================
// 图 8.6 —— 圆活塞场谐波束图随吸收变化（z = 10 z₀）
// 原图：figures/fig_8.6.png（1048×1019 px，含顶部重复的图 8.5 与英文图注）
//   三幅指向性图：α₀z₀ = 1.0 / 0.1 / 0.01；
//   纵轴 Normalized Level [dB]（0–-60）；横轴 (5/11) k₀a tanθ（0–3）
//   每幅含 4 条不同线型曲线：n=1 实线、n=2 点划线、n=3 虚线、n=4 点线
// 已裁去顶部重复的图 8.5 与英文图注，仅保留三幅指向性图。
// 坐标沿用原图像素（左上原点，y 向下），y 方向平移 -558 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1135
#let H = 432
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素 → CeTZ 坐标（仅保留下部三幅图；右侧留白，左侧为纵轴标题留白）
#let P(x, y) = ((x + 35) * u, -(y - 558) * u)

// 下方三幅图：x∈[0,3] → px x0..x0+310；dB∈[-60,0] → px 900..610
#let PX(x0, deg) = x0 + 310 * deg / 3
#let PY(db) = 900 - (900 - 610) * (db + 60) / 60

// 指向性响应（近似）：各阶曲线带零陷与旁瓣，α₀z₀ 越小振荡越多
#let pat(k, t, a) = {
  // k=0..3 对应 n=1..4；a 为缩放参数
  let main = 60 * calc.exp(-calc.pow((t - 0.0) / (0.9 + 0.25 * a), 2)) * (1 - 0.06 * (k + 1) * t)
  let side = 18 * calc.exp(-calc.pow((t - 2.25) / 0.55, 2)) * calc.cos(5.5 * t + 1.2 * a + k)
  let notch = -28 * calc.exp(-calc.pow((t - (1.68 - 0.1 * a)) / 0.10, 2)) * (1 + 0.3 * a)
  -(main + side + notch) + (-60)
}

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let x0s = (55, 418, 780)
  let titles = ("α₀z₀ = 1.0", "α₀z₀ = 0.1", "α₀z₀ = 0.01")
  for (i, x0) in x0s.enumerate() {
    // 框：x0..x0+310，y 610..900
    draw.rect(P(x0, 610), P(x0 + 310, 900), stroke: 1.2pt)
    draw.content(P(x0 + 155, 585), text(size: 11pt)[#titles.at(i)], anchor: "center")
    // 横轴刻度 0,1,2,3
    for (lab, t) in (("0", 0), ("1", 1), ("2", 2), ("3", 3)) {
      draw.line(P(PX(x0, t), 900), P(PX(x0, t), 912), stroke: 1pt)
      draw.content(P(PX(x0, t), 930), text(size: 9.5pt)[#lab], anchor: "center")
    }
    draw.content(P(x0 + 155, 964), text(size: 10.5pt)[(5/11) k#sub[0]a tanθ], anchor: "center")
    // 纵轴刻度 0,-20,-40,-60
    if i == 0 {
      for (lab, db) in (("0", 0), ("-20", -20), ("-40", -40), ("-60", -60)) {
        draw.line(P(x0, PY(db)), P(x0 - 10, PY(db)), stroke: 1pt)
        draw.content(P(x0 - 15, PY(db)), text(size: 9.5pt)[#lab], anchor: "east")
      }
      draw.content(P(4, 755), rotate(-90deg, reflow: true, text(size: 11pt, weight: "bold")[归一化声级 [dB]]), anchor: "center")
    } else {
      for db in (0, -20, -40, -60) {
        draw.line(P(x0, PY(db)), P(x0 - 8, PY(db)), stroke: 1pt)
      }
    }
    // 4 条曲线：n=1 实线、n=2 点划线、n=3 虚线、n=4 点线
    let dashes = ((), (8pt, 3pt, 2pt, 3pt), (7pt, 4pt), (2pt, 4pt))
    for k in range(0, 4) {
      let pts = ()
      for j in range(0, 241) {
        let t = 3 * j / 240
        let db = pat(k, t, i * 0.5)
        pts.push((PX(x0, t), PY(calc.max(db, -60))))
      }
      let key = dashes.at(k)
      if key.len() > 0 {
        draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.1pt, dash: key))
      } else {
        draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt)
      }
    }
  }
})
