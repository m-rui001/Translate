// =====================================================================
// 图 6.5  从进程 0 向所有其他进程发送带步长的数据
// 原图：pipeline_typst/parallelprogramming/figures/stridesend.png（1965×501 px）
// 顶部为进程 0 的发送缓冲区（带步长的元素分布）；下方 P0/P1/P2 接收对应列，
// 彩色格子表示各进程收到的数据元素。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1568
#let H = 400 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let blue = rgb("#a8c8ea")
#let pink = rgb("#f0a8e0")
#let green = rgb("#a8e8a0")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1568, 400), fill: white, stroke: none)

  // 顶部发送缓冲区
  let labels = ("0", "1", "2", "", "p-1", "p", "p+1", "", "", "2p", "2p+1", "", "", "", "", "", "", "", "", "", "", "")
  let fills = (blue, pink, green, white, white, blue, pink, green, white, blue, pink, white, white, white, white, white, white, white, white, white, white, white)
  let cw = 70
  for (i, s) in labels.enumerate() {
    rc(P(4 + i * cw, 8), P(4 + (i + 1) * cw, 66), fill: fills.at(i), stroke: 1.2pt + ink)
    tx(P(4 + i * cw + cw / 2, 37), s, size: 8.5pt)
  }

  // 底部三个接收进程框
  let boxes = ((8, 360, blue, [$P_0$], "0"), (448, 800, pink, [$P_1$], "1"), (888, 1240, green, [$P_2$], "2"))
  for (x0, x1, col, lab, id) in boxes {
    rc(P(x0, 285), P(x1, 337), fill: col, stroke: 1.4pt + ink)
    // 框内三格分隔
    for k in (1, 2) {
      ln(P(x0 + (x1 - x0) * k / 3, 285), P(x0 + (x1 - x0) * k / 3, 337), thick: 1.2pt)
    }
    tx(P((x0 + x1) / 2, 375), lab, size: 16pt)
  }
  tx(P(1535, 360), [$P_(p-1)$], size: 16pt)

  // 数据流箭头（粗线从顶部格子指向接收框）
  // P0：来自 0,1,2
  ln(P(39, 70), P(39, 280), thick: 2pt, arrow: true, scale: 0.7)
  blob((P(109, 70), P(150, 170), P(110, 250), P(70, 282)), thick: 2pt, closed: false, arrow: true, samples: 8)
  blob((P(179, 70), P(220, 170), P(180, 250), P(130, 282)), thick: 2pt, closed: false, arrow: true, samples: 8)
  // P1：来自 p-1,p,p+1
  blob((P(318, 70), P(330, 180), P(290, 250), P(275, 282)), thick: 2pt, closed: false, arrow: true, samples: 8)
  blob((P(388, 70), P(400, 180), P(360, 250), P(360, 282)), thick: 2pt, closed: false, arrow: true, samples: 8)
  blob((P(458, 70), P(500, 180), P(470, 250), P(450, 282)), thick: 2pt, closed: false, arrow: true, samples: 8)
  // P2：来自 2p,2p+1，以及来自 p+1 的虚线
  ln(P(668, 70), P(950, 280), thick: 2pt, arrow: true, scale: 0.7)
  ln(P(738, 70), P(1030, 280), thick: 2pt, arrow: true, scale: 0.7)
  blob((P(528, 70), P(900, 200), P(1000, 260), P(1050, 282)), thick: 1.8pt, closed: false, arrow: true, samples: 8)
  // 长箭头指向最右 P_{p-1}
  ln(P(800, 340), P(1440, 330), thick: 1.6pt, arrow: true, scale: 0.7)
})
