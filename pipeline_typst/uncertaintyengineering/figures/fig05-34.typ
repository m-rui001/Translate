// =====================================================================
// 图 5.34 —— 轴向加载管件/模具/传感夹紧装置与力测量布置（灰度示意近似）
// 原图：figures/fig05-34.png（919×457）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 919
#let H = 457
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 8pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 水平渐变圆柱（分段灰度条模拟金属高光）
#let cyl(x0, x1, cy, half, n: 12) = {
  for k in range(n) {
    let t = k / (n - 1)
    let off = (t - 0.5) * 2 * half
    let g = int(150 + 90 * calc.sin(t * 180deg))
    draw.rect(
      P(x0, cy + off), P(x1, cy + off + 2 * half / (n - 1)),
      fill: rgb(g, g, g), stroke: none,
    )
  }
}
// 竖直渐变圆柱（沿 x 方向）
#let vcyl(x0, x1, y0, y1, n: 12) = {
  for k in range(n) {
    let t = k / (n - 1)
    let xx = x0 + t * (x1 - x0)
    let g = int(140 + 90 * calc.sin(t * 180deg))
    draw.rect(P(xx, y0), P(xx + (x1 - x0) / (n - 1) + 1, y1), fill: rgb(g, g, g), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 金属管（左侧水平圆柱）----------
  draw.rect(P(10, 132), P(452, 204), fill: rgb("#b0b0b0"), stroke: none)
  draw.rect(P(10, 132), P(452, 146), fill: rgb("#9a9a9a"), stroke: none)
  draw.rect(P(10, 150), P(452, 160), fill: rgb("#c8c8c8"), stroke: none)
  draw.rect(P(10, 176), P(452, 192), fill: rgb("#8f8f8f"), stroke: none)
  draw.rect(P(10, 194), P(452, 204), fill: rgb("#777777"), stroke: none)
  // 管上轴向力箭头（指向左）
  draw.line(P(180, 166), P(112, 166), stroke: st(1.6pt, black), mark: (end: "stealth", fill: black, scale: 0.5))
  txt(196, 166, [$F_"ax"$], size: 12pt)

  // ---------- 模具（上下两块，带双向箭头）----------
  draw.line(P(150, 78), P(330, 78), P(356, 116), P(126, 116), close: true, fill: rgb("#a8a8a8"), stroke: st(0.8pt, rgb("#555555")))
  draw.line(P(140, 96), P(342, 96), stroke: st(0.6pt, rgb("#666666")))
  draw.line(P(135, 250), P(352, 250), P(330, 292), P(150, 292), close: true, fill: rgb("#a8a8a8"), stroke: st(0.8pt, rgb("#555555")))
  draw.line(P(144, 270), P(340, 270), stroke: st(0.6pt, rgb("#666666")))
  // 模具双向箭头
  for cy in (78, 286) {
    let y0 = if cy < 150 { 82 } else { 256 }
    let y1 = if cy < 150 { 112 } else { 286 }
    draw.line(P(235, y0), P(235, y1), stroke: st(2pt, white), mark: (start: "stealth", end: "stealth", fill: white, scale: 0.55))
  }
  txt(235, 46, [模具], size: 11pt)
  draw.line(P(235, 58), P(235, 78), stroke: st(0.7pt, black))

  // ---------- 集成力换能器 ----------
  draw.rect(P(322, 140), P(408, 202), fill: rgb("#b8b8b8"), stroke: st(0.7pt, rgb("#555555")), radius: 2pt)
  draw.rect(P(330, 150), P(392, 192), fill: rgb("#6e6e6e"), stroke: st(0.5pt, rgb("#333333")), radius: 2pt)
  draw.rect(P(348, 158), P(384, 184), fill: rgb("#d0d0d0"), stroke: none)
  draw.circle(P(360, 171), radius: 3 * u, fill: rgb("#333333"), stroke: none)
  // 换能器右侧过渡小管
  draw.rect(P(408, 158), P(440, 192), fill: rgb("#9a9a9a"), stroke: st(0.6pt, rgb("#555555")))
  draw.circle(P(423, 172), radius: 4 * u, fill: rgb("#c8c8c8"), stroke: st(0.6pt, rgb("#555555")))
  // 标注与引线
  txt(368, 306, [集成力], size: 11pt)
  txt(368, 332, [换能器], size: 11pt)
  txt(486, 326, [$(F_"ax,tube" )$], size: 11pt)
  draw.line(P(372, 292), P(372, 202), stroke: st(0.7pt, black))

  // ---------- 右侧夹紧与测量段 ----------
  // 大夹块
  vcyl(456, 536, 68, 368)
  draw.line(P(456, 68), P(456, 368), stroke: st(0.6pt, rgb("#555555")))
  draw.line(P(536, 68), P(536, 368), stroke: st(0.6pt, rgb("#555555")))
  // 中间连接块与细轴
  draw.rect(P(536, 58), P(642, 402), fill: rgb("#8f8f8f"), stroke: st(0.6pt, rgb("#555555")))
  draw.rect(P(556, 96), P(632, 202), fill: rgb("#a2a2a2"), stroke: st(0.5pt, rgb("#666666")))
  draw.rect(P(556, 246), P(632, 352), fill: rgb("#a2a2a2"), stroke: st(0.5pt, rgb("#666666")))
  // 长轴段
  vcyl(642, 842, 95, 372)
  draw.line(P(642, 95), P(842, 95), stroke: st(0.6pt, rgb("#555555")))
  draw.line(P(642, 372), P(842, 372), stroke: st(0.6pt, rgb("#555555")))
  // 末端大法兰
  draw.rect(P(842, 60), P(906, 410), fill: rgb("#9a9a9a"), stroke: st(0.7pt, rgb("#555555")))
  draw.rect(P(842, 60), P(906, 74), fill: rgb("#b8b8b8"), stroke: none)
  // 夹紧段与轴段上的传感器窗口/应变片
  draw.rect(P(668, 78), P(780, 96), fill: rgb("#3a3a3a"), stroke: none)
  draw.rect(P(676, 82), P(700, 92), fill: rgb("#d0d0d0"), stroke: none)
  draw.circle(P(738, 86), radius: 3 * u, fill: rgb("#c8c8c8"), stroke: none)
  txt(752, 122, [$F_"ax,clamping,1"$], size: 10pt)
  draw.rect(P(668, 276), P(780, 304), fill: rgb("#3a3a3a"), stroke: none)
  draw.rect(P(676, 284), P(700, 296), fill: rgb("#d0d0d0"), stroke: none)
  draw.circle(P(738, 290), radius: 3 * u, fill: rgb("#c8c8c8"), stroke: none)
  txt(752, 328, [$F_"ax,clamping,2"$], size: 10pt)
  // 轴中部测量节点（小方块）
  draw.rect(P(704, 164), P(722, 182), fill: rgb("#5a5a5a"), stroke: none)
  // 夹紧标注
  txt(480, 34, [传感夹紧], size: 11pt)
  draw.line(P(480, 46), P(480, 90), stroke: st(0.7pt, black))

  // ---------- 运动方向符号（法兰处）----------
  draw.line(P(882, 120), P(882, 250), stroke: st(1.4pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.4))
  draw.circle(P(882, 185), radius: 14 * u, fill: white, stroke: st(1.2pt, black))
  draw.line(P(882, 170), P(882, 200), stroke: st(1.2pt, black))
  // 运动方向（水平箭头）
  draw.line(P(880, 185), P(918, 185), stroke: st(1.4pt, black), mark: (end: "stealth", fill: black, scale: 0.45))

  // ---------- 左侧文字标注 ----------
  txt(62, 300, [管状], size: 11pt)
  txt(62, 326, [结构], size: 11pt)
  draw.line(P(62, 282), P(62, 206), stroke: st(0.7pt, black))
  txt(126, 326, [金属], size: 11pt)
  draw.line(P(126, 312), P(126, 206), stroke: st(0.7pt, black))

  // ---------- 右下角图例 ----------
  // 运动方向符号
  draw.line(P(620, 352), P(620, 392), stroke: st(1.2pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.35))
  draw.line(P(620, 372), P(656, 372), stroke: st(1.2pt, black), mark: (end: "stealth", fill: black, scale: 0.4))
  txt(688, 374, [运动方向], size: 11pt)
  // 应变片（空心圆）
  draw.circle(P(604, 412), radius: 4 * u, fill: white, stroke: st(0.8pt, black))
  txt(630, 412, [应变片], size: 11pt, anchor: "west")
  // 测量节点（实心圆）
  draw.circle(P(604, 438), radius: 4.5 * u, fill: rgb("#333333"), stroke: none)
  txt(630, 438, [测量节点], size: 11pt, anchor: "west")
})
