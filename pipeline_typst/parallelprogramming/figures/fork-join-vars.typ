// =====================================================================
// 图 17.4  线程中变量的局部性
// 原图：pipeline_typst/parallelprogramming/figures/fork-join-vars.png（5782×1632 px）
// 代码声明 int i、float x 在并行区外；各线程各自持有 x 的私有副本（灰色条），
// i 为共享变量（底部灰色条）。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1000
#let H = 282 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.42pt, lang: "en")

#let red = rgb("#c00000")
#let blue = rgb("#1f4fbf")
#let gray = rgb("#c9c9c9")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 282), fill: white, stroke: none)

  // 顶部代码框与基线
  rc(P(95, 2), P(175, 32), fill: gray, stroke: 0.66pt + ink)
  tx(P(135, 17), "int i", size: 7.18pt)
  rc(P(205, 2), P(305, 32), fill: gray, stroke: 0.66pt + ink)
  tx(P(255, 17), "float x", size: 7.18pt)
  ln(P(0, 45), P(740, 45), thick: 0.77pt)
  ln(P(176, 32), P(176, 75), thick: 0.66pt)
  ln(P(305, 32), P(306, 75), thick: 0.66pt)
  tx(P(22, 60), "code:", size: 7.73pt)

  // 主线程红线
  ln(P(0, 152), P(990, 152), thick: 2.21pt, fill: red, arrow: true, scale: 0.7)

  // 并行区上下边界：上方红线、下方蓝线
  poly((P(180, 152), P(215, 130), P(690, 130), P(740, 152)), thick: 2.21pt, fill: red)
  poly((P(180, 152), P(215, 172), P(690, 172), P(740, 152)), thick: 2.21pt, fill: blue)

  // 两个线程的私有 x 副本
  rc(P(190, 82), P(680, 120), fill: gray, stroke: none)
  tx(P(215, 100), "x", size: 7.73pt)
  tx(P(430, 62), "i=3", size: 7.73pt)
  tx(P(530, 72), "x=1.1", size: 7.73pt)
  ln(P(545, 82), P(545, 96), thick: 0.66pt, arrow: true, scale: 0.5)
  tx(P(560, 100), "1.1-----", size: 7.73pt, anchor: "west")

  rc(P(190, 132), P(680, 170), fill: gray, stroke: none)
  tx(P(215, 150), "x", size: 7.73pt)
  tx(P(370, 122), "i=2", size: 7.73pt)
  tx(P(450, 128), "x=0.2", size: 7.73pt)
  ln(P(520, 132), P(520, 148), thick: 0.66pt, arrow: true, scale: 0.5)
  tx(P(530, 152), "0.2---------", size: 7.73pt, anchor: "west")

  // 共享变量 i
  rc(P(100, 202), P(820, 246), fill: gray, stroke: none)
  tx(P(120, 224), "i", size: 7.73pt)
  tx(P(360, 224), "2--3----------", size: 7.73pt, anchor: "west")

  // 两条向下的粗箭头
  ln(P(330, 172), P(330, 198), thick: 2.21pt, arrow: true, scale: 0.7)
  ln(P(415, 172), P(415, 198), thick: 2.21pt, arrow: true, scale: 0.7)
})
