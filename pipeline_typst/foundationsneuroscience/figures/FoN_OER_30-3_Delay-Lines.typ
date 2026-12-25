// ============================================================
//  图：延迟线与重合检测（FoN_OER_30-3_Delay-Lines，1281x~700）
//  6 个面板：声源在左/右/正中时，双耳到达时间不同；信号沿不同长度
//  的延迟线传到三个重合检测神经元，仅当两路同时到达时该神经元放电。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 耳图标（简化为粉色耳廓 + 黑色螺旋）
#let ear(cx, cy) = {
  draw.bezier(P(cx - 22, cy - 10), P(cx - 10, cy - 35), P(cx - 20, cy - 25), P(cx - 14, cy - 32), stroke: 1.8pt + black)
  draw.bezier(P(cx - 10, cy - 35), P(cx + 8, cy - 30), P(cx, cy - 36), P(cx + 6, cy - 34), stroke: 1.8pt + black)
  draw.bezier(P(cx + 8, cy - 30), P(cx + 6, cy - 5), P(cx + 12, cy - 18), P(cx + 8, cy - 10), stroke: 1.8pt + black)
  draw.bezier(P(cx + 6, cy - 5), P(cx - 8, cy + 8), P(cx, cy), P(cx - 6, cy + 4), stroke: 1.8pt + black)
  draw.bezier(P(cx - 8, cy + 8), P(cx - 22, cy - 10), P(cx - 18, cy + 2), P(cx - 22, cy - 4), stroke: 1.8pt + black)
  // 耳蜗（下方螺旋）
  draw.circle(P(cx, cy + 28), radius: 16 * u, fill: white, stroke: 1.8pt + black)
  draw.arc(P(cx, cy + 28), start: 0deg, stop: 330deg, radius: 10 * u, stroke: 1.6pt + black)
  draw.arc(P(cx, cy + 28), start: 0deg, stop: 300deg, radius: 5 * u, stroke: 1.4pt + black)
}
// 铃铛图标
#let bell(cx, cy) = {
  draw.bezier(P(cx - 12, cy + 6), P(cx - 12, cy - 12), P(cx - 14, cy - 2), P(cx - 14, cy - 10), stroke: 1.6pt + black)
  draw.bezier(P(cx - 12, cy - 12), P(cx + 12, cy - 12), P(cx, cy - 16), P(cx + 8, cy - 14), stroke: 1.6pt + black)
  draw.bezier(P(cx + 12, cy - 12), P(cx + 12, cy + 6), P(cx + 14, cy - 10), P(cx + 14, cy - 2), stroke: 1.6pt + black)
  draw.line(P(cx - 12, cy + 6), P(cx + 12, cy + 6), stroke: 1.6pt + black)
  draw.circle(P(cx, cy + 10), radius: 3 * u, fill: black, stroke: none)
  draw.line(P(cx, cy - 12), P(cx, cy - 16), stroke: 1.4pt + black)
}
// 面板：x0,y0 左上；sc 声源（-1 左，1 右，0 双边）；spike 尖峰所在（left/right）
#let panel(x0, y0, sc, e1: false, e2: false, e3: false, both: false) = {
  // 左耳与右耳
  ear(x0 + 40, y0 + 55)
  ear(x0 + 330, y0 + 55)
  // 听觉线
  draw.line(P(x0 + 60, y0 + 78), P(x0 + 120, y0 + 78), stroke: 1.8pt + black)
  draw.line(P(x0 + 120, y0 + 78), P(x0 + 120, y0 + 24), stroke: 1.8pt + black)
  draw.line(P(x0 + 120, y0 + 24), P(x0 + 180, y0 + 24), stroke: 1.8pt + black)
  draw.line(P(x0 + 120, y0 + 78), P(x0 + 120, y0 + 132), stroke: 1.8pt + black)
  draw.line(P(x0 + 120, y0 + 132), P(x0 + 180, y0 + 132), stroke: 1.8pt + black)
  draw.line(P(x0 + 120, y0 + 78), P(x0 + 180, y0 + 78), stroke: 1.8pt + black)
  draw.line(P(x0 + 310, y0 + 78), P(x0 + 240, y0 + 78), stroke: 1.8pt + black)
  draw.line(P(x0 + 240, y0 + 78), P(x0 + 240, y0 + 24), stroke: 1.8pt + black)
  draw.line(P(x0 + 240, y0 + 24), P(x0 + 300, y0 + 24), stroke: 1.8pt + black)
  draw.line(P(x0 + 240, y0 + 78), P(x0 + 240, y0 + 132), stroke: 1.8pt + black)
  draw.line(P(x0 + 240, y0 + 132), P(x0 + 300, y0 + 132), stroke: 1.8pt + black)
  draw.line(P(x0 + 240, y0 + 24), P(x0 + 240, y0 + 132), stroke: 1.8pt + black)
  // 三只重合检测神经元（圆圈）
  draw.circle(P(x0 + 180, y0 + 24), radius: 10 * u, fill: white, stroke: 1.8pt + black)
  draw.circle(P(x0 + 180, y0 + 78), radius: 10 * u, fill: white, stroke: 1.8pt + black)
  draw.circle(P(x0 + 180, y0 + 132), radius: 10 * u, fill: white, stroke: 1.8pt + black)
  // 声源（铃铛与箭头）
  if sc == -1 {
    bell(x0 + 110, y0 - 18)
    draw.line(P(x0 + 100, y0 - 10), P(x0 + 20, y0 + 20), stroke: 1.8pt + black)
  } else if sc == 1 {
    bell(x0 + 260, y0 - 18)
    draw.line(P(x0 + 270, y0 - 10), P(x0 + 350, y0 + 20), stroke: 1.8pt + black)
  } else {
    bell(x0 + 185, y0 - 18)
    draw.line(P(x0 + 175, y0 - 10), P(x0 + 60, y0 + 10), stroke: 1.8pt + black)
    draw.line(P(x0 + 195, y0 - 10), P(x0 + 310, y0 + 10), stroke: 1.8pt + black)
  }
  // 尖峰（红/橙）与重合星爆
  let spike(x, y, col) = draw.line(P(x - 14, y + 4), P(x - 8, y - 8), P(x, y + 4), P(x + 8, y - 10), P(x + 14, y + 4), stroke: 1.8pt + col)
  if both {
    spike(x0 + 150, y0 + 40, rgb("#c03030"))
    spike(x0 + 175, y0 + 40, rgb("#e8a030"))
    // 星爆
    for i in range(8) {
      let a = i * 45deg
      draw.line(P(x0 + 168, y0 + 58), P(x0 + 168 + calc.cos(a) * 26, y0 + 58 + calc.sin(a) * 26), stroke: 2pt + rgb("#e8a030"))
    }
    draw.circle(P(x0 + 168, y0 + 58), radius: 10 * u, fill: rgb("#e8a030"), stroke: 1.4pt + black)
  } else if e1 {
    spike(x0 + 150, y0 + 100, rgb("#c03030"))
    spike(x0 + 190, y0 + 80, rgb("#e8a030"))
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // 面板布局：两列三行
  panel(0, 50, -1, e1: true)
  panel(620, 50, 0, e1: true)
  draw.line(P(20, 250), P(560, 250), stroke: 1pt + rgb("#888888"))
  draw.line(P(640, 250), P(1220, 250), stroke: 1pt + rgb("#888888"))
  panel(0, 300, -1, both: true)
  panel(620, 300, 0, both: true)
  draw.line(P(20, 490), P(560, 490), stroke: 1pt + rgb("#888888"))
  draw.line(P(640, 490), P(1220, 490), stroke: 1pt + rgb("#888888"))
  panel(0, 540, 0, both: true)
  panel(620, 540, 0, both: true)

  // 中央时间轴
  draw.line(P(590, 20), P(590, 660), stroke: 2.2pt + black)
  draw.line(P(575, 640), P(605, 640), stroke: 2.2pt + black)
  draw.line(P(575, 640), P(590, 665), stroke: 2.2pt + black)
  draw.line(P(605, 640), P(590, 665), stroke: 2.2pt + black)
  T(P(590, 15), [时间], size: 16pt)
})
