// =====================================================================
// 图 5.1 —— 区分完好与损坏制动盘时不确定性度量的必要性：
// A、C 分别为完好与明显破损的制动盘示例；B 为无法明确归类的示例
// （瑕疵可能只是头发或阴影）。三列、每列上下两张照片。
// 原图：figures/fig_5_1.png（932×599 px）
// 说明：原图为灰阶照片，以同心金属环、暗色摩擦面与轮毂的矢量示意近似；
// 布局（A/B/C 三框、上下两图）与比例与原图一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 932
#let H = 599
#let u = 15.0 / W
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 单个制动盘示意：cx,cy 中心，r 外半径，dirt 污渍/划痕强度 0–1
#let disc(cx, cy, r, tone: 0, dirt: 0) = {
  let k = r / 110
  // 背景金属板/台面
  draw.rect(P(cx - r - 14 * k, cy - r - 14 * k), P(cx + r + 14 * k, cy + r + 14 * k), fill: rgb("#d9d9d9"), stroke: none)
  // 外圈金属环（多层灰阶模拟金属反光）
  for i in range(0, 10) {
    let rr = r * (1 - i * 0.035)
    let g = 178 - i * 9 + int(tone * 4)
    draw.circle(P(cx, cy), radius: rr * u, fill: luma(g), stroke: none)
  }
  // 法兰与内环
  draw.circle(P(cx, cy), radius: r * 0.66 * u, fill: luma(60), stroke: 0.6pt + luma(35))
  draw.circle(P(cx, cy), radius: r * 0.60 * u, fill: luma(82), stroke: none)
  draw.circle(P(cx, cy), radius: r * 0.56 * u, fill: luma(48), stroke: none)
  // 摩擦面暗环
  draw.circle(P(cx, cy), radius: r * 0.44 * u, fill: luma(38), stroke: 0.5pt + luma(25))
  // 轮毂凸台
  draw.circle(P(cx, cy), radius: r * 0.29 * u, fill: luma(150), stroke: 0.8pt + luma(70))
  draw.circle(P(cx, cy), radius: r * 0.22 * u, fill: luma(120), stroke: 1.2pt + luma(60))
  draw.circle(P(cx, cy), radius: r * 0.17 * u, fill: luma(190), stroke: 0.6pt + luma(90))
  // 高光弧
  draw.circle(P(cx - r * 0.34, cy - r * 0.42), radius: (r * 0.15 * u, r * 0.05 * u), fill: luma(214), stroke: none)
  // 污渍/划痕（模拟 B 列头发状瑕疵与 C 列破损）
  if dirt > 0 {
    for i in range(0, 9) {
      let a = 40 + i * 37
      let rr = r * (0.35 + 0.035 * i)
      let xx = cx + rr * calc.cos(a * 1deg)
      let yy = cy + rr * calc.sin(a * 1deg)
      draw.line(P(xx, yy), P(xx + 18 * k * dirt, yy + 9 * k * dirt), stroke: 0.6pt + luma(150), )
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三列外框
  let frames = ((14, 4, 282, 594), (300, 4, 566, 594), (600, 4, 916, 594))
  for (i, f) in frames.enumerate() {
    draw.rect(P(f.at(0), f.at(1)), P(f.at(2), f.at(3)), stroke: 0.9pt + luma(30))
    // 列标题 A/B/C
    let cx = (f.at(0) + f.at(2)) / 2
    draw.content(P(cx, 48), anchor: "center", text(font: "Arial", size: 26pt, fill: luma(20))[#("A", "B", "C").at(i)])
  }
  // 上排三张制动盘照片
  disc(148, 190, 108, tone: 0, dirt: 0)
  disc(432, 190, 108, tone: 1, dirt: 0.7)
  disc(758, 192, 108, tone: 0, dirt: 0)
  // 下排三张制动盘照片
  disc(148, 440, 108, tone: 0, dirt: 0)
  disc(432, 440, 108, tone: 1, dirt: 0.9)
  disc(758, 442, 108, tone: 0, dirt: 0.2)

  // B 列上方可见的细丝状瑕疵（模拟头发/阴影）
  draw.line(P(420, 292), P(452, 306), P(466, 286), stroke: 1.2pt + luma(95))
  // C 列下方破损（缺口与裂纹）
  draw.line(P(690, 520), P(708, 530), P(716, 520), P(700, 510), close: true, fill: luma(70), stroke: 0.5pt + luma(40))
  draw.line(P(708, 530), P(736, 540), stroke: 1.6pt + luma(55))
  draw.line(P(736, 540), P(760, 534), stroke: 1.2pt + luma(65))
  draw.line(P(676, 506), P(686, 500), P(692, 512), close: true, fill: luma(90), stroke: 0.4pt + luma(50))
})
