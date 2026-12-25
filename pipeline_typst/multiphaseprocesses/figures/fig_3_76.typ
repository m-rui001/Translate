// =====================================================================
// 图 3.76 —— 含油体积分数坐标轴局部（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_76.png（655×126 px）
//
// 原图为某图下缘的横轴片段：
//   * 横轴 y=29（x 45→650，自纵轴起），主刻度 0/20/40/60/80/100 vol%（间距约 117.4 px），
//     次刻度间隔 5 vol%（约 23.5 px），刻度朝上；
//   * 左侧短纵轴 x=45，带 4 条向左短刻度；
//   * x=391.5 处一条竖直虚线（65 vol% 参考线），自图顶贯穿至轴下注记处；
//   * 右端双线圆角边框（x=633 与 x=645 两条竖线在底部圆角收拢）；
//   * 轴下刻度数字 0~100 与粗体轴标题 "Volume fraction oil φ_d [体积%]"。
//
// 坐标沿用原图像素（左上为原点，y 向下），由 P(x, y) 换算到画布坐标（cm）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：655 : 126，宽 14 cm
#let u = 14 / 655
#set page(width: 14cm, height: 126 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.94pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 原图像素长度 → Typst 长度
#let L(px) = px * u * 1cm

#let c-ink = rgb("#231F20")

// 轴线样式
#let sw-axis = stroke(paint: c-ink, thickness: L(2.4))
#let sw-tick = stroke(paint: c-ink, thickness: L(2))

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整张原图范围，固定画布边界
  draw.rect(P(0, 0), P(655, 126), fill: white, stroke: none)

  // --- 坐标轴：底部横轴 + 左侧短纵轴 ---
  draw.line(P(45, 29), P(650, 29), stroke: sw-axis)
  draw.line(P(45, 0), P(45, 29), stroke: sw-axis)

  // --- 横轴刻度（朝上）：主刻度 19 px、次刻度 9 px ---
  //   0 vol% 位于 x=45，每 20 vol% 间隔 117.4 px
  for k in range(0, 26) {
    let x = 45 + k * 23.48 // 每小格 4 vol%（20 vol% 分 5 格）
    let is-major = calc.rem(k, 5) == 0
    let len = if is-major { 18 } else { 8 }
    draw.line(P(x, 29), P(x, 29 - len), stroke: sw-tick)
  }

  // --- 纵轴左向刻度（4 条短刻度） ---
  for y in (6, 13, 20, 27) {
    draw.line(P(45, y), P(37, y), stroke: sw-tick)
  }

  // --- 65 vol% 竖直虚线（自图顶至注记上方） ---
  {
    let x = 391.5
    let y = 0
    while y < 104 {
      draw.line(P(x, y), P(x, calc.min(y + 9, 104)), stroke: stroke(paint: c-ink, thickness: L(2)))
      y += 15
    }
  }

  // --- 右端双线圆角边框：两条竖线在底部向右弯折 ---
  {
    // 内侧线 x=633，外侧线 x=645；底部以小圆角收拢到 y=29 附近
    draw.line(P(633, 0), P(633, 17), stroke: sw-axis)
    draw.line(P(645, 0), P(645, 17), stroke: sw-axis)
    // 内侧圆角
    let p1 = ()
    for k in range(0, 6) {
      let a = 180deg - k / 5 * 90deg
      p1.push(P(641 + 8 * calc.cos(a), 17 + 8 * calc.sin(a)))
    }
    draw.line(..p1, stroke: sw-axis)
    // 外侧圆角
    let p2 = ()
    for k in range(0, 6) {
      let a = 180deg - k / 5 * 90deg
      p2.push(P(653 + 8 * calc.cos(a), 17 + 8 * calc.sin(a)))
    }
    draw.line(..p2, stroke: sw-axis)
  }

  // --- 刻度数字（轴上 0 与横轴读数） ---
  // 纵轴零刻度（位于左侧纵轴旁，y≈31.5）
  draw.content(P(19, 31.5), anchor: "center", text(size: L(21), fill: c-ink)[0])
  // 横轴起点零刻度（位于左下角，与横轴数字同一行）
  draw.content(P(31, 62.5), anchor: "center", text(size: L(21), fill: c-ink)[0])
  for (x, t) in ((163, "20"), (280, "40"), (400, "60"), (517, "80"), (624, "100")) {
    draw.content(P(x, 62.5), anchor: "center", text(size: L(21), fill: c-ink, t))
  }

  // --- 横轴标题：Volume fraction oil φ_d [体积%]（粗体，φ 斜体带下标 d） ---
  draw.content(
    P(333, 100),
    anchor: "center",
    text(weight: "bold", size: L(25), fill: c-ink)[Volume fraction oil #text(font: "Times New Roman", style: "italic")[φ]#text(font: "Times New Roman", style: "italic", size: L(16), baseline: -0.22em)[d] [体积%]],
  )
})
