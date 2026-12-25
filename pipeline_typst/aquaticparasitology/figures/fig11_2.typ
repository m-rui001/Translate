// 图 11.2 淡水与海洋寄生虫种群遗传结构检出情况饼图
// 上排：淡水（Freshwater），下排：海洋（Marine）；每排左为自源（Autogenic）、右为异源（Allogenic）。
// 红色（Yes）表示检测到种群遗传结构，浅蓝（No）表示未检测到；扇区角度按原图逐度测量：
//   淡水 Autogenic  N=13：Yes 11/13（304.6°），No 2/13（55.4°）
//   淡水 Allogenic  N=14：Yes 5/14 （128.6°），No 9/14（231.4°）
//   海洋 Autogenic  N=7 ：Yes 6/7  （308.6°），No 1/7 （51.4°）
//   海洋 Allogenic  N=11：Yes 2/11 （65.5°），No 9/11（294.5°）
#set page(width: 12.0cm, height: 4.347cm, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 605
#let u = 12.0cm / W
#let P(x, y) = (x * u, -(y * u))
// 居中文字辅助（支持加粗）
#let T(x, y, body, size: 8.5pt, weight: "bold", anchor: "center") = draw.content(
  P(x, y), text(size: size, weight: weight, fill: black, body), anchor: anchor,
)

// 配色（取自原图像素）
#let yes-col = rgb(229, 105, 105)
#let no-col = rgb(194, 231, 237)
#let rim-col = rgb(74, 85, 124)

#context canvas({
  // 白色满幅底板固定 bbox
  draw.rect((0pt, 0pt), (12.0cm, -4.347cm), fill: white, stroke: none)

  // 饼图扇区：角度以正上方为 0°、顺时针为正（与原图一致）
  let wedge(cx, cy, r, a0, a1, fill) = {
    let pts = (P(cx, cy),)
    let n = calc.ceil((a1 - a0) / 2)
    for i in range(n + 1) {
      let a = (a0 + (a1 - a0) * i / n) * 1deg
      pts.push(P(cx + r * calc.sin(a), cy - r * calc.cos(a)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: none)
  }
  // 单个饼图：先画 No 扇区（从 a-yes 到 360°），再画 Yes 扇区（0 到 a-yes），最后描外圈
  let pie(cx, cy, n_yes, n_tot) = {
    let r = 162
    let a_yes = 360 * n_yes / n_tot
    wedge(cx, cy, r, a_yes, 360, no-col)
    wedge(cx, cy, r, 0, a_yes, yes-col)
    draw.circle(P(cx, cy), radius: r * u, stroke: (paint: rim-col, thickness: 1.6pt))
  }

  // 标题
  T(382, 46, [淡水], size: 11.5pt)
  T(1298, 46, [海洋], size: 11.5pt)

  // 四个饼图
  pie(173, 244, 11, 13)
  pie(547, 244, 5, 14)
  pie(1122, 244, 6, 7)
  pie(1496, 244, 2, 11)

  // 各饼图下方两行标签
  T(173, 478, [自源性], size: 8.5pt)
  T(173, 516, [(N=13)], size: 8.5pt)
  T(547, 478, [异源性], size: 8.5pt)
  T(547, 516, [(N=14)], size: 8.5pt)
  T(1122, 478, [自源性], size: 8.5pt)
  T(1122, 516, [(N=7)], size: 8.5pt)
  T(1496, 478, [异源性], size: 8.5pt)
  T(1496, 516, [(N=11)], size: 8.5pt)

  // 底部问句与图例
  T(601, 578, [是否检测到种群遗传结构？], size: 8pt)
  draw.rect(P(1033, 553), P(1072, 591), fill: yes-col, stroke: none)
  T(1086, 573, [是], size: 8.5pt, anchor: "west")
  draw.rect(P(1233, 553), P(1271, 591), fill: no-col, stroke: none)
  T(1286, 573, [否], size: 8.5pt, anchor: "west")
})
