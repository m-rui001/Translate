// ============================================================
// 图 24-16：TAA 下 16 spp 阴影的三幅对比（白噪声 / 蓝噪声+蓝噪声掩码 /
// 蓝噪声+IGN 掩码）；每幅为深色光泽棋盘格地面上一列彩色光泽小球
// （黄、蓝、绿、红、洋红）与右上方白球，左下角黄色方框内为 +1 档曝光
// 插图与一个黄色小方框。顶部残留正文末句，底部深绿色分隔线。
// 渲染画面为矢量示意近似（保留球列位置、配色、高光与暗色棋盘格背景）。
// ============================================================
#set page(width: 885pt, height: 413pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt, rot: 0deg) = {
  let a = rot.rad()
  let pts = ()
  for i in range(22) {
    let t = i / 22 * 2 * calc.pi
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts += (P(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
#let poly(pts, fill, stroke: none, w: 1pt) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.line(..q, close: true, fill: fill, stroke: if stroke == none { none } else { w + stroke })
}

// 光泽小球：底色 + 右下暗部 + 左上高光
#let ball(cx, cy, r, col) = {
  // 地面投影（右下方的柔和暗影）
  oval(cx + r * 0.65, cy + r * 0.82, r * 1.15, r * 0.42, rgb(12, 11, 10, 150), rot: 22deg)
  oval(cx + r * 0.42, cy + r * 0.55, r * 0.9, r * 0.3, rgb(16, 14, 12, 120), rot: 18deg)
  draw.circle(P(cx, cy), radius: r, fill: col, stroke: none)
  // 右下暗部
  draw.circle(P(cx + r * 0.22, cy + r * 0.24), radius: r * 0.72, fill: color.darken(col, 38%), stroke: none)
  // 左上受光
  draw.circle(P(cx - r * 0.24, cy - r * 0.26), radius: r * 0.56, fill: color.lighten(col, 14%), stroke: none)
  // 镜面高光
  draw.circle(P(cx - r * 0.36, cy - r * 0.38), radius: r * 0.22, fill: rgb(250, 250, 246, 220), stroke: none)
  draw.circle(P(cx - r * 0.16, cy - r * 0.52), radius: r * 0.10, fill: rgb(255, 255, 255, 200), stroke: none)
}

// 一幅渲染面板（x0 左缘，noise 为噪声点数量）
#let panel(x0, noise) = {
  let y0 = 102
  let w = 260
  let h = 262
  // 暗色光泽地面底
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb(38, 35, 32), stroke: none)
  // 斜向棋盘格（浅色高光区与深色格交替；用带透视的四边形）
  // 远处/右上方的亮区（米灰色反光）
  poly(((x0 + 132, y0), (x0 + 260, y0), (x0 + 260, y0 + 196), (x0 + 196, y0 + 178), (x0 + 160, y0 + 96)),
    rgb(116, 108, 96))
  poly(((x0 + 168, y0), (x0 + 232, y0), (x0 + 250, y0 + 110), (x0 + 190, y0 + 92)),
    rgb(160, 150, 132))
  // 棋盘格浅色块（沿左上→右下斜向排布）
  let lightc = rgb(116, 108, 96)
  let midc = rgb(92, 86, 78)
  let darkc = rgb(30, 28, 26)
  // 左上大块亮格
  poly(((x0, y0 + 34), (x0 + 86, y0), (x0 + 146, y0), (x0 + 60, y0 + 58), (x0 + 84, y0 + 96), (x0, y0 + 132)), lightc)
  // 中上部亮格
  poly(((x0 + 128, y0 + 50), (x0 + 218, y0 + 82), (x0 + 170, y0 + 140), (x0 + 96, y0 + 102)), rgb(108, 101, 92))
  // 右下亮格
  poly(((x0 + 170, y0 + 152), (x0 + 260, y0 + 176), (x0 + 260, y0 + 262), (x0 + 152, y0 + 262), (x0 + 142, y0 + 206)), rgb(112, 104, 94))
  // 左下深色格
  poly(((x0, y0 + 148), (x0 + 72, y0 + 112), (x0 + 112, y0 + 172), (x0 + 40, y0 + 226), (x0, y0 + 212)), darkc)
  // 中下深色格
  poly(((x0 + 104, y0 + 122), (x0 + 166, y0 + 150), (x0 + 132, y0 + 198), (x0 + 74, y0 + 170)), rgb(46, 42, 38))
  // 暗色棋盘格上的柔和高光（右上角灯）
  oval(x0 + 214, y0 + 42, 54, 34, rgb(196, 184, 162, 150), rot: 18deg)
  oval(x0 + 190, y0 + 30, 34, 18, rgb(226, 214, 190, 140), rot: 18deg)
  // 左上角暗柔影
  oval(x0 + 30, y0 + 20, 46, 22, rgb(22, 20, 18, 130))
  // 球列：黄、蓝、绿、红、洋红（沿斜线排列） + 右上白球
  ball(x0 + 60, y0 + 64, 17, rgb(232, 206, 34))   // 黄
  ball(x0 + 82, y0 + 102, 16, rgb(24, 62, 210))   // 蓝
  ball(x0 + 104, y0 + 132, 16, rgb(28, 176, 44))  // 绿
  ball(x0 + 132, y0 + 170, 18, rgb(218, 22, 26))  // 红
  ball(x0 + 164, y0 + 204, 18, rgb(206, 36, 160)) // 洋红
  ball(x0 + 204, y0 + 64, 14, rgb(242, 240, 234)) // 白
  // 洋红球下方的长投影
  oval(x0 + 182, y0 + 236, 40, 12, rgb(12, 10, 10, 160), rot: 26deg)

  // 左下角 +1 档曝光插图（黄框，内为提亮的地面灰斑）
  draw.rect(P(x0 + 10, y0 + 204), P(x0 + 82, y0 + 260), fill: rgb(144, 140, 132), stroke: 1.5pt + rgb(214, 194, 70))
  oval(x0 + 48, y0 + 234, 20, 16, rgb(96, 94, 90, 170))
  oval(x0 + 70, y0 + 252, 14, 8, rgb(72, 70, 68, 160))
  // 黄色小方框（场景中的标记区域）
  draw.rect(P(x0 + 108, y0 + 232), P(x0 + 130, y0 + 256), fill: none, stroke: 1.2pt + rgb(206, 186, 62))

  // 采样噪声点（第一幅白噪声最多，后两幅递减）
  for i in range(noise) {
    let fx = calc.rem(i * 0.6180339887 + 0.13, 1)
    let fy = calc.rem(i * 0.7548776662 + 0.29, 1)
    let x = x0 + 3 + fx * (w - 6)
    let y = y0 + 3 + fy * (h - 6)
    let rad = 0.8 + 1.3 * calc.abs(calc.sin(i * 1.9))
    let c = if calc.rem(i, 3) == 0 { rgb(214, 208, 196) } else if calc.rem(i, 3) == 1 { rgb(80, 76, 70) } else { rgb(152, 146, 134) }
    draw.circle(P(x, y), radius: rad, fill: c, stroke: none)
  }
  // 面板细边
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: none, stroke: 1.2pt + rgb(24, 22, 20))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(885, 413), fill: white, stroke: none)

  // ===== 顶部正文（上方残缺行 + 本行） =====
  draw.content(P(32, 0), anchor: "north-west", box(width: 700pt, height: 7pt, clip: true, align(bottom, text(size: 19pt, fill: rgb(20, 20, 20))[
      properties make it a popular modern choice.
    ])))
  draw.content(P(32, 25), anchor: "west", text(size: 19pt, fill: rgb(20, 20, 20))[
    number. #text(fill: rgb(38, 96, 168))[Figure 24-16] shows a comparison.
  ])

  // ===== 三幅面板：白噪声 / 蓝噪声+蓝噪声掩码 / 蓝噪声+IGN 掩码 =====
  panel(61, 380)
  panel(331, 160)
  panel(597, 80)

  // 底部深绿色分隔线
  draw.line(P(14, 398), P(836, 398), stroke: 5pt + rgb(0, 71, 49))
})
