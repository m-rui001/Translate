// ============================================================
// 图 36-7：棋盘格场景中的两件玻璃物体（左：玻璃雕塑立柱；右：玻璃兔）
// 原图 ch36_fig07.png（849×414）：左右两块灰白棋盘格面板（约 6×5 格），
// 棋盘格在玻璃内部发生折射扭曲；左侧为高耸的玻璃柱/棋子状雕塑，
// 右侧为经典玻璃兔（长耳、圆身、短尾）。底部深绿色分隔线。
// 渲染画面为矢量示意近似。
// ============================================================
#set page(width: 849pt, height: 414pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let tile = rgb(198, 200, 202)

// 椭圆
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
// 平滑闭合形
#let blob(pts, fill, stroke: none, w: 0pt) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.catmull(..q, close: true, fill: fill, stroke: stroke)
}

// 棋盘格背景面板（x0..x1, y0..y1；cols×rows）
#let checker-bg(x0, x1, y0, y1, cols: 6, rows: 5) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: none)
  for i in range(cols) {
    for j in range(rows) {
      if calc.rem(i + j, 2) == 0 {
        let xa = x0 + (x1 - x0) * i / cols
        let xb = x0 + (x1 - x0) * (i + 1) / cols
        let ya = y0 + (y1 - y0) * j / rows
        let yb = y0 + (y1 - y0) * (j + 1) / rows
        draw.rect(P(xa, ya), P(xb, yb), fill: tile, stroke: none)
      }
    }
  }
  // 棋盘格外框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 1.4pt + rgb(90, 90, 90))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 414), fill: white, stroke: none)

  // ===== 左面板：棋盘格 + 玻璃立柱雕塑 =====
  checker-bg(50, 420, 20, 386, cols: 8, rows: 6)
  // 玻璃立柱外轮廓（不规则波动边缘）
  let glass-col = rgb(186, 204, 186, 175)
  let glass-edge = rgb(96, 116, 98)
  // 底座
  oval(226, 314, 58, 20, rgb(168, 186, 170, 170), stroke: 2.2pt + glass-edge)
  oval(226, 326, 46, 12, rgb(150, 168, 152, 160), stroke: 1.6pt + glass-edge)
  // 柱身
  blob(((210, 96), (226, 88), (242, 94), (250, 140), (246, 190), (252, 240),
    (250, 300), (226, 306), (202, 300), (198, 240), (206, 190), (202, 140)),
    glass-col, stroke: 2.2pt + glass-edge)
  // 顶部圆环/圆孔结构
  oval(226, 120, 20, 18, rgb(236, 238, 232, 170), stroke: 1.8pt + glass-edge)
  oval(226, 120, 10, 9, rgb(140, 160, 144, 170), stroke: 1.6pt + glass-edge)
  // 柱身内部折射纹理（环、弧、棋盘格扭曲的深浅块）
  for c in ((226, 160, 22, 18), (222, 200, 24, 22), (232, 244, 22, 22),
    (224, 282, 26, 16)) {
    oval(c.at(0), c.at(1), c.at(2), c.at(3), rgb(236, 238, 232, 130), stroke: 1.6pt + glass-edge)
    oval(c.at(0) - 3, c.at(1) - 3, c.at(2) * 0.55, c.at(3) * 0.55, rgb(150, 170, 152, 160), stroke: 1.2pt + glass-edge)
  }
  // 柱身左侧竖向亮条与暗边
  blob(((204, 104), (212, 100), (210, 160), (204, 230), (200, 292), (198, 240), (202, 170)),
    rgb(242, 246, 240, 160))
  blob(((242, 102), (248, 140), (244, 200), (250, 260), (246, 300), (252, 240), (248, 180), (250, 130)),
    rgb(110, 134, 114, 140))
  // 底部玻璃含入的深色棋盘格斑
  oval(218, 304, 22, 9, rgb(64, 76, 66, 150))
  oval(246, 310, 18, 8, rgb(64, 76, 66, 150))
  // 高光点
  oval(212, 140, 4, 12, rgb(250, 250, 248, 200))
  oval(216, 240, 3, 16, rgb(250, 250, 248, 180))

  // ===== 右面板：棋盘格 + 玻璃兔 =====
  checker-bg(440, 815, 20, 386, cols: 8, rows: 6)
  let bunny-fill = rgb(184, 202, 184, 185)
  // 身体（大椭圆，略倾斜）
  oval(628, 254, 68, 48, bunny-fill, stroke: 2.4pt + glass-edge, rot: -4deg)
  // 头部
  oval(596, 194, 42, 38, bunny-fill, stroke: 2.4pt + glass-edge)
  // 长耳（两只，左耳斜向左上、右耳直立略右倾）
  oval(582, 148, 15, 36, bunny-fill, stroke: 2.2pt + glass-edge, rot: -22deg)
  oval(614, 140, 14, 34, bunny-fill, stroke: 2.2pt + glass-edge, rot: 8deg)
  // 耳内亮条
  oval(583, 148, 6, 22, rgb(238, 242, 236, 170), rot: -22deg)
  oval(614, 140, 5, 20, rgb(238, 242, 236, 170), rot: 8deg)
  // 短尾
  draw.circle(P(694, 252), radius: 13, fill: bunny-fill, stroke: 2.2pt + glass-edge)
  // 后腿/脚
  oval(592, 294, 30, 18, bunny-fill, stroke: 2.2pt + glass-edge, rot: -8deg)
  oval(654, 298, 32, 17, bunny-fill, stroke: 2.2pt + glass-edge, rot: 4deg)
  // 身体内部折射环/块
  oval(626, 250, 38, 30, rgb(236, 240, 234, 130), stroke: 1.8pt + glass-edge)
  oval(600, 258, 24, 22, rgb(148, 168, 150, 150), stroke: 1.4pt + glass-edge)
  oval(654, 242, 22, 18, rgb(226, 232, 226, 140), stroke: 1.4pt + glass-edge)
  oval(594, 196, 24, 22, rgb(236, 240, 234, 130), stroke: 1.6pt + glass-edge)
  oval(600, 204, 14, 12, rgb(146, 166, 148, 160), stroke: 1.3pt + glass-edge)
  // 内部暗块（玻璃折射的深色棋盘格）
  oval(616, 282, 22, 10, rgb(70, 82, 72, 150))
  oval(656, 276, 18, 9, rgb(70, 82, 72, 150))
  // 高光
  oval(586, 232, 8, 16, rgb(246, 248, 244, 190), rot: -20deg)
  oval(576, 180, 5, 10, rgb(248, 250, 246, 190), rot: -25deg)
  oval(640, 238, 10, 5, rgb(248, 250, 246, 150), rot: 15deg)

  // ===== 底部深绿色分隔线 =====
  draw.line(P(14, 398), P(836, 398), stroke: 5pt + rgb(0, 71, 49))
})
