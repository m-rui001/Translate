// ============================================================
// 图 12-7：电影《Storks》角色头发 B 样条建模的亚帧快速运动
// 原图 ch12_fig07.png（849×212）：三块并排渲染画面（左/右为清晰帧，
// 中间为快门内运动模糊帧）：灰度棚拍背景、深灰地面，主体为蓬乱的
// 卷曲发丝团（左、右为同一帧的两个渲染结果，中间为模糊参考）。
// 渲染画面为矢量示意近似；底部为深绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 212pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 椭圆
#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt) = {
  let pts = ()
  for i in range(22) {
    let t = i / 22 * 2 * calc.pi
    pts += (P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
// 一条卷曲发丝（小弧线）
#let curl(x, y, r, a0, sweep, col, w) = {
  let pts = ()
  for k in range(7) {
    let a = (a0 + sweep * k / 6) * calc.pi / 180
    pts += (P(x + r * calc.cos(a), y + r * calc.sin(a)),)
  }
  draw.catmull(..pts, stroke: (paint: col, thickness: w, cap: "round"))
}

// 清晰帧的发丝团（面板左上角 ox，宽约 262，高约 150）
#let hair-frame(ox) = {
  // 背景浅灰棚拍渐变（整块面板矩形）
  draw.rect(P(ox, 15), P(ox + 262, 163), fill: rgb(196, 196, 196), stroke: none)
  for i in range(7) {
    let t = i / 6
    draw.rect(P(ox, 15 + t * 17), P(ox + 262, 15 + (t + 1) * 17), fill: rgb(int(196 + 30 * t), int(196 + 30 * t), int(196 + 30 * t)), stroke: none)
  }
  // 地面深灰带
  draw.rect(P(ox, 136), P(ox + 262, 163), fill: rgb(84, 84, 84), stroke: none)
  draw.rect(P(ox, 136), P(ox + 262, 142), fill: rgb(104, 104, 104), stroke: none)
  // 发丝团基座暗块
  oval(ox + 150, 112, 92, 36, rgb(58, 58, 58))
  oval(ox + 196, 96, 52, 40, rgb(66, 66, 66))
  oval(ox + 96, 108, 48, 34, rgb(70, 70, 70))
  // 大量深灰卷曲发束（确定性伪随机分布）
  for i in range(150) {
    let fx = calc.rem(i * 0.6180339887 + 0.07, 1)
    let fy = calc.rem(i * 0.7548776662 + 0.23, 1)
    let x = ox + 34 + fx * 220
    let y = 42 + fy * 100
    // 限制在发团椭圆内
    if ((x - ox - 146) / 118) * ((x - ox - 146) / 118) + ((y - 100) / 54) * ((y - 100) / 54) < 1.1 {
      let r = 7 + 10 * fy
      let tone = 36 + 44 * fx
      curl(x, y, r, i * 47, 130 + 80 * fy, rgb(int(tone), int(tone), int(tone)), 2.2pt + 2.4pt * fx)
    }
  }
  // 中部偏右的竖向亮发丝簇（浅灰细丝）
  for i in range(26) {
    let x = ox + 146 + i * 3.8 + 3 * calc.sin(i * 1.7)
    let y0 = 34 + 8 * calc.sin(i * 0.9)
    let y1 = 136 + 8 * calc.cos(i * 1.1)
    draw.catmull(P(x, y0), P(x + 5 * calc.sin(i * 1.3), (y0 + y1) / 2), P(x - 4 * calc.sin(i), y1),
      stroke: (paint: rgb(int(150 + 20 * calc.sin(i * 2.1)), 150, 150), thickness: 1.8pt, cap: "round"))
  }
  // 右上斜伸的两绺长发（一直伸到面板右上角）
  for i in range(10) {
    let x0 = ox + 220 + i * 3
    let y0 = 42 + 4 * calc.sin(i)
    draw.catmull(P(x0, y0), P(ox + 246, 22 + i * 2), P(ox + 276, 4 + i * 3),
      stroke: (paint: rgb(96, 96, 96), thickness: 2.2pt, cap: "round"))
  }
  // 左侧伸出的细发丝
  for i in range(12) {
    let y = 80 + i * 4
    draw.catmull(P(ox + 42, y), P(ox + 24, y + 6 * calc.sin(i * 1.7)), P(ox + 6, y + 10 * calc.sin(i * 2.3)),
      stroke: (paint: rgb(72, 72, 72), thickness: 1.8pt, cap: "round"))
  }
  // 底部与地面接触的阴影
  oval(ox + 150, 142, 88, 12, rgb(40, 40, 40))
}

// 中间模糊帧（运动模糊：多层半透明灰团沿竖直方向拖影）
#let hair-blur(ox) = {
  draw.rect(P(ox, 15), P(ox + 262, 163), fill: rgb(200, 200, 200), stroke: none)
  for i in range(7) {
    let t = i / 6
    draw.rect(P(ox, 15 + t * 17), P(ox + 262, 15 + (t + 1) * 17), fill: rgb(int(200 + 24 * t), int(200 + 24 * t), int(200 + 24 * t)), stroke: none)
  }
  draw.rect(P(ox, 136), P(ox + 262, 163), fill: rgb(100, 100, 100), stroke: none)
  draw.rect(P(ox, 136), P(ox + 262, 146), fill: rgb(142, 142, 142), stroke: none)
  // 模糊主体：由多层半透明深灰矩形/椭圆叠出竖向拖影
  for i in range(26) {
    let t = i / 25
    let x = ox + 46 + t * 162
    let w = 24 + 18 * calc.sin(i * 1.3)
    let top = 30 + 8 * calc.sin(i * 0.9)
    let bot = 140 + 10 * calc.cos(i * 1.1)
    let col = rgb(int(96 + 14 * calc.sin(i * 1.7)), 96, 96, 95)
    draw.rect(P(x, top), P(x + w, bot), fill: col, stroke: none, radius: 10pt)
  }
  // 中央较亮区与暗核
  oval(ox + 140, 96, 84, 44, rgb(70, 70, 70, 120))
  oval(ox + 160, 74, 56, 24, rgb(128, 128, 128, 110))
  oval(ox + 120, 112, 76, 22, rgb(84, 84, 84, 120))
  // 竖向拉长的亮暗条纹
  for i in range(18) {
    let x = ox + 70 + i * 8.6 + 4 * calc.sin(i * 1.3)
    let col = if calc.rem(i, 2) == 0 { rgb(56, 56, 56, 90) } else { rgb(168, 168, 168, 75) }
    draw.line(P(x, 34 + 6 * calc.sin(i)), P(x + 4 * calc.sin(i * 2), 136), stroke: (paint: col, thickness: 5pt))
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 212), fill: white, stroke: none)

  // 三个并排面板：x 25..287、293..555、561..823，y 15..163
  hair-frame(24)
  hair-blur(292)
  hair-frame(560)

  // 底部深绿色分隔线
  draw.line(P(14, 197), P(836, 197), stroke: 5pt + rgb(0, 71, 49))
})
