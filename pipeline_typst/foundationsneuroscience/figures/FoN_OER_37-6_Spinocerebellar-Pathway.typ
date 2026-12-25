// ============================================================
//  图：脊髓小脑通路（FoN_OER_37-6_Spinocerebellar-Pathway，1281x~550）
//  脊髓小脑束与脑小脑脚传入：①背侧脊髓小脑束/小脑下脚 -> 蚓部 -> 顶核 ->
//  前庭与网状核；②腹侧脊髓小脑束/小脑上脚与中间区 -> 间位核 -> 红核与丘脑。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.0pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 传入括号（V 形标签）
#let inlet(x, y, text1, text2, text3) = {
  T(P(x, y - 150), text1, size: 8pt)
  T(P(x, y - 122), text2, size: 8pt)
  T(P(x, y - 94), text3, size: 8pt)
  draw.line(P(x - 30, y - 80), P(x, y - 20), stroke: 1.8pt + black)
  draw.line(P(x + 30, y - 80), P(x, y - 20), stroke: 1.8pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  // 中线虚线
  for i in range(13) {
    draw.line(P(30 + i * 75, 250), P(70 + i * 75, 250), stroke: 1.4pt + rgb("#999999"))
  }
  T(P(30, 285), [中线], size: 7.5pt, anchor: "start")

  // 中央脊髓框
  draw.rect(P(220, 120), P(380, 360), fill: white, stroke: 1.8pt + black)
  T(P(70, 200), [脊髓], size: 8pt, anchor: "start")

  // 四个传入
  inlet(160, 80, [经背侧], [脊髓小脑], [束])
  inlet(330, 80, [经下], [小脑], [脚])
  inlet(160, 420, [经腹侧], [脊髓小脑], [束])
  inlet(330, 420, [经上], [小脑], [脚])

  // 分支
  ARR(P(390, 200), P(470, 150), stroke: 1.8pt + black, scale: 0.42)
  T(P(520, 160), [蚓部], size: 8pt)
  ARR(P(600, 150), P(650, 150), stroke: 1.8pt + black, scale: 0.42)
  T(P(720, 140), [顶核], size: 8pt)
  T(P(720, 168), [核团], size: 8pt)
  ARR(P(720, 200), P(800, 200), stroke: 1.8pt + black, scale: 0.42)
  // 小脑下脚标签
  T(P(860, 50), [经下], size: 8pt)
  T(P(860, 78), [小脑], size: 8pt)
  T(P(860, 106), [脚], size: 8pt)
  draw.line(P(820, 135), P(810, 200), stroke: 1.8pt + black)
  draw.line(P(920, 135), P(880, 200), stroke: 1.8pt + black)
  T(P(1010, 200), [前庭与], size: 8pt, anchor: "start")
  T(P(1010, 228), [网状核团], size: 8pt, anchor: "start")

  ARR(P(390, 280), P(470, 280), stroke: 1.8pt + black, scale: 0.42)
  T(P(540, 265), [中间], size: 8pt)
  T(P(540, 293), [区], size: 8pt)
  ARR(P(620, 280), P(670, 280), stroke: 1.8pt + black, scale: 0.42)
  T(P(740, 265), [间位], size: 8pt)
  T(P(740, 293), [核团], size: 8pt)
  // 转到下方：经小脑上脚 -> 红核与丘脑
  draw.line(P(790, 300), P(790, 360), P(820, 360), stroke: 1.8pt + black)
  T(P(860, 360), [红核], size: 8pt, anchor: "start")
  T(P(860, 388), [和丘脑], size: 8pt, anchor: "start")
  // 小脑上脚标签
  T(P(700, 450), [经上], size: 8pt)
  T(P(700, 478), [小脑], size: 8pt)
  T(P(700, 506), [脚], size: 8pt)
  draw.line(P(700, 440), P(790, 410), stroke: 1.8pt + black)
  draw.line(P(800, 440), P(800, 410), stroke: 1.8pt + black)
})
