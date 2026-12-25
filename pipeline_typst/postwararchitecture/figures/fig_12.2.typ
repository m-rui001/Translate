// ============================================================
// 图 12.2 埃塞克斯大学广场（建筑师合作社，约 1963，透视渲染图）
// 原图：postwararchitecture/figures/fig_12.2.png（819×639）
// 说明：以灰阶矢量平面重绘该透视渲染图：顶棚、方柱、广场铺地、玻璃幕墙、
//       长条雨棚、长椅、人物剪影与底部图注。人物与质感为示意近似。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let H = W * 639 / 819
#let u = W / 819
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  import draw: *
  // 满幅白纸底板
  draw.rect(P(0, 0), P(819, 639), fill: rgb("#f7f6f4"), stroke: none)

  // ---------- 顶部顶棚 ----------
  // 浅灰顶板（最上方）
  draw.rect(P(26, 24), P(792, 62), fill: rgb("#d2d0cc"), stroke: none)
  draw.circle(P(250, 48), radius: 13 * u, fill: rgb("#c2c0bc"), stroke: 1.0pt + rgb("#9a9894"))
  draw.circle(P(560, 50), radius: 13 * u, fill: rgb("#c2c0bc"), stroke: 1.0pt + rgb("#9a9894"))
  draw.line(P(52, 28), P(560, 28), stroke: 0.6pt + rgb("#e8e6e2"))
  // 深色顶棚
  let ceil-col = rgb("#2f2f2f")
  draw.line(P(24, 74), P(792, 76), P(792, 140), P(24, 138), close: true, fill: ceil-col, stroke: none)
  // 顶棚白色分缝（透视放射）
  draw.line(P(46, 76), P(100, 136), stroke: 1.6pt + rgb("#e8e6e2"))
  draw.line(P(190, 76), P(240, 136), stroke: 1.6pt + rgb("#e8e6e2"))
  draw.line(P(340, 78), P(336, 136), stroke: 1.6pt + rgb("#e8e6e2"))
  draw.line(P(520, 80), P(484, 136), stroke: 1.6pt + rgb("#e8e6e2"))
  draw.line(P(640, 82), P(562, 136), stroke: 1.6pt + rgb("#e8e6e2"))
  draw.line(P(760, 84), P(672, 136), stroke: 1.6pt + rgb("#e8e6e2"))
  // 深色横梁
  draw.rect(P(24, 136), P(792, 208), fill: rgb("#252525"), stroke: none)
  // 中央白色天窗灯箱
  draw.rect(P(264, 152), P(452, 188), fill: rgb("#f2f1ec"), stroke: 1.0pt + rgb("#8a8a8a"))
  draw.line(P(266, 160), P(450, 160), stroke: 0.6pt + rgb("#dcdad4"))

  // ---------- 地面 ----------
  // 前景深色地面
  draw.rect(P(24, 520), P(792, 566), fill: rgb("#4a4a4a"), stroke: none)
  // 中景浅灰铺地
  draw.line(P(24, 405), P(792, 405), P(792, 520), P(24, 520), close: true, fill: rgb("#cfcfcc"), stroke: none)
  // 铺地透视网格
  for k in range(1, 22) {
    let x = 24 + k * 36
    draw.line(P(x, 405), P(24 + k * 38.6, 520), stroke: 0.5pt + rgb("#b4b4b0"))
  }
  for k in range(1, 5) {
    let y = 405 + k * 23
    draw.line(P(24, y), P(792, y), stroke: 0.5pt + rgb("#b4b4b0"))
  }
  // 左侧阴影区
  draw.line(P(24, 400), P(150, 410), P(150, 520), P(24, 520), close: true, fill: rgb("#6a6a68"), stroke: none)

  // ---------- 背景建筑 ----------
  // 左侧建筑（玻璃窗带）
  draw.rect(P(24, 214), P(190, 405), fill: rgb("#9a9a98"), stroke: none)
  for k in range(5) {
    draw.rect(P(30 + k * 32, 226), P(58 + k * 32, 322), fill: rgb("#c8c8c4"), stroke: 0.6pt + rgb("#6a6a68"))
    draw.rect(P(30 + k * 32, 332), P(58 + k * 32, 396), fill: rgb("#d8d8d4"), stroke: 0.6pt + rgb("#6a6a68"))
  }
  // 中央建筑（两层竖向窗格）
  draw.rect(P(238, 210), P(482, 385), fill: rgb("#343434"), stroke: none)
  for k in range(13) {
    draw.rect(P(244 + k * 18, 218), P(256 + k * 18, 286), fill: rgb("#c2c2be"), stroke: none)
    draw.rect(P(244 + k * 18, 296), P(256 + k * 18, 364), fill: rgb("#b4b4b0"), stroke: none)
  }
  draw.line(P(238, 290), P(482, 290), stroke: 5.0pt + rgb("#e2e1dc"))
  // 中央入口暗区
  draw.rect(P(340, 330), P(420, 385), fill: rgb("#3a3a3a"), stroke: none)
  draw.rect(P(360, 340), P(404, 385), fill: rgb("#6a6a68"), stroke: none)
  // 右侧长条建筑与雨棚
  draw.rect(P(515, 218), P(792, 390), fill: rgb("#c8c8c4"), stroke: none)
  // 斜向二层窗带
  draw.line(P(520, 232), P(792, 252), P(792, 300), P(520, 270), close: true, fill: rgb("#5a5a5a"), stroke: none)
  for k in range(12) {
    let x0 = 530 + k * 22
    draw.line(P(x0, 234 + k * 1.6), P(x0 + 6, 268 + k * 1.6), stroke: 1.4pt + rgb("#d2d2ce"))
  }
  // 雨棚斜线
  draw.line(P(518, 290), P(792, 330), stroke: 2.2pt + rgb("#e8e6e2"))
  draw.line(P(518, 300), P(792, 344), stroke: 1.4pt + rgb("#f2f1ec"))
  // 底层柱廊
  for k in range(9) {
    let x = 540 + k * 28
    draw.rect(P(x, 292 + k * 3.4), P(x + 5, 392), fill: rgb("#5a5a5a"), stroke: none)
  }
  // 右侧三角形斜墙
  draw.line(P(516, 286), P(578, 340), P(516, 340), close: true, fill: rgb("#e2e1dc"), stroke: 0.8pt + rgb("#8a8a88"))

  // ---------- 前景两根深色方柱 ----------
  draw.rect(P(184, 198), P(240, 520), fill: rgb("#1e1e1e"), stroke: none)
  draw.line(P(240, 206), P(240, 518), stroke: 2.4pt + rgb("#6a6a68"))
  draw.rect(P(480, 212), P(516, 516), fill: rgb("#1e1e1e"), stroke: none)
  draw.line(P(480, 220), P(480, 514), stroke: 2.0pt + rgb("#6a6a68"))

  // ---------- 长椅 ----------
  draw.rect(P(340, 390), P(472, 404), fill: rgb("#b8b8b4"), stroke: 0.8pt + rgb("#5a5a58"))
  draw.line(P(348, 404), P(348, 414), stroke: 2.2pt + rgb("#5a5a58"))
  draw.line(P(464, 404), P(464, 414), stroke: 2.2pt + rgb("#5a5a58"))
  draw.rect(P(478, 392), P(522, 405), fill: rgb("#b8b8b4"), stroke: 0.8pt + rgb("#5a5a58"))

  // ---------- 远景与中景人物剪影 ----------
  // 通用：简化人物（深色衣服，浅色头）
  let figure(x, y, h, col, head: rgb("#2a2a2a"), skirt: false) = {
    draw.circle(P(x, y - h * 0.88), radius: h * 0.09 * u, fill: head, stroke: none)
    if skirt {
      draw.line(P(x - h * 0.10, y - h * 0.78), P(x - h * 0.16, y - h * 0.25), P(x + h * 0.16, y - h * 0.25), P(x + h * 0.10, y - h * 0.78), close: true, fill: col, stroke: none)
      draw.line(P(x - h * 0.05, y - h * 0.25), P(x - h * 0.05, y), stroke: (h * 0.045 * u * 28.35pt) + rgb("#e8e4dc"))
      draw.line(P(x + h * 0.05, y - h * 0.25), P(x + h * 0.05, y), stroke: (h * 0.045 * u * 28.35pt) + rgb("#e8e4dc"))
    } else {
      draw.line(P(x, y - h * 0.78), P(x, y - h * 0.30), stroke: (h * 0.22 * u * 28.35pt) + col)
      draw.line(P(x - h * 0.05, y - h * 0.30), P(x - h * 0.06, y), stroke: (h * 0.08 * u * 28.35pt) + col)
      draw.line(P(x + h * 0.05, y - h * 0.30), P(x + h * 0.06, y), stroke: (h * 0.08 * u * 28.35pt) + col)
    }
  }
  // 远景小人
  let far = ((260, 372), (280, 372), (300, 374), (438, 374), (452, 376), (562, 372), (576, 374), (700, 388), (716, 392), (736, 390), (752, 392))
  for p in far {
    draw.line(P(p.at(0), p.at(1) - 16), P(p.at(0), p.at(1)), stroke: 4.0pt + rgb("#3a3a3a"))
    draw.circle(P(p.at(0), p.at(1) - 19), radius: 2.6 * u, fill: rgb("#3a3a3a"), stroke: none)
  }
  // 长椅上的两个人
  figure(416, 372, 30, rgb("#2a2a2a"), head: rgb("#d8d0c8"))
  figure(446, 374, 30, rgb("#2a2a2a"), head: rgb("#d8d0c8"))
  // 左侧行走的一对（浅灰）
  figure(100, 412, 78, rgb("#b8b4ac"), head: rgb("#d8d2c8"))
  figure(124, 414, 78, rgb("#c4c0b8"), head: rgb("#d8d2c8"))
  // 中景：西装男子（侧身，拿白色文件夹）
  draw.line(P(330, 360), P(330, 440), stroke: 24pt + rgb("#8a8a88"))
  draw.line(P(326, 440), P(322, 505), stroke: 8pt + rgb("#6a6a68"))
  draw.line(P(336, 440), P(338, 505), stroke: 8pt + rgb("#6a6a68"))
  draw.circle(P(332, 348), radius: 13 * u, fill: rgb("#2a2a2a"), stroke: none)
  draw.line(P(320, 370), P(338, 384), stroke: 8pt + rgb("#a8a8a4"))
  // 白色文件夹
  draw.line(P(336, 392), P(360, 420), P(344, 452), P(320, 424), close: true, fill: rgb("#f2f1ec"), stroke: 0.8pt + rgb("#8a8a88"))
  // 女士与小孩
  figure(272, 500, 150, rgb("#2a2a2a"), head: rgb("#d8d0c8"), skirt: true)
  draw.circle(P(290, 500), radius: 5 * u, fill: rgb("#2a2a2a"), stroke: none)
  figure(300, 500, 90, rgb("#2a2a2a"), head: rgb("#d8d0c8"), skirt: true)
  // 右侧黑衣女士（背对）
  draw.line(P(562, 380), P(562, 440), stroke: 26pt + rgb("#2a2a2a"))
  draw.line(P(562, 440), P(560, 505), stroke: 8pt + rgb("#e8e4dc"))
  draw.line(P(570, 440), P(572, 505), stroke: 8pt + rgb("#e8e4dc"))
  draw.circle(P(562, 360), radius: 13 * u, fill: rgb("#2a2a2a"), stroke: none)
  // 右侧前景灰西装男子（背对，双手背后）
  draw.line(P(648, 378), P(648, 452), stroke: 38pt + rgb("#8a8a88"))
  draw.line(P(632, 452), P(628, 540), stroke: 10pt + rgb("#4a4a48"))
  draw.line(P(660, 452), P(662, 540), stroke: 10pt + rgb("#4a4a48"))
  draw.circle(P(648, 348), radius: 17 * u, fill: rgb("#e2dcd2"), stroke: 0.8pt + rgb("#8a8a88"))
  // 西装纹理
  for k in range(6) {
    draw.line(P(634 + k * 5, 388), P(634 + k * 5, 446), stroke: 0.5pt + rgb("#6a6a68"))
  }
  // 背后交握的手
  draw.line(P(636, 446), P(648, 458), P(660, 446), stroke: 4.0pt + rgb("#e2dcd2"))
  // 右中景黑衣男子
  figure(690, 400, 86, rgb("#2a2a2a"), head: rgb("#d8d0c8"))

  // ---------- 底部图注 ----------
  draw.content(P(84, 600), anchor: "west", text(size: 4.0pt, fill: rgb("#5a5a58"), tracking: 0.05em)[埃塞克斯大学  第一教学楼])
  draw.content(P(312, 600), anchor: "west", text(size: 4.0pt, fill: rgb("#5a5a58"), tracking: 0.05em)[广场景观  向东看])
  draw.content(P(652, 600), anchor: "west", text(size: 3.8pt, fill: rgb("#7a7a78"), tracking: 0.05em)[建筑师合作事务所])
  // 右下角签名（原图极小）
  draw.content(P(640, 582), anchor: "west", text(size: 4.2pt, fill: rgb("#8a8a88"))[C. 舍弗内尔斯 1963])
})
