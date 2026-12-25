// 图 11.4 寄生虫来源湖泊对宿主感染的影响（两幅柱状图）
// 左：Diplostomum phoxini 平均每宿主寄生虫数（No. parasites per host，0–10）；
//     白柱 = 对照（未暴露/本地来源），红柱 = 处理组；Lake Sealpsee 与 Lake Obersee 两组。
// 右：Microphallus sp. 感染率（Infection rate，0–0.8）；Lake Poerua 与 Lake Ianthe 两组。
// 柱高、刻度位置均按原图像素逐点量取。
#set page(width: 13.0cm, height: 5.675cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 729
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, weight: "bold", style: "normal", anchor: "center", ang: 0deg) = draw.content(
  P(x, y), text(size: size, weight: weight, style: style, fill: black, rotate(ang, reflow: true, body)), anchor: anchor,
)

#let red-col = rgb(225, 105, 104)
#let ink = rgb(30, 28, 30)

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -5.675cm), fill: white, stroke: none)

  let ax = (paint: ink, thickness: 1.7pt)
  // 柱：白柱/红柱统一接口（像素坐标 left,right,top,bottom）
  let bar(x0, x1, top, bottom, fill) = {
    draw.rect(P(x0, top), P(x1, bottom), fill: fill, stroke: ax)
  }

  // ============ 左图：Diplostomum phoxini ============
  draw.rect(P(107, 14), P(797, 608), fill: none, stroke: ax)
  // 白/红两对柱
  bar(142, 282, 233, 608, white)
  bar(282, 421, 399, 608, red-col)
  bar(485, 625, 75, 608, white)
  bar(625, 765, 217, 608, red-col)

  // 纵轴刻度 0–10（步长 2）
  let yl(v) = 608 - v * 59.4
  for i in range(0, 6) {
    let v = i * 2
    T(99, yl(v), str(v), size: 8pt, anchor: "east")
  }
  // 纵轴标题（旋转 -90°）
  T(24, 312, [每宿主寄生虫数], size: 9pt, ang: -90deg)
  // 分类标签与横轴标题
  T(290, 648, [塞尔普湖], size: 8.5pt)
  T(630, 648, [上湖], size: 8.5pt)
  T(476, 700, [寄生虫来源], size: 9.5pt)
  // 图内斜体寄生虫名（左上）
  T(162, 67, [Diplostomum], size: 8.5pt, style: "italic", anchor: "west")
  T(162, 103, [phoxini], size: 8.5pt, style: "italic", anchor: "west")

  // ============ 右图：Microphallus sp. ============
  draw.rect(P(975, 14), P(1666, 608), fill: none, stroke: ax)
  bar(1009, 1150, 39, 608, white)
  bar(1150, 1289, 421, 608, red-col)
  bar(1353, 1493, 173, 608, white)
  bar(1493, 1631, 523, 608, red-col)

  // 纵轴刻度 0–0.8（步长 0.2）
  let yr(v) = 608 - v * 742.5
  for (i, lab) in ("0", "0.2", "0.4", "0.6", "0.8").enumerate() {
    let v = i * 0.2
    T(968, yr(v), lab, size: 8pt, anchor: "east")
  }
  T(855, 375, [感染率], size: 9pt, ang: -90deg)
  T(1125, 648, [波埃鲁阿湖], size: 8.5pt)
  T(1485, 648, [伊安特湖], size: 8.5pt)
  T(1308, 700, [寄生虫来源], size: 9.5pt)
  // 图内斜体寄生虫名（右上）
  T(1472, 67, [Microphallus sp.], size: 8.5pt, style: "italic")
})
