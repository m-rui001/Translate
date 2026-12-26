// =====================================================================
// 图 6.15 —— (a) 锪孔工艺后的孔口几何与实物照片；(b) 后续攻丝后的孔口与照片
// 原图：figures/fig06-15.png（1000×273）
// 说明：左为孔剖视（斜线剖面 + 沉孔锥面），右为孔口照片（灰度示意近似）；
//       标题/标注按原图排布（竖排/多行）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 991
#let H = 340
#let wcm = 15.0
#let u = wcm / W * 1cm
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
// 斜线填充矩形
#let hatch(x0, y0, x1, y1, step: 8, t: 0.4pt) = {
  let h = y1 - y0
  let w = x1 - x0
  let d = -h
  while d < w {
    let xs = calc.max(0, d)
    let ys = xs - d
    let xe = calc.min(w, d + h)
    let ye = xe - d
    draw.line(P(x0 + xs, y0 + ys), P(x0 + xe, y0 + ye), stroke: st(t, rgb("#555555")))
    d += step
  }
}
// 孔剖视图：x0 为块左边界，有沉孔与锥底
#let hole(x0, y0, w: 170, h: 194, countersink: false, thread: false) = {
  let xm = x0 + w / 2
  let bw = 52
  // 外块
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb("#fafafa"), stroke: none)
  // 左右剖面（避开孔）
  let left-in = xm - bw / 2
  let right-in = xm + bw / 2
  hatch(x0, y0, left-in, y0 + h, step: 9)
  hatch(right-in, y0, x0 + w, y0 + h, step: 9)
  // 外轮廓与孔壁
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: none, stroke: st(1pt, black))
  ln((x0 + w, y0), (x0 + w, y0 + h), t: 0.6pt)
  // 中心线
  draw.line(P(xm, y0 - 18), P(xm, y0 + h + 2), stroke: (paint: black, thickness: 0.5pt, dash: (10pt, 3pt, 1pt, 3pt)))
  if countersink {
    // 沉孔（上部扩口 + 锥面）
    ln((xm - bw / 2, y0 + 18), (xm - bw / 2, y0 + h - 30), t: 1pt)
    ln((xm + bw / 2, y0 + 18), (xm + bw / 2, y0 + h - 30), t: 1pt)
    ln((xm - bw / 2 - 14, y0), (xm - bw / 2, y0 + 18), t: 1pt)
    ln((xm + bw / 2 + 14, y0), (xm + bw / 2, y0 + 18), t: 1pt)
    ln((xm, y0), (xm, y0 + 18), t: 0.5pt)
    // 孔底锥面
    ln((xm - bw / 2, y0 + h - 30), (xm, y0 + h - 8), t: 1pt)
    ln((xm + bw / 2, y0 + h - 30), (xm, y0 + h - 8), t: 1pt)
  } else {
    // 直孔 + 内螺纹（双线）
    ln((xm - bw / 2 - 8, y0), (xm - bw / 2 - 8, y0 + h - 40), t: 1pt)
    ln((xm - bw / 2, y0), (xm - bw / 2, y0 + h - 40), t: 0.6pt)
    ln((xm + bw / 2, y0), (xm + bw / 2, y0 + h - 40), t: 0.6pt)
    ln((xm + bw / 2 + 8, y0), (xm + bw / 2 + 8, y0 + h - 40), t: 1pt)
    ln((xm - bw / 2, y0 + h - 40), (xm, y0 + h - 14), t: 1pt)
    ln((xm + bw / 2, y0 + h - 40), (xm, y0 + h - 14), t: 1pt)
    // 顶部扩口
    ln((xm - bw / 2 - 8, y0), (xm - bw / 2, y0 + 14), t: 1pt)
    ln((xm + bw / 2 + 8, y0), (xm + bw / 2, y0 + 14), t: 1pt)
  }
}
// 孔口照片（灰度示意）
#let photo(x0, y0, w: 136, h: 192, thread: false) = {
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb("#6e6e6e"), stroke: none)
  // 顶部亮带（试样表面）
  draw.rect(P(x0, y0), P(x0 + w, y0 + 24), fill: rgb("#555555"), stroke: none)
  // 中央孔（椭圆亮环 + 深色内孔）
  let cx = x0 + w / 2
  let cy = y0 + h * 0.5
  draw.circle(P(cx, cy), radius: (w * 0.36 * u, h * 0.24 * u), fill: rgb("#7c7c7c"), stroke: none)
  draw.circle(P(cx, cy), radius: (w * 0.27 * u, h * 0.18 * u), fill: rgb("#2f2f2f"), stroke: none)
  // 倒角环（亮）
  for (r, g) in ((0.40, "#a0a0a0"), (0.34, "#909090"), (0.30, "#c0c0c0")) {
    draw.circle(P(cx, cy), radius: (w * r * u, h * r * 0.66 * u), fill: none, stroke: st(3pt, rgb(g)))
  }
  // 螺旋纹理（攻丝）
  if thread {
    for k in range(6) {
      draw.circle(P(cx, cy + k * 6 - 14), radius: (w * (0.26 - k * 0.01) * u, h * (0.18 - k * 0.008) * u), fill: none, stroke: st(0.8pt, rgb("#666666")))
    }
  }
  // 表面反光纹理
  for k in range(8) {
    let yy = y0 + 26 + k * 20
    draw.line(P(x0 + 4, yy), P(x0 + w - 4, yy + 2), stroke: st(0.4pt, rgb("#555555")))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 引线（白底 + 灰细线，箭头指向照片中的特征）
  let leader(a, b) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(1.4pt, white))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(0.6pt, rgb("#666666")), mark: (start: "stealth", fill: white, scale: 0.55))
  }

  // ============ (a) 锪孔工艺 ============
  // 标题（原图多行/错落排布）
  txt(154, 23, [最终], size: 12.5pt)
  txt(254, 23, [几何], size: 12.5pt)
  txt(318, 23, [的], size: 12.5pt)
  txt(219, 51, [锪孔工艺], size: 12.5pt)
  // 剖视图
  hole(9, 71, w: 130, h: 219, countersink: true)
  // 照片
  photo(154, 71, w: 162, h: 219)
  // 试样表面
  leader((280, 104), (346, 96))
  txt(363, 96, [试样], size: 12.5pt, anchor: "west")
  leader((268, 145), (346, 127))
  txt(363, 127, [表面], size: 12.5pt, anchor: "west")
  // 倒角
  leader((255, 190), (346, 190))
  txt(363, 190, [倒角], size: 12.5pt, anchor: "west")
  // 预钻孔
  leader((255, 255), (346, 255))
  txt(363, 255, [预钻], size: 12.5pt, anchor: "west")
  txt(363, 285, [孔], size: 12.5pt, anchor: "west")
  txt(213, 318, [(a)], size: 13pt)

  // ============ (b) 后续攻丝 ============
  txt(723, 23, [最终], size: 12.5pt)
  txt(823, 23, [几何], size: 12.5pt)
  txt(888, 23, [的], size: 12.5pt)
  txt(788, 51, [后续攻丝过程], size: 12.5pt)
  hole(553, 71, w: 130, h: 219, countersink: false, thread: true)
  photo(699, 71, w: 163, h: 219, thread: true)
  // 引线标注
  leader((825, 104), (891, 96))
  txt(908, 96, [试样], size: 12.5pt, anchor: "west")
  leader((815, 145), (891, 127))
  txt(908, 127, [表面], size: 12.5pt, anchor: "west")
  leader((800, 190), (891, 190))
  txt(908, 190, [倒角], size: 12.5pt, anchor: "west")
  leader((800, 255), (891, 255))
  txt(908, 255, [螺纹], size: 12.5pt, anchor: "west")
  txt(791, 318, [(b)], size: 13pt)
})
