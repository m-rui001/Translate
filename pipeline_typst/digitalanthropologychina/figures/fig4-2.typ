// ============================================================
// 图 4.2 销售代理发布的微信朋友圈截图（矢量重绘）
// 原图：digitalanthropologychina/figures/fig4-2.jpeg（715×1124）
// 说明：重绘朋友圈“Details”页、七行推荐文案、2×2 配图（矢量示意）与底栏。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.0
#let H = W * 1124 / 715
#let u = W / 715
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Segoe UI Emoji", "Arial"), lang: "zh")

#let P(x, y) = (x * u, -y * u)
#let arc-pts(cx, cy, r, a0, a1, n: 20) = {
  let pts = ()
  for i in range(n + 1) {
    let t = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r * calc.cos(t), cy + r * calc.sin(t)))
  }
  pts
}

#context canvas({
  import draw: *
  // 满幅白色底板
  draw.rect(P(0, 0), P(715, 1124), fill: white, stroke: none)
  // 顶部浅灰导航栏
  draw.rect(P(0, 0), P(715, 76), fill: rgb("#ededed"), stroke: none)
  draw.line(..((26, 28), (16, 38), (26, 48)).map(p => P(p.at(0), p.at(1))), stroke: 1.8pt + luma(30))
  draw.content(P(357.5, 39), anchor: "center", text(size: 11.6pt, weight: "bold", fill: luma(20))[详情])

  // 头像与模糊昵称
  draw.rect(P(22, 86), P(78, 148), fill: rgb("#c7d2dc"), stroke: none, radius: 6 * u)
  draw.rect(P(28, 96), P(72, 114), fill: rgb("#a9b6c2"), stroke: none, radius: 3 * u)
  draw.rect(P(30, 122), P(70, 140), fill: rgb("#99a7b4"), stroke: none, radius: 3 * u)
  draw.rect(P(88, 88), P(128, 98), fill: rgb("#b8c4d4"), stroke: none, radius: 4 * u)
  draw.rect(P(136, 88), P(158, 98), fill: rgb("#b8c4d4"), stroke: none, radius: 4 * u)
  draw.rect(P(88, 104), P(112, 112), fill: rgb("#c8d2de"), stroke: none, radius: 4 * u)

  // 朋友圈正文（7 行）
  let lines = (
    "晚间栏目推荐",
    "在家也可以做的清洁🧽",
    "当你感觉皮肤各种营养都无法吸收，摸起",
    "来不顺滑，有凸起的小米粒时，推荐用我",
    "家的小草面膜，摒弃传统清洁面膜的刺激",
    "性，用植物力量清除毛孔垃圾，不撕拉，",
    "不损伤毛孔🍃",
  )
  for (i, s) in lines.enumerate() {
    draw.content(P(108, 172 + i * 29.0), anchor: "west", text(size: 10.2pt, fill: luma(28))[#s])
  }

  // 2×2 配图：每格 148×117，间隙 6
  let gx = (107, 261)
  let gy = (365, 487)
  let cw = 148
  let ch = 117
  // 通用圆角裁切外框（仅作浅底色）
  let cell(k, x, y) = {
    draw.rect(P(x, y), P(x + cw, y + ch), fill: rgb("#e5e1d9"), stroke: none, radius: 4 * u)
    if k == 0 {
      // 女子敷绿色面膜自拍
      draw.rect(P(x, y), P(x + cw, y + ch), fill: rgb("#d9d4ce"), stroke: none, radius: 4 * u)
      // 头发
      draw.circle(P(x + 76, y + 58), radius: 44 * u, fill: rgb("#4a3b34"), stroke: none)
      draw.rect(P(x + 44, y + 64), P(x + 108, y + 117), fill: rgb("#4a3b34"), stroke: none)
      // 脸
      draw.circle(P(x + 76, y + 58), radius: 27 * u, fill: rgb("#e8c7b2"), stroke: none)
      // 绿色面膜（覆盖额头与双颊）
      draw.line(..arc-pts(x + 76, y + 52, 26, 205, 335, n: 14), stroke: 13pt + rgb("#9aa85c"))
      draw.circle(P(x + 52, y + 66), radius: 9 * u, fill: rgb("#9aa85c"), stroke: none)
      draw.circle(P(x + 100, y + 66), radius: 9 * u, fill: rgb("#9aa85c"), stroke: none)
      draw.circle(P(x + 68, y + 52), radius: 2.2 * u, fill: rgb("#3a2e28"), stroke: none)
      draw.circle(P(x + 84, y + 52), radius: 2.2 * u, fill: rgb("#3a2e28"), stroke: none)
      draw.line(..arc-pts(x + 76, y + 72, 7, 20, 160, n: 10), stroke: 1.2pt + rgb("#b0645a"))
      // 白色衣领
      draw.rect(P(x + 40, y + 96), P(x + 112, y + 117), fill: rgb("#eae6df"), stroke: none)
    } else if k == 1 {
      // 手持米色包装盒，背景绿植
      draw.rect(P(x, y), P(x + cw, y + ch), fill: rgb("#b9ad9d"), stroke: none)
      for j in range(6) {
        draw.circle(P(x + 12 + j * 25, y + 10 + calc.rem(j, 2) * 8), radius: 13 * u, fill: rgb("#5a6a55"), stroke: none)
      }
      draw.line(P(x + 40, y + 117), P(x + 60, y + 70), stroke: 12pt + rgb("#d9c9b4"))
      // 包装盒
      draw.line(P(x + 60, y + 52), P(x + 100, y + 44), P(x + 118, y + 92), P(x + 78, y + 102), close: true, fill: rgb("#e7e0cf"), stroke: 0.8pt + rgb("#cfc6b3"))
      draw.line(P(x + 68, y + 66), P(x + 92, y + 60), stroke: 4pt + rgb("#8fae5e"))
      draw.line(P(x + 72, y + 78), P(x + 104, y + 72), stroke: 3pt + rgb("#d8cdb9"))
    } else if k == 2 {
      // 勺取绿色面膜膏，米色桌面
      draw.rect(P(x, y), P(x + cw, y + ch), fill: rgb("#cfc3b0"), stroke: none)
      draw.rect(P(x + 40, y + 80), P(x + 148, y + 117), fill: rgb("#e7dcc8"), stroke: none)
      draw.line(P(x + 18, y + 86), P(x + 70, y + 68), stroke: 7pt + rgb("#f2ece0"))
      draw.line(P(x + 70, y + 68), P(x + 104, y + 58), stroke: 10pt + rgb("#9aa85c"))
      draw.circle(P(x + 100, y + 58), radius: 8 * u, fill: rgb("#8f9f50"), stroke: none)
      draw.line(P(x + 96, y + 90), P(x + 140, y + 84), stroke: 1.4pt + rgb("#8a7a62"))
    } else {
      // 手持小碗与绿色面膜膏
      draw.rect(P(x, y), P(x + cw, y + ch), fill: rgb("#b9a48c"), stroke: none)
      draw.rect(P(x, y + 74), P(x + cw, y + ch), fill: rgb("#d9c6ab"), stroke: none)
      // 手
      draw.line(P(x + 48, y + 40), P(x + 86, y + 74), stroke: 13pt + rgb("#e6c3a5"))
      draw.line(P(x + 86, y + 74), P(x + 104, y + 62), stroke: 9pt + rgb("#e6c3a5"))
      // 碗
      draw.line(..arc-pts(x + 100, y + 86, 28, 0, 180, n: 18), stroke: 16pt + rgb("#8c9f4b"))
      draw.line(..arc-pts(x + 100, y + 86, 28, 0, 180, n: 18), stroke: 3pt + rgb("#f0ece0"))
      draw.circle(P(x + 100, y + 84), radius: 24 * u, fill: rgb("#93a452"), stroke: none)
      draw.line(P(x + 88, y + 50), P(x + 108, y + 76), stroke: 4pt + rgb("#e9e3d4"))
    }
  }
  cell(0, gx.at(0), gy.at(0))
  cell(1, gx.at(1), gy.at(0))
  cell(2, gx.at(0), gy.at(1))
  cell(3, gx.at(1), gy.at(1))

  // 时间与右侧操作按钮
  draw.content(P(107, 621), anchor: "west", text(size: 9.6pt, fill: rgb("#9a9a9a"))[14:50])
  draw.rect(P(623, 606), P(674, 634), fill: rgb("#f2f2f2"), stroke: none, radius: 5 * u)
  draw.circle(P(640, 620), radius: 2.4 * u, fill: rgb("#6a6a6a"), stroke: none)
  draw.circle(P(652, 620), radius: 2.4 * u, fill: rgb("#6a6a6a"), stroke: none)

  // 底部评论输入栏
  draw.line(P(0, 1030), P(715, 1030), stroke: 0.6pt + rgb("#e6e6e6"))
  draw.rect(P(12, 1043), P(600, 1083), fill: rgb("#f6f6f6"), stroke: none, radius: 4 * u)
  draw.content(P(30, 1063), anchor: "west", text(size: 10.6pt, fill: rgb("#a0a0a0"))[评论])
  // 笑脸按钮
  draw.circle(P(648, 1063), radius: 20 * u, stroke: 1.8pt + luma(30), fill: none)
  draw.circle(P(641, 1058), radius: 2.0 * u, fill: luma(30), stroke: none)
  draw.circle(P(655, 1058), radius: 2.0 * u, fill: luma(30), stroke: none)
  draw.line(..arc-pts(648, 1064, 9.5, 25, 155, n: 14), stroke: 1.6pt + luma(30))
})
