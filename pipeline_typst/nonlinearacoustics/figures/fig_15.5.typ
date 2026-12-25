// =====================================================================
// 图 15.5 —— 非线性声压脉冲波形（强声脉冲串及衰减尾）
// 原图：figures/fig_15.5.png（466×358 px）
//   纵轴 Pressure，横轴 Time（均无刻度）；虚线为零基线
//   三个尖峰脉冲，每个峰后接缓慢衰减的负压尾，形成锯齿状周期波
// 坐标沿用原图像素（左上原点，y 向下）；波形按分段函数采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 466
#let H = 358
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 波形：三个激波峰 + 指数衰减尾；基线 y=175
#let wave(t) = {
  let y = 0
  // 每个脉冲（中心 t0）：尖峰 + 慢衰减后压
  for t0 in (132, 232, 338) {
    if t >= t0 - 14 and t < t0 + 108 {
      let dt = t - t0
      // 峰前小负压，峰后慢衰减到 -1
      let pre = -0.35 * calc.exp(-calc.pow((dt + 8) / 12, 2))
      let peak = 2.55 * calc.exp(-calc.pow(dt / 5.5, 2))
      let tail = if dt > 0 { -1.15 * (1 - calc.exp(-dt / 18)) * calc.exp(-dt / 130) } else { 0 }
      y = y + pre + peak + tail
    }
  }
  // 起始与末尾平缓段/小凸起
  y = y - 0.08 * calc.sin(t / 18) * calc.exp(-calc.pow((t - 120) / 40, 2))
  y
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(18, 18), P(450, 300), stroke: 1.3pt)
  // 基线虚线
  draw.line(P(18, 175), P(450, 175), stroke: (paint: black, thickness: 1.2pt, dash: (8pt, 6pt)))
  // 波形
  let pts = ()
  for i in range(0, 401) {
    let t = 18 + 429 * i / 400
    pts.push((t, 175 - 44 * wave(t)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.5pt)

  // 轴标题
  draw.content(P(15, 160), rotate(-90deg, reflow: true, text(size: 12.5pt, weight: "bold")[声压]), anchor: "center")
  draw.content(P(235, 332), text(size: 12.5pt, weight: "bold")[时间], anchor: "center")
})
