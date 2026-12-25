// =====================================================================
// 图 2.3  惯性测量数据（加速度计/陀螺仪）上的滑动窗口与数据丢失
// 原图：fig_2_3.png（621×897 px）。三个子图：
// 上：两种数据丢失（完全丢失/部分丢失，红色虚线框）；
// 中：两个不重叠窗口；下：两个重叠窗口。多通道波形为合成近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 621
#let H = 897
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let channels = (rgb("#1f6fb5"), rgb("#d02020"), rgb("#2f9a5a"))

#let wave(fn, X, Y, n: 200) = {
  let pts = ()
  for i in range(n + 1) { pts.push(P(X(i / n), Y(fn(i / n)))) }
  draw.line(..pts, stroke: 0.9pt + black)
}

#canvas({
  draw.rect(P(0, 0), P(621, 897), fill: white, stroke: none)
  // 三个面板的绘图区
  let panels = (
    (y0: 40, y1: 290, gap-full: (0.34, 0.42), gap-part: (0.72, 0.78), win1: none, win2: none),
    (y0: 340, y1: 590, gap-full: none, gap-part: none, win1: (0.18, 0.46), win2: (0.56, 0.84)),
    (y0: 640, y1: 890, gap-full: none, gap-part: none, win1: (0.18, 0.50), win2: (0.40, 0.72)),
  )
  for (pi, pn) in panels.enumerate() {
    let x0 = 62; let pw = 540
    let y0 = pn.y0; let y1 = pn.y1
    // 6 通道波形垂直排列
    for ch in range(6) {
      let cy = y0 + 20 + ch * (y1 - y0 - 30) / 5
      let amp = 13
      let col = if ch == 0 or ch == 3 { channels.at(0) } else if ch == 1 or ch == 4 { channels.at(1) } else { channels.at(2) }
      let pts = ()
      for i in range(0, 241) {
        let t = i / 240
        let wx = x0 + t * pw
        let wy = cy + amp * calc.sin(t * 42 + ch * 1.3) * (0.55 + 0.45 * calc.sin(t * 9 + ch)) + 5 * calc.sin(t * 120 + ch * 2)
        // 数据丢失区间置空
        let lost = false
        if pn.gap-full != none and t >= pn.gap-full.at(0) and t <= pn.gap-full.at(1) { lost = true }
        if pn.gap-part != none and t >= pn.gap-part.at(0) and t <= pn.gap-part.at(1) and calc.rem(i, 2) == 0 { lost = true }
        if not lost { pts.push(P(wx, wy)) }
      }
      // 分段绘制（遇到丢失断开）
      let seg = ()
      for p in pts {
        if seg.len() > 0 and (p.at(0) - seg.at(seg.len() - 1).at(0)) > 8 * u {
          draw.line(..seg, stroke: 0.9pt + col)
          seg = ()
        }
        seg.push(p)
      }
      if seg.len() > 1 { draw.line(..seg, stroke: 0.9pt + col) }
    }
    // 丢失区间红色虚线框
    if pn.gap-full != none {
      let (a, b) = pn.gap-full
      draw.rect(P(x0 + a * pw, y0 + 4), P(x0 + b * pw, y1 - 4), fill: none, stroke: (paint: channels.at(1), thickness: 1.2pt, dash: "dashed"))
    }
    if pn.gap-part != none {
      let (a, b) = pn.gap-part
      draw.rect(P(x0 + a * pw, y0 + 4), P(x0 + b * pw, y1 - 4), fill: none, stroke: (paint: channels.at(1), thickness: 1.2pt, dash: "dashed"))
    }
    // 滑动窗口（蓝色/黑色虚框）
    for (wi, w) in (pn.win1, pn.win2).enumerate() {
      if w != none {
        let (a, b) = w
        draw.rect(P(x0 + a * pw, y0 + 4), P(x0 + b * pw, y1 - 4), fill: (if wi == 0 { channels.at(0).transparentize(88%) } else { channels.at(2).transparentize(88%) }), stroke: (paint: channels.at(0), thickness: 1.4pt, dash: "dashed"))
      }
    }
  }
  // 顶图说明
  draw.content(P(330, 20), text(size: 9pt)[（1）传感器数据丢失（2）部分数据丢失], anchor: "center")
})
