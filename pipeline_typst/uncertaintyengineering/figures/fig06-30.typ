// =====================================================================
// 图 6.30 —— (a) 含“?”不确定性节点的桁架/辨识示意图；
//             (b) 泵特性曲线：压力增量 vs 体积流量（ω = 1.00, 0.82, 0.65, 0.48, 0.31）
// 原图：figures/fig06-30.png（1000×380）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 380
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.60 * 1cm + 1.01 * 1cm, height: H * u * 1cm + 0.60 * 1cm + 1.01 * 1cm, margin: 0.81cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let arr(a, b, t: 1.2pt, paint: black) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint),
  mark: (end: "stealth", fill: paint, scale: 0.5),
)
// “?” 灰色三角节点（等边三角形内带问号）
#let qnode(cx, cy, s: 22) = {
  draw.line(P(cx, cy - s * 0.9), P(cx + s * 0.85, cy + s * 0.6), P(cx - s * 0.85, cy + s * 0.6), close: true,
    fill: white, stroke: st(1.2pt, rgb("#bbbbbb")))
  txt(cx, cy + 2, [?], size: 16pt, fill: rgb("#bbbbbb"))
}
// 方框（3 个 ? 节点或含 1 个圆 + 2 个 ?）
#let group(x0, y0, x1, y1, kind: "q") = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(1.1pt, rgb("#bbbbbb")))
  let n = 3
  let cw = (x1 - x0) / n
  // 找“圆+?"位置：kind = "l" 表示最左为圆，"m" 中间为圆，"r" 最右为圆，"q" 全为问号
  let circle-i = if kind == "l" { 0 } else if kind == "m" { 1 } else if kind == "r" { 2 } else { -1 }
  for i in range(n) {
    let cx = x0 + cw * (i + 0.5)
    let cy = (y0 + y1) / 2
    if i == circle-i {
      draw.circle(P(cx, cy), radius: 13 * u, fill: white, stroke: st(1.3pt, rgb("#bbbbbb")))
      draw.line(P(cx - 9, cy), P(cx + 9, cy), stroke: st(1pt, rgb("#bbbbbb")))
    } else {
      qnode(cx, cy, s: 11)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部残留文字（原图自带的截断说明行）
  draw.content(P(6, 14), text(size: 11pt, lang: "zh", region: "cn")[杆件：$a_7 = 0$ 根主动杆与 $b_7 = 2$ 根主动杆 [84]], anchor: "west", padding: 0pt)

  // ============ (a) 逻辑/辨识示意图 ============
  // 方框组（四组）
  group(276, 108, 382, 162, kind: "q")
  group(392, 118, 512, 170, kind: "m")
  group(276, 206, 382, 260, kind: "q")
  group(12, 300, 128, 354, kind: "q")
  group(140, 300, 256, 354, kind: "l")
  group(270, 300, 384, 354, kind: "r")
  // 黑色连接点与线
  let dot(x, y) = draw.circle(P(x, y), radius: 6 * u, fill: black, stroke: none)
  dot(344, 80)
  dot(344, 182)
  dot(344, 274)
  dot(344, 362)
  // 顶层横线（灰/黑箭头）
  arr((58, 80), (336, 80), t: 1.1pt, paint: rgb("#a0a0a0"))
  arr((344, 80), (403, 80), t: 1.1pt, paint: rgb("#a0a0a0"))
  ln((58, 80), (58, 300), t: 1.1pt, paint: rgb("#a0a0a0"))
  // 竖线
  ln((344, 86), (344, 108), t: 1.1pt)
  ln((344, 162), (344, 182), t: 1.1pt)
  ln((344, 188), (344, 206), t: 1.1pt)
  ln((344, 260), (344, 274), t: 1.1pt)
  ln((344, 274), (344, 300), t: 1.1pt)
  ln((344, 362), (344, 300), t: 1.1pt)
  arr((344, 362), (344, 372), t: 1.2pt)
  // 中间斜/水平连接箭头
  arr((344, 182), (210, 182), t: 1.2pt)
  ln((210, 182), (210, 300), t: 1.1pt)
  arr((344, 182), (403, 140), t: 1.1pt)
  // 右侧竖向连接
  ln((344, 274), (470, 274), t: 1.1pt)
  ln((470, 274), (470, 158), t: 1.1pt)
  arr((470, 158), (460, 150), t: 1.1pt)
  // 方框→主线的水平箭头
  arr((382, 138), (396, 138), t: 1.1pt)
  arr((256, 328), (270, 328), t: 1.1pt)
  // 底部两路水平线
  arr((140, 362), (344, 362), t: 1.1pt)
  ln((140, 300), (140, 362), t: 1.1pt)
  arr((344, 300), (140, 300), t: 1.1pt)
  txt(520, 330, [(a)], size: 12pt)

  // ============ (b) 泵特性曲线 ============
  let ox = 672
  let oy = 310
  ln((ox, oy), (ox + 288, oy), t: 1pt)
  ln((ox, oy), (ox, 24), t: 1pt)
  for q in (0, 1, 2, 3) {
    ln((ox + q * 86, oy), (ox + q * 86, oy + 8), t: 0.8pt)
    txt(ox + q * 86, oy + 22, str(q), size: 13pt)
  }
  for (p, label) in ((0, "0"), (2, "2"), (4, "4")) {
    let yy = oy - p * 52
    ln((ox, yy), (ox - 8, yy), t: 0.8pt)
    txt(ox - 20, yy, label, size: 11.5pt)
  }
  txt(ox + 240, oy + 46, [体积流量（m³/h）], size: 13.5pt, style: "italic")
  draw.content(P(ox - 46, oy - 130), text(size: 12pt, style: "italic", rotate(-90deg, reflow: true)[压力升高（m）]), anchor: "center", padding: 0pt)

  // 曲线：ω=1.00 实线；其余点线
  let curves = (
    (1.00, 250, 1.0, false, none),
    (0.82, 168, 0.72, true, none),
    (0.65, 128, 0.55, true, none),
    (0.48, 88, 0.40, true, none),
    (0.31, 42, 0.24, true, none),
  )
  for (w, y0, span, dotted, dash) in curves {
    let pts = ()
    for i in range(0, 200) {
      let q = i / 199 * 3.4
      let yy = y0 - (if w == 1.00 { 62 * calc.pow(q / 3.4, 2.2) + 28 * calc.pow(q / 3.4, 1.0) } else { (y0 * 0.55) * calc.pow(q / 3.4, 2.4) })
      // 对 ω<0.48 曲线截断在 1.4 附近
      if w <= 0.48 and q > (if w == 0.48 { 2.0 } else { 1.45 }) { break }
      pts.push(P(ox + q * 86, oy - yy))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 1pt, dash: if dotted { (2pt, 3pt) } else { none }))
    // 曲线标注 ω
    if w == 1.00 {
      txt(ox + 38, oy - y0 + 8, [$omega = 1.00$], size: 14.5pt, style: "italic")
    } else {
      let box-y = oy - y0 + 22
      draw.rect(P(ox + 6, box-y - 14), P(ox + 62, box-y + 12), fill: white, stroke: none)
      txt(ox + 20, box-y, str(w), size: 14.5pt, style: "italic")
    }
  }
  txt(745, 360, [(b)], size: 15pt)
})
