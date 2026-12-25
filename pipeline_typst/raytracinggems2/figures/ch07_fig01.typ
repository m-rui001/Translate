// ============================================================
// 图 7-1：立方体贴图纹理过滤对比（渲染部分为矢量示意近似）
// (a) SampleLevel 与 (b) SampleGrad 的纹理立方体；红框为差异区域；
// (c) 放大后的差异（黑底绿色噪点）。坐标沿用原图 884×676 像素。
// ============================================================
#set page(width: 884pt, height: 676pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let navy = rgb(28, 52, 96)
#let red = rgb(230, 30, 30)

// 等轴测立方体 + 纹理斑块 + 红框高亮
#let tex-cube(cx, cy, s, highlight-x) = {
  // 顶面
  draw.line(..(P(cx, cy - 82 * s), P(cx + 72 * s, cy - 42 * s), P(cx, cy - 2 * s), P(cx - 72 * s, cy - 42 * s)),
    close: true, fill: rgb(205, 190, 165), stroke: 0.8pt + rgb(90, 80, 65))
  // 左面（棕绿纹理）
  draw.line(..(P(cx - 72 * s, cy - 42 * s), P(cx, cy - 2 * s), P(cx, cy + 82 * s), P(cx - 72 * s, cy + 38 * s)),
    close: true, fill: rgb(118, 122, 74), stroke: 0.8pt + rgb(70, 70, 45))
  // 右面（较暗）
  draw.line(..(P(cx, cy - 2 * s), P(cx + 72 * s, cy - 42 * s), P(cx + 72 * s, cy + 38 * s), P(cx, cy + 82 * s)),
    close: true, fill: rgb(84, 86, 58), stroke: 0.8pt + rgb(55, 55, 35))
  // 纹理色块（顶面与左面）
  for (px, py, rx, ry, col) in (
    (-36, -52, 16, 8, rgb(235, 220, 190)), (8, -46, 18, 7, rgb(170, 80, 60)),
    (-40, -22, 14, 7, rgb(70, 95, 55)), (22, -22, 16, 7, rgb(225, 205, 170)),
    (-48, 8, 14, 12, rgb(152, 160, 90)), (-26, 38, 16, 12, rgb(96, 118, 66)),
    (-48, 30, 12, 10, rgb(210, 190, 155)),
  ) {
    draw.line(..(P(cx + px * s - rx * s, cy + py * s), P(cx + px * s + rx * s, cy + py * s),
                 P(cx + px * s + rx * s, cy + (py + ry) * s), P(cx + px * s - rx * s, cy + (py + ry) * s)),
      close: true, fill: col, stroke: none)
  }
  // 右面的红框（高亮差异区）
  let hx = cx + (highlight-x) * s
  draw.rect(P(hx - 42 * s, cy - 12 * s), P(hx + 34 * s, cy + 32 * s), stroke: 3pt + red, fill: none)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 676), fill: white, stroke: none)

  draw.content(P(14, 18), anchor: "west", text(size: 20pt)[Texture2D.Sample(). Second, the hardware implementation for computing])

  // (a) SampleLevel
  draw.rect(P(20, 52), P(415, 345), fill: navy, stroke: none)
  tex-cube(218, 210, 1.05, 0.24)
  // (b) SampleGrad
  draw.rect(P(435, 52), P(830, 345), fill: navy, stroke: none)
  tex-cube(632, 210, 1.05, 0.24)

  // 面板说明
  draw.content(P(22, 364), anchor: "west", text(size: 13.5pt, style: "italic")[（a）使用光线锥与])
  draw.content(P(22, 381), anchor: "west", text(size: 13.5pt, style: "italic")[Texture2D.SampleLevel()])
  draw.content(P(437, 364), anchor: "west", text(size: 13.5pt, style: "italic")[（b）使用光线锥与])
  draw.content(P(437, 381), anchor: "west", text(size: 13.5pt, style: "italic")[Texture2D.SampleGrad()])

  // (c) 差异放大图：黑底绿色散点
  draw.rect(P(130, 424), P(660, 596), fill: black, stroke: none)
  // 确定性伪随机绿点（两块斜向分布的噪声）
  let seed = 12345
  for k in range(120) {
    let x = 140 + (calc.rem(k * 73 + 17, 500))
    let y = 430 + (calc.rem(k * 41 + 11, 160))
    let band = (x > 250 and x < 470) or (x > 480 and x < 560)
    if band {
      let r = 1.5 + calc.rem(k, 3) * 0.6
      draw.circle(P(x, y), radius: r, fill: rgb(40, 200, 70), stroke: none)
    }
  }
  draw.content(P(396, 614), anchor: "center", text(size: 13pt, style: "italic")[（c）(a) 与 (b) 图像差异的局部放大])

  draw.line(P(14, 652), P(870, 652), stroke: 4pt + rgb(0, 71, 49))
})
