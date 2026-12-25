// =====================================================================
// 图 2.9 —— 低通环节的传递函数幅频特性 H(f)=Out/In（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_9.png（641×493 px）
//
// 横轴为对数频率（1.0E-03 ~ 1.0E+03），纵轴 0.0~1.0；实线为实际低通传递函数，
// 虚线为理想阶跃（在 1.0E+00 处由 1 跌到 0）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 641
#let H = 493
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.2pt)

// 十倍频程刻度位置（x 像素）与标签
#let decades = (
  (8, "1.0E-03"), (98, "1.0E-02"), (190, "1.0E-01"), (279, "1.0E+00"),
  (370, "1.0E+01"), (462, "1.0E+02"), (553, "1.0E+03"),
)

// 纵轴刻度的标签位置（y 像素，值）
#let yticks = ((18, "1.0"), (98, "0.8"), (178, "0.6"), (258, "0.4"), (338, "0.2"), (418, "0.0"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  // 纵轴（左边缘）
  draw.line(P(6, 2), P(6, 418), stroke: st)
  // 横轴（底部）
  draw.line(P(6, 418), P(W - 2, 418), stroke: st)

  // 十倍频程主刻度（向下短刻度）与标签
  for (x, lab) in decades {
    draw.line(P(x, 418), P(x, 430), stroke: st)
    draw.content(P(x, 452), text(size: 6.8pt, fill: ink, font: ("Arial",), lab), anchor: "center")
    // 每个十倍频程内的 2..9 小刻度（向上短刻度）
    for k in range(2, 10) {
      let xx = x + 91.5 * calc.log(k, base: 10)
      if xx < W - 4 {
        draw.line(P(xx, 418), P(xx, 411), stroke: stroke(paint: ink, thickness: 0.7pt))
      }
    }
  }

  // 纵轴刻度短横线与数值标签（标签按原图排在 x≈285 右侧）
  for (y, lab) in yticks {
    draw.line(P(6, y), P(16, y), stroke: st)
    draw.content(P(285, y), text(size: 8pt, fill: ink, font: ("Arial",), lab), anchor: "east")
  }

  // 纵轴标题（旋转 90°）
  draw.content(P(216, 220), text(size: 8.5pt, fill: ink, rotate(-90deg, reflow: true)[传递函数 H(f) = 输出/输入]), anchor: "center")

  // ---------- 曲线 ----------
  // 实线：低通传递函数（Logistic 形，中心约在 1.0E+00 左侧，y 由 1 平滑降到 0）
  let pts = ()
  for i in range(0, 321) {
    let x = 6 + (W - 10 - 6) * i / 320
    // y 为屏幕像素：y=18 对应 1.0，y=418 对应 0.0
    let h = 1 / (1 + calc.exp((x - 289) / 31))
    let y = 418 - 400 * h
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: stroke(paint: ink, thickness: 1.3pt))

  // 虚线：理想阶跃响应（y=1 到 x≈285，再竖直降到 0，沿 0 延伸到右端）
  draw.line(P(6, 18), P(285, 18), stroke: (paint: ink, thickness: 1.6pt, dash: "dashed"))
  draw.line(P(285, 18), P(285, 418), stroke: (paint: ink, thickness: 1.6pt, dash: "dashed"))
  draw.line(P(285, 418), P(W - 2, 418), stroke: (paint: ink, thickness: 1.6pt, dash: "dashed"))
})
