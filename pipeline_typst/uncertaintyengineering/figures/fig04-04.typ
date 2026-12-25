// =====================================================================
// 图 4.4 —— 半主动导向元件实验台照片及部件标注（矢量示意近似）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-04.png（997×518 px）
// 画面：竖向激振器经质量块 mA 驱动 V 形半主动导向元件；中间为弹簧—阻尼器
//   ks、bs、Fμ；下方为水平梁 mB、ΘB 与左右两个可调刚度支承；左下 100 mm 比例尺。
// 照片以灰阶矢量示意重绘，位置、尺寸、文字与引线按原图像素对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 997
#set page(width: 14cm, height: 518 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-bg = rgb("#eeeeee")
#let c-metal = rgb("#b8b8b8")
#let c-dark = rgb("#3a3a3a")
#let c-mid = rgb("#8a8a8a")

// 引线：从照片中的特征点指向右侧文字
#let leader(x0, y0, yt) = {
  draw.line(P(x0, y0), P(636, yt), stroke: 0.9pt + c-ink)
}

// 圆形铰盘（带同心圆环与中心轴）
#let disc(x, y, r) = {
  draw.circle(P(x, y), radius: r * u, fill: c-metal, stroke: 1.0pt + c-mid)
  draw.circle(P(x, y), radius: r * 0.55 * u, fill: rgb("#d8d8d8"), stroke: 0.8pt + c-mid)
  draw.circle(P(x, y), radius: r * 0.25 * u, fill: c-mid, stroke: 0.6pt + c-dark)
  draw.circle(P(x, y), radius: r * 0.09 * u, fill: c-dark, stroke: none)
}

// 底部圆盘支承（圆柱台）
#let support(x, y) = {
  // 外层圆台（以圆 + 矩形柱体示意）
  draw.rect(P(x - 60, y - 26), P(x + 60, y + 14), fill: rgb("#fafafa"), stroke: 1.2pt + c-mid)
  draw.circle(P(x, y - 26), radius: 60 * u, fill: rgb("#fafafa"), stroke: 1.2pt + c-mid)
  draw.rect(P(x - 58, y - 26), P(x + 58, y + 12), fill: rgb("#fafafa"), stroke: none)
  // 内层圆台
  draw.circle(P(x, y - 22), radius: 40 * u, fill: rgb("#e4e4e4"), stroke: 1.0pt + c-mid)
  draw.circle(P(x, y - 22), radius: 22 * u, fill: rgb("#f4f4f4"), stroke: 0.8pt + c-mid)
  // 中央小立柱与顶杆
  draw.rect(P(x - 9, y - 55), P(x + 9, y - 38), fill: c-metal, stroke: 0.8pt + c-dark)
  draw.line(P(x, y - 55), P(x, y - 75), stroke: 2.0pt + c-mid)
  draw.circle(P(x, y - 78), radius: 6 * u, fill: rgb("#f0f0f0"), stroke: 0.9pt + c-mid)
  // 台座上的刻度窗
  draw.rect(P(x - 26, y + 2), P(x + 26, y + 11), fill: rgb("#cccccc"), stroke: 0.7pt + c-mid)
}

