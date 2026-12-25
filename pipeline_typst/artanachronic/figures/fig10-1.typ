// =====================================================================
// 图 10-1 —— 展厅内景：墙上悬挂一幅黑白风景摄影，左侧沿墙排列
// 一长串小型墙面展签（剧照式灰阶示意近似）。
// 原图：figures/fig10-1.png（769×542 px）
// 说明：照片内容（约塞米蒂半圆丘与松树）与墙面小字以灰阶矢量示意，
// 透视位置、展厅结构与展签排布与原图对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 769
#let H = 542
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let WALL = rgb("#eceae8")
#let FLOOR = rgb("#b9b7b4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: WALL, stroke: none)

  // ---------- 展厅墙面与地面 ----------
  // 左墙（透视收窄）与右墙（正面）
  draw.line(P(0, 60), P(410, 0), P(470, 0), P(470, 420), P(0, 520), close: true, fill: rgb("#e8e6e3"), stroke: none)
  draw.line(P(470, 0), P(769, 0), P(769, 430), P(470, 420), close: true, fill: rgb("#ecebe9"), stroke: none)
  // 踢脚线
  draw.line(P(0, 510), P(470, 418), P(769, 428), stroke: 2.2pt + rgb("#c9c7c4"))
  // 地面
  draw.line(P(0, 520), P(470, 422), P(769, 432), P(769, 542), P(0, 542), close: true, fill: FLOOR, stroke: none)
  // 地板反光与接缝
  draw.line(P(0, 524), P(300, 542), stroke: 0.5pt + rgb("#a5a3a0"))
  draw.line(P(0, 536), P(180, 542), stroke: 0.5pt + rgb("#a5a3a0"))
  // 顶部天花板灯带
  draw.line(P(0, 0), P(120, 0), P(70, 34), P(0, 52), close: true, fill: rgb("#f6f5f4"), stroke: none)
  draw.line(P(4, 8), P(96, 8), stroke: 0.6pt + rgb("#d9d7d4"))

  // ---------- 左侧墙面长串小展签 ----------
  // 沿透视方向排列的小型白色标签卡（含几行小字）
  for i in range(0, 26) {
    let t = i / 25
    let x = 8 + t * 425
    let y = 338 - t * 86
    let ww = 9 + t * 3
    let hh = 12 + t * 5
    draw.rect(P(x, y), P(x + ww, y + hh), fill: rgb("#fbfaf9"), stroke: 0.25pt + rgb("#d5d3d0"))
    for k in range(0, 4) {
      draw.line(P(x + 1.2, y + 2.4 + k * 2.6), P(x + ww - 1.2, y + 2.4 + k * 2.6), stroke: 0.2pt + rgb("#a9a7a4"))
    }
  }
  // 中部偏左几个竖长标签
  for (x, y, hh) in ((232, 380, 52), (242, 388, 44)) {
    draw.rect(P(x, y), P(x + 8, y + hh), fill: rgb("#fbfaf9"), stroke: 0.25pt + rgb("#d5d3d0"))
    for k in range(0, 9) {
      draw.line(P(x + 1.2, y + 3 + k * 5), P(x + 6.8, y + 3 + k * 5), stroke: 0.2pt + rgb("#a9a7a4"))
    }
  }

  // ---------- 右侧大幅黑白摄影（约塞米蒂风景） ----------
  // 相纸外框（透视四边形）
  let photo = ((466, 78), (700, 24), (700, 478), (466, 420))
  draw.line(..photo.map(((x, y)) => P(x, y)), close: true, fill: rgb("#dedddb"), stroke: 0.4pt + rgb("#b9b7b4"))
  // 天空（浅灰）
  draw.line(P(468, 78), P(698, 26), P(698, 250), P(468, 262), close: true, fill: rgb("#d6d4d1"), stroke: none)
  // 山体（花岗岩崖壁）
  draw.line(P(480, 262), P(520, 205), P(562, 190), P(588, 205), P(606, 198), P(628, 214), P(650, 206), P(670, 240), P(684, 300), P(684, 360), P(480, 350), close: true, fill: rgb("#8e8c89"), stroke: none)
  // 崖壁受光面与阴影
  draw.line(P(520, 210), P(556, 200), P(580, 220), P(572, 300), P(528, 288), close: true, fill: rgb("#b7b5b2"), stroke: none)
  draw.line(P(606, 204), P(644, 214), P(662, 262), P(650, 316), P(614, 300), close: true, fill: rgb("#c2c0bd"), stroke: none)
  draw.line(P(578, 220), P(600, 232), P(598, 300), P(578, 296), close: true, fill: rgb("#676563"), stroke: none)
  // 山坡碎石
  draw.line(P(480, 262), P(560, 330), P(690, 300), P(690, 372), P(480, 356), close: true, fill: rgb("#a6a4a1"), stroke: none)
  // 树林（深色团块）
  for (cx, cy, r) in ((500, 330, 34), (540, 348, 30), (590, 340, 28), (644, 352, 32), (674, 380, 26), (500, 390, 28), (560, 386, 30)) {
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#4a4846"), stroke: none)
  }
  for (cx, cy, r) in ((486, 352, 24), (548, 376, 26), (612, 370, 26), (660, 398, 24)) {
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#333230"), stroke: none)
  }
  // 倒下的树干与前景草地
  draw.line(P(470, 404), P(640, 392), P(690, 408), P(560, 420), P(470, 418), close: true, fill: rgb("#777573"), stroke: none)
  draw.line(P(474, 400), P(560, 388), P(640, 392), stroke: 4pt + rgb("#a3a19e"))
  // 照片顶部松枝剪影
  draw.line(P(466, 90), P(530, 110), P(600, 100), stroke: 5pt + rgb("#3b3a38"))
  draw.line(P(520, 104), P(556, 130), stroke: 2pt + rgb("#3b3a38"))
  draw.line(P(620, 58), P(700, 94), stroke: 3pt + rgb("#3b3a38"))
  draw.line(P(644, 78), P(684, 112), stroke: 2pt + rgb("#3b3a38"))

  // 右下角细小展签
  draw.rect(P(712, 430), P(742, 438), fill: rgb("#fbfaf9"), stroke: 0.25pt + rgb("#d5d3d0"))
  draw.line(P(714, 433), P(740, 433), stroke: 0.3pt + rgb("#9a9896"))
  draw.line(P(714, 436), P(736, 436), stroke: 0.3pt + rgb("#9a9896"))
})
