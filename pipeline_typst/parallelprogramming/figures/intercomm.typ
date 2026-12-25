// =====================================================================
// 图 7.2  跨通信器设置中的 rank 示意
// 原图：pipeline_typst/parallelprogramming/figures/intercomm.png（1544×546 px）
// 上下两个通信器组：组内 rank（1,2,3 与 3,2,1），
// 虚线竖线与弧线表示对应的跨组配对；右侧标注 rank in comm 与 0。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1544
#let H = 546 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1544, 546), fill: white, stroke: none)

  // 上组：rank 1,2,3（相对原图坐标）
  tx(P(140, 68), "1", size: 10pt)
  tx(P(330, 68), "2", size: 10pt)
  tx(P(520, 68), "3", size: 10pt)
  // 两条竖直虚线 + 顶部圆弧（倒 U 形）
  ln(P(308, 86), P(308, 130), thick: 1.2pt, dash: "dashed")
  ln(P(422, 86), P(422, 130), thick: 1.2pt, dash: "dashed")
  blob((P(308, 88), P(312, 40), P(365, 26), P(412, 40), P(422, 88)), thick: 1.2pt, closed: false, samples: 8)
  blob((P(322, 88), P(326, 52), P(365, 42), P(400, 52), P(408, 88)), thick: 1.2pt, closed: false, samples: 8)

  // 文本：rank in comm + 0
  tx(P(900, 42), "rank in", size: 10pt)
  tx(P(880, 78), "0", size: 10pt)
  tx(P(940, 78), "comm", size: 10pt)

  // 下组：rank 3,2,1
  tx(P(140, 360), "3", size: 10pt)
  tx(P(330, 360), "2", size: 10pt)
  tx(P(520, 360), "1", size: 10pt)
  ln(P(308, 300), P(308, 350), thick: 1.2pt, dash: "dashed")
  ln(P(422, 300), P(422, 350), thick: 1.2pt, dash: "dashed")
  blob((P(308, 340), P(312, 388), P(365, 402), P(412, 388), P(422, 340)), thick: 1.2pt, closed: false, samples: 8)
  blob((P(322, 340), P(326, 376), P(365, 386), P(400, 376), P(408, 340)), thick: 1.2pt, closed: false, samples: 8)
  tx(P(900, 400), "0", size: 10pt)
})
