// 图 15.33：多孔板与中心杆声学实验装置剖面（标注 a、c、d、e、f、g、l、n、s 各部件）
#set page(width: 14cm, height: 23.04cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 895
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 多孔板：矩形框内均匀排布两排小圆孔
#let plate(x0, x1, y0, y1, rows) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.6pt + ink)
  let n = int((x1 - x0 - 20) / 12)
  for r in range(0, rows) {
    let y = y0 + (y1 - y0) * (r + 0.5) / rows
    for k in range(0, n) {
      let x = x0 + 12 + k * 12
      draw.circle(P(x, y), radius: 4 * u, fill: white, stroke: 1.2pt + ink)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 外筒体（左右壁与上、下法兰）=====
  draw.rect(P(64, 38), P(370, 858), stroke: 2.2pt + ink)
  draw.rect(P(72, 44), P(362, 852), stroke: 1.2pt + ink)
  draw.rect(P(64, 38), P(370, 62), fill: white, stroke: 2.2pt + ink)
  draw.rect(P(64, 832), P(370, 858), fill: white, stroke: 2.2pt + ink)
  // ===== 顶部组件与轴杆 =====
  draw.rect(P(78, 62), P(108, 72), stroke: 1.6pt + ink)
  draw.line(P(108, 52), P(108, 130), stroke: 1.6pt + ink)
  draw.line(P(120, 52), P(120, 130), stroke: 1.6pt + ink)
  draw.rect(P(275, 34), P(356, 60), stroke: 1.6pt + ink)
  draw.rect(P(292, 60), P(300, 90), stroke: 1.6pt + ink)
  draw.rect(P(280, 90), P(302, 135), stroke: 1.6pt + ink)
  draw.rect(P(228, 95), P(330, 122), stroke: 1.6pt + ink)
  // 齿状横条
  for k in range(0, 20) {
    draw.line(P(152 + k * 9, 106), P(152 + k * 9, 122), stroke: 1.4pt + ink)
  }
  draw.line(P(152, 106), P(330, 106), stroke: 1.6pt + ink)
  draw.line(P(152, 122), P(330, 122), stroke: 1.6pt + ink)
  draw.rect(P(96, 122), P(140, 134), stroke: 1.6pt + ink)
  // 中心轴杆
  draw.line(P(244, 128), P(244, 388), stroke: 2pt + ink)
  draw.line(P(250, 128), P(250, 388), stroke: 1.4pt + ink)
  // ===== 中部多孔板与内部盒体 =====
  plate(68, 368, 172, 200, 1)
  plate(152, 302, 220, 250, 1)
  draw.line(P(244, 250), P(244, 388), stroke: 1.6pt + ink)
  // 左右两个方盒 n 与 s
  draw.rect(P(100, 418), P(228, 458), stroke: 1.8pt + ink)
  draw.rect(P(288, 418), P(368, 458), stroke: 1.8pt + ink)
  draw.content(P(160, 442), anchor: "center", text(size: 18pt, fill: ink)[n])
  draw.content(P(328, 442), anchor: "center", text(size: 18pt, fill: ink)[s])
  // 中心支架 d 与细杆
  draw.rect(P(228, 388), P(264, 466), stroke: 1.8pt + ink)
  draw.line(P(246, 388), P(246, 720), stroke: 2pt + ink)
  draw.line(P(246, 466), P(246, 720), stroke: 1.4pt + ink)
  // ===== 中下部双层多孔板 =====
  draw.line(P(80, 540), P(368, 540), stroke: 1.6pt + ink)
  draw.line(P(80, 572), P(368, 572), stroke: 1.6pt + ink)
  plate(68, 300, 544, 566, 2)
  plate(300, 368, 544, 566, 2)
  // 底部多孔板
  plate(68, 244, 726, 764, 2)
  plate(280, 368, 726, 764, 2)
  // 底部中梁
  draw.rect(P(230, 820), P(310, 852), stroke: 1.6pt + ink)
  draw.rect(P(64, 852), P(80, 875), stroke: 1.6pt + ink)
  draw.rect(P(354, 852), P(370, 878), stroke: 1.6pt + ink)
  // 中央球 e
  draw.circle(P(246, 710), radius: 36 * u, stroke: 2pt + ink)
  draw.line(P(246, 660), P(246, 746), stroke: 1.4pt + ink)
  // ===== 左侧端口 f（带剖面线）=====
  draw.rect(P(40, 590), P(64, 740), stroke: 1.8pt + ink)
  draw.rect(P(48, 612), P(64, 700), stroke: 1.4pt + ink)
  for k in range(0, 11) {
    draw.line(P(50, 618 + k * 8), P(62, 612 + k * 8), stroke: 1pt + ink)
  }
  // ===== 右侧端口 g 与半圆膜片 =====
  draw.rect(P(370, 555), P(440, 610), stroke: 1.8pt + ink)
  draw.rect(P(430, 575), P(490, 720), stroke: 1.8pt + ink)
  draw.rect(P(370, 706), P(440, 760), stroke: 1.8pt + ink)
  // 半圆弧膜片（虚线）
  let arc = range(0, 76).map(i => {
    let a = -90deg + i * 180deg / 75
    P(436 + 66 * calc.cos(a), 640 - 78 * calc.sin(a) * -1)
  })
  draw.line(..arc, stroke: (paint: ink, thickness: 1.8pt, dash: (8pt, 5pt)))
  // ===== 右侧下方端口与竖管 =====
  draw.rect(P(430, 760), P(510, 800), stroke: 1.8pt + ink)
  draw.rect(P(370, 764), P(392, 835), stroke: 1.8pt + ink)

  // ===== 字母标注 =====
  draw.content(P(182, 96), anchor: "center", text(size: 19pt, fill: ink)[a])
  draw.content(P(236, 502), anchor: "center", text(size: 16pt, fill: ink)[c])
  draw.content(P(282, 400), anchor: "center", text(size: 19pt, fill: ink)[d])
  draw.content(P(248, 712), anchor: "center", text(size: 19pt, fill: ink)[e])
  draw.rect(P(10, 652), P(26, 678), stroke: 1.4pt + ink)
  draw.content(P(18, 665), anchor: "center", text(size: 19pt, fill: ink)[f])
  draw.content(P(500, 650), anchor: "center", text(size: 19pt, fill: ink)[g])
  draw.content(P(222, 300), anchor: "center", text(size: 26pt, style: "italic", fill: ink)[l])
})
