// =====================================================================
// 图 31.0  向量数据类型在第二个处理器上的 low / high 区间
// 原图：pipeline_typst/parallelprogramming/figures/veclayout.png（4872×1725 px）
// 左侧竖列为 8 个元素（0–7）；第二处理器负责 3–5，即 low=3、high=6。
// =====================================================================
#import "../figkit.typ": *

#let W = 10
#let u = W / 1000
#let H = 354 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 354), fill: white, stroke: none)

  // 8 格竖列
  for i in range(8) {
    let y = 6 + i * 43
    rc(P(96, y), P(137, y + 43), fill: white, stroke: 0.9pt + ink)
    // 交替轻微错位，近似原图手写编号
    let lx = if calc.rem(i, 2) == 0 { 55 } else { 80 }
    tx(P(lx, y + 21), str(i), size: 25pt)
  }

  // 3 与 6 的分界粗线
  ln(P(35, 132), P(180, 132), thick: 4pt)
  ln(P(35, 305), P(180, 305), thick: 4pt)

  // 右侧说明与箭头
  tx(P(225, 68), "On 2nd processor:", size: 25pt, anchor: "west")
  ln(P(420, 125), P(225, 125), thick: 0.9pt, arrow: true, scale: 0.55)
  tx(P(560, 130), "low = 3", size: 25pt, anchor: "west")
  ln(P(420, 295), P(225, 295), thick: 0.9pt, arrow: true, scale: 0.55)
  tx(P(560, 315), "high = 6", size: 25pt, anchor: "west")
})
