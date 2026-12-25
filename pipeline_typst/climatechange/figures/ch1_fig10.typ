// =====================================================================
// 图 1-10 —— 全球对气候变化威胁的认知（Gallup 2019）
// 原图：figures/ch1_fig10.png（1181×752）
// 圆环图：非常严重 41%（红）、有些严重 28%（黄）、
// 根本不构成威胁 13%（蓝）、不知道/拒答 18%（灰）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1181
#let H = 752
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.4pt, lang: "zh", region: "cn")

#let c-red = rgb("#e62b2c")
#let c-yellow = rgb("#e9ec94")
#let c-blue = rgb("#447bb6")
#let c-gray = rgb("#7c7c7c")

// 圆环几何：圆心 (584, 374)，外半径 303，内半径 220，黑色描边
#let cx = 584
#let cy = 374
#let r-out = 303
#let r-in = 221
#let r-mid = (r-out + r-in) / 2
#let thick = (r-out - r-in) * u * 1cm

// 按百分比绘制一个环形扇段（角度为屏幕逆时针，0° 指向右侧）
#let seg(a0, a1, col) = {
  // 用采样点构造环形扇段（外弧正向、内弧反向），避免 draw.arc 的参数歧义
  let out = ()
  let inn = ()
  let n = int(calc.abs(a1 - a0) / 2) + 1
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    out.push((cx + r-out * calc.cos(a), cy - r-out * calc.sin(a)))
    inn.push((cx + r-in * calc.cos(a), cy - r-in * calc.sin(a)))
  }
  pl(out + inn.rev(), fill: col, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 41% 红：从 90° 顺时针到 -57.6°
  seg(-57.6, 90, c-red)
  // 28% 黄：从 201.6° 逆时针到 302.4°（即 -158.4° 到 -57.6°）
  seg(-158.4, -57.6, c-yellow)
  // 13% 蓝：从 154.8° 到 201.6°
  seg(154.8, 201.6, c-blue)
  // 18% 灰：从 90° 到 154.8°
  seg(90, 154.8, c-gray)

  // 内外轮廓黑圈与四条径向分隔线
  draw.circle(P(cx, cy), radius: r-out * u, stroke: st(ink, 1.6pt), fill: none)
  draw.circle(P(cx, cy), radius: r-in * u, stroke: st(ink, 1.6pt), fill: none)
  for ang in (-57.6, -158.4, 154.8, 90) {
    let a = ang * 1deg
    let x0 = cx + r-in * calc.cos(a)
    let y0 = cy - r-in * calc.sin(a)
    let x1 = cx + r-out * calc.cos(a)
    let y1 = cy - r-out * calc.sin(a)
    ln((x0, y0), (x1, y1), stroke: st(ink, 1.6pt))
  }

  // 引线与标注
  // 顶部左侧：不知道/拒答 18%
  ln((385, 56), (439, 104), stroke: st(luma(130), 0.8pt))
  txt(338, 18, [不知道/], size: 8.0pt, fill: luma(80), anchor: "east")
  txt(338, 44, [拒绝], size: 8.0pt, fill: luma(80), anchor: "east")
  txt(338, 70, [回答，18%], size: 8.0pt, fill: luma(80), anchor: "east")

  // 右侧：非常严重 41%
  ln((834, 302), (900, 325), stroke: st(luma(130), 0.8pt))
  txt(1174, 325, [非常严重，41%], size: 8.0pt, fill: luma(80), anchor: "east")

  // 左侧：不构成威胁 13%
  ln((252, 366), (319, 388), stroke: st(luma(130), 0.8pt))
  txt(195, 362, [完全不是威胁，], size: 8.0pt, fill: luma(80), anchor: "east")
  txt(195, 390, [13%], size: 8.0pt, fill: luma(80), anchor: "east")

  // 底部：有些严重 28%
  ln((502, 626), (465, 655), stroke: st(luma(130), 0.8pt))
  txt(430, 690, [相当严重，28%], size: 8.0pt, fill: luma(80), anchor: "center")
})
