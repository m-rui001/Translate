// =====================================================================
// 图 42.11  递归归约（stride 折半的树形归约）
// 原图：pipeline_typst/parallelprogramming/figures/reduct1.png（902×771 px）
// 8 个元素先在 stride=1 配对，再 stride=2、stride=4 逐级折半，最终归约到 0。
// 粉红 = 本轮活跃；浅蓝 = 非活跃。
// =====================================================================
#import "../figkit.typ": *

#let W = 11
#let u = W / 902
#let H = 771 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let pink = rgb("#f8cecc")
#let lblue = rgb("#cfe2f3")
#let edge = rgb("#9aa6b2")

// 一行 8 个元素格，active 为活跃下标集合
#let row(y, active) = {
  for i in range(8) {
    let x = 130 + i * 77
    rc(P(x, y), P(x + 77, y + 65), fill: if i in active { pink } else { lblue }, stroke: 1pt + edge)
    tx(P(x + 38, y + 32), str(i), size: 10pt)
  }
}

// 单个元素格
#let single(x, y, label, fill: lblue) = {
  rc(P(x, y), P(x + 77, y + 65), fill: fill, stroke: 1pt + edge)
  tx(P(x + 38, y + 32), label, size: 10pt)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(902, 771), fill: white, stroke: none)

  // 三级数据行与最终单元素
  row(10, (0, 2, 4, 6))
  row(250, (0, 4))
  row(490, (0,))
  single(130, 665, "0")

  // stride 标注
  tx(P(90, 122), "stride = 1", size: 10pt, anchor: "east")
  tx(P(90, 362), "stride = 2", size: 10pt, anchor: "east")
  tx(P(90, 602), "stride = 4", size: 10pt, anchor: "east")

  // stride=1 归约箭头（4 对）
  for t in (0, 2, 4, 6) {
    let xt = 130 + t * 77 + 38
    ln(P(xt, 75), P(xt, 246), thick: 1.2pt, arrow: true, scale: 0.6)
    ln(P(xt + 77, 75), P(xt, 248), thick: 1.2pt, arrow: true, scale: 0.6)
  }
  // stride=2 归约箭头（2 对）
  for t in (0, 4) {
    let xt = 130 + t * 77 + 38
    ln(P(xt, 315), P(xt, 486), thick: 1.2pt, arrow: true, scale: 0.6)
    ln(P(xt + 154, 315), P(xt, 488), thick: 1.2pt, arrow: true, scale: 0.6)
  }
  // stride=4 归约箭头
  ln(P(168, 555), P(168, 661), thick: 1.2pt, arrow: true, scale: 0.6)
  ln(P(130 + 4 * 77 + 38, 555), P(168, 663), thick: 1.2pt, arrow: true, scale: 0.6)

  // 图例：active / inactive
  rc(P(790, 10), P(835, 62), fill: pink, stroke: 1pt + edge)
  tx(P(812, 36), "活跃", size: 9pt)
  rc(P(790, 78), P(835, 130), fill: lblue, stroke: 1pt + edge)
  tx(P(812, 104), "非活跃", size: 9pt)
})