#canvas({
  draw.rect(P(0, 0), P(997, 518), fill: white, stroke: none)

  // 照片背景（左半幅浅灰底）
  draw.rect(P(4, 4), P(626, 512), fill: c-bg, stroke: none)

  // 顶部竖向激振器
  draw.rect(P(286, 4), P(320, 62), fill: rgb("#e8e8e8"), stroke: 0.8pt + c-mid)
  draw.rect(P(282, 62), P(324, 100), fill: rgb("#dcdcdc"), stroke: 0.8pt + c-mid)
  draw.rect(P(292, 100), P(314, 168), fill: rgb("#c8c8c8"), stroke: 0.8pt + c-mid)
  draw.line(P(303, 100), P(303, 168), stroke: 1.0pt + c-mid)
  // 激励力箭头（向下）与标注
  draw.line(P(303, 118), P(303, 160), stroke: 1.4pt + c-ink)
  draw.line(P(303, 168), P(297, 156), P(309, 156), close: true, fill: c-ink, stroke: none)
  draw.content(P(325, 132), text(size: 13pt)[激励 $F_"ex"$], anchor: "west")

  // 左右两根上斜梁（深灰）
  draw.line(P(245, 190), P(112, 250), stroke: 9pt + c-dark)
  draw.line(P(370, 190), P(500, 250), stroke: 9pt + c-dark)
  // 左右两根下斜梁
  draw.line(P(112, 260), P(228, 344), stroke: 9pt + c-dark)
  draw.line(P(500, 260), P(408, 344), stroke: 9pt + c-dark)
  // 侧向圆盘铰（半主动导向元件）
  disc(100, 257, 24)
  disc(509, 257, 24)
  // 铰盘旁的小支架
  draw.line(P(82, 280), P(88, 320), stroke: 2.5pt + c-mid)
  draw.line(P(527, 280), P(520, 320), stroke: 2.5pt + c-mid)

  // 中央质量块 mA 与螺栓
  draw.rect(P(228, 176), P(388, 206), fill: c-mid, stroke: 1.0pt + c-dark)
  for xx in (250, 366) {
    draw.circle(P(xx, 191), radius: 7 * u, fill: rgb("#d0d0d0"), stroke: 1.0pt + c-dark)
    draw.circle(P(xx, 191), radius: 2.5 * u, fill: c-dark, stroke: none)
  }
  // 顶部横梁（与质量块相连）
  draw.rect(P(214, 162), P(402, 178), fill: c-metal, stroke: 0.9pt + c-dark)

  // 中央弹簧—阻尼器（竖向导杆 + 螺旋弹簧 + 下部缸筒）
  draw.line(P(303, 168), P(303, 370), stroke: 3.0pt + c-mid)
  let coil = ()
  for i in range(18) {
    let yy = 205 + i * 7
    coil.push(P(if calc.rem(i, 2) == 0 { 288 } else { 318 }, yy))
  }
  draw.line(..coil, stroke: 1.6pt + c-dark)
  draw.rect(P(286, 326), P(320, 368), fill: c-dark, stroke: 0.8pt + c-dark)
  draw.rect(P(294, 176), P(312, 196), fill: c-mid, stroke: 0.8pt + c-dark)

  // 水平梁 mB、ΘB（两根横梁与支座）
  draw.rect(P(88, 368), P(520, 384), fill: c-metal, stroke: 1.0pt + c-mid)
  draw.rect(P(90, 386), P(520, 392), fill: rgb("#dcdcdc"), stroke: 0.7pt + c-mid)
  for xx in (228, 398) {
    draw.rect(P(xx - 12, 340), P(xx + 12, 368), fill: rgb("#d8d8d8"), stroke: 0.9pt + c-mid)
    draw.circle(P(xx, 352), radius: 4 * u, fill: c-dark, stroke: none)
  }
  // 横向连接细杆
  draw.line(P(228, 352), P(398, 352), stroke: 1.0pt + c-mid)

  // 左右可调刚度支承（圆盘台）
  support(185, 452)
  support(478, 452)
  // 支承与梁之间的竖向调节杆
  draw.line(P(185, 397), P(185, 374), stroke: 2.0pt + c-mid)
  draw.line(P(478, 397), P(478, 374), stroke: 2.0pt + c-mid)

  // 底板与前景
  draw.rect(P(4, 470), P(626, 512), fill: rgb("#dadada"), stroke: none)
  draw.rect(P(30, 488), P(70, 502), fill: c-mid, stroke: 0.8pt + c-dark)
  // 100 mm 比例尺
  draw.line(P(30, 486), P(104, 486), stroke: 1.6pt + c-ink)
  draw.line(P(30, 479), P(30, 493), stroke: 1.6pt + c-ink)
  draw.line(P(104, 479), P(104, 493), stroke: 1.6pt + c-ink)
  draw.content(P(67, 468), text(size: 10pt)[100 mm], anchor: "center")

  // -------------------- 右侧标注与引线 --------------------
  // 1) 质量 mA
  leader(388, 191, 196)
  draw.content(P(646, 196), text(size: 10.5pt)[质量 $m_A$], anchor: "west")
  // 2) 半主动导向元件
  leader(522, 258, 258)
  draw.content(P(646, 258), text(size: 10.5pt)[半主动导向元件], anchor: "west")
  // 3) 弹簧—阻尼器
  leader(322, 300, 300)
  draw.content(P(646, 300), text(size: 10.5pt)[弹簧—阻尼器 $k_s$、$b_s$、$F_mu$], anchor: "west")
  // 4) 梁 mB、ΘB
  leader(470, 378, 380)
  draw.content(P(646, 380), text(size: 10.5pt)[梁 $m_B$、$Theta_B$], anchor: "west")
  // 5) 可调刚度支承
  leader(486, 440, 440)
  draw.content(P(646, 440), text(size: 10.5pt)[可调刚度支承], anchor: "west")
})
