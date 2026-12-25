// =====================================================================
// 图 6.15 —— (a) 锪孔工艺后的孔口几何与实物照片；(b) 后续攻丝后的孔口与照片
// 原图：figures/fig06-15.png（1000×273）
// 说明：左为孔剖视（斜线剖面 + 沉孔锥面），右为孔口照片（灰度示意近似）；
//       标题/标注按原图排布（竖排/多行）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 273
#let wcm = 15.0
#let u = wcm / W * 1cm
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u + 0.50 * 1cm, margin: 0.25cm)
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
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb("#3a3a3a"), stroke: none)
  // 顶部亮带（试样表面）
  draw.rect(P(x0, y0), P(x0 + w, y0 + 24), fill: rgb("#4a4a4a"), stroke: none)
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

  // ============ (a) 锪孔工艺 ============
  // 标题（原图多行/错落排布）
  txt(140, 16, [最终], size: 15pt)
  txt(250, 16, [几何], size: 15pt)
  txt(320, 16, [的], size: 15pt)
  txt(217, 50, [锪孔工艺], size: 15pt)
  // 剖视图
  hole(24, 62, w: 170, h: 192, countersink: true)
  // 照片
  photo(216, 62, w: 136, h: 192)
  // 引线标注（照片 → 右侧文字）
  let arrow-lbl(x0, y0, x1, y1, lx, ly, lines) = {
    draw.line(P(x0, y0), P(x1, y1), stroke: st(1pt, white))
    draw.line(P(x0, y0), P(x1, y1), stroke: st(0.5pt, rgb("#888888")))
    draw.content(P(lx, ly), text(size: 15pt, lang: "zh", region: "cn")[#lines], anchor: "west", padding: 0pt)
  }
  // 试样表面
  draw.line(P(330, 86), P(420, 72), stroke: st(1.1pt, white))
  draw.line(P(330, 86), P(420, 72), stroke: st(0.5pt, rgb("#666666")))
  txt(436, 58, [试样], size: 15pt, anchor: "west")
  txt(436, 86, [表面], size: 15pt, anchor: "west")
  // 倒角
  draw.line(P(318, 130), P(420, 118), stroke: st(1.1pt, white))
  txt(436, 116, [倒角], size: 15pt, anchor: "west")
  // 预钻孔
  draw.line(P(300, 158), P(420, 176), stroke: st(1.1pt, white))
  txt(436, 160, [预钻], size: 15pt, anchor: "west")
  txt(436, 192, [孔], size: 15pt, anchor: "west")
  txt(400, 260, [(a)], size: 15pt)

  // ============ (b) 后续攻丝 ============
  txt(640, 14, [最终], size: 15pt)
  txt(750, 14, [几何], size: 15pt)
  txt(820, 14, [的], size: 15pt)
  txt(718, 46, [后续攻丝], size: 15pt)
  txt(690, 76, [过程], size: 15pt)
  hole(530, 62, w: 170, h: 192, countersink: false, thread: true)
  photo(716, 62, w: 136, h: 192, thread: true)
  // 引线标注
  draw.line(P(830, 86), P(916, 72), stroke: st(1.1pt, white))
  draw.line(P(830, 86), P(916, 72), stroke: st(0.5pt, rgb("#666666")))
  txt(932, 50, [试样], size: 15pt, anchor: "west")
  txt(932, 78, [表面], size: 15pt, anchor: "west")
  draw.line(P(812, 130), P(916, 118), stroke: st(1.1pt, white))
  txt(932, 116, [倒角], size: 15pt, anchor: "west")
  draw.line(P(800, 158), P(916, 176), stroke: st(1.1pt, white))
  txt(932, 160, [螺纹], size: 15pt, anchor: "west")
  txt(900, 260, [(b)], size: 15pt)
})
