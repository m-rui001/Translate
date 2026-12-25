// ============================================================
// 图 4.3 销售代理朋友圈中的“自用产品”配图（矢量重绘）
// 原图：digitalanthropologychina/figures/fig4-3.jpeg（693×1173）
// 说明：重绘朋友圈页面、五行面膜文案与 2×2 拼图（产品/手部/清单/敷面膜），
//       拼图内橙色横幅“修复面膜89元上新”与示意内容为近似重绘。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.0
#let H = W * 1173 / 693
#let u = W / 693
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh")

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
  draw.rect(P(0, 0), P(693, 1173), fill: white, stroke: none)
  // 顶部浅灰导航栏（标题模糊）
  draw.rect(P(0, 0), P(693, 76), fill: rgb("#ededed"), stroke: none)
  draw.line(..((26, 28), (16, 38), (26, 48)).map(p => P(p.at(0), p.at(1))), stroke: 1.8pt + luma(30))
  draw.rect(P(300, 32), P(420, 44), fill: rgb("#a8a8a8"), stroke: none, radius: 5 * u)

  // 头像与模糊昵称
  draw.rect(P(22, 82), P(76, 145), fill: rgb("#b9c7d6"), stroke: none, radius: 6 * u)
  draw.rect(P(26, 96), P(72, 112), fill: rgb("#93a7b8"), stroke: none, radius: 3 * u)
  draw.rect(P(28, 120), P(70, 136), fill: rgb("#8598a8"), stroke: none, radius: 3 * u)
  draw.rect(P(86, 86), P(150, 96), fill: rgb("#b9c8d8"), stroke: none, radius: 4 * u)
  draw.rect(P(86, 102), P(122, 110), fill: rgb("#c9d4e0"), stroke: none, radius: 4 * u)

  // 正文 5 行
  let lines = (
    "大家都说修护面膜好用",
    "修复一切破损 补充可溶性胶原蛋白",
    "让皮肤透亮有弹性 平时爱抠痘痘的",
    "皮肤容易过敏的 泛红的 医美后的",
    "都可以敷这个 上新89 下月恢复98",
  )
  for (i, s) in lines.enumerate() {
    draw.content(P(103, 156 + i * 33.4), anchor: "west", text(size: 10.8pt, fill: luma(28))[#s])
  }

  // 2×2 拼图配图（x 102..326, y 311..573）：左列产品/清单，右列手部/敷面膜
  let x0 = 102
  let y0 = 311
  let w = 112
  let h = 131
  // 左上：白色产品包装与手
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb("#e9e4d9"), stroke: none)
  draw.line(P(x0 + 6, y0 + 26), P(x0 + 84, y0 + 6), P(x0 + 104, y0 + 54), P(x0 + 26, y0 + 74), close: true, fill: rgb("#f7f5ef"), stroke: 0.8pt + rgb("#cfcabd"))
  draw.line(P(x0 + 20, y0 + 40), P(x0 + 72, y0 + 28), stroke: 3pt + rgb("#7a8ab8"))
  draw.line(P(x0 + 24, y0 + 52), P(x0 + 64, y0 + 42), stroke: 2pt + rgb("#b8b3a8"))
  draw.line(P(x0 + 68, y0 + 70), P(x0 + 104, y0 + 96), stroke: 12pt + rgb("#e3b899"))
  // 右上：手部展示面膜质地
  draw.rect(P(x0 + w, y0), P(x0 + 2 * w, y0 + h), fill: rgb("#cfc8b8"), stroke: none)
  draw.line(P(x0 + w + 18, y0 + 112), P(x0 + w + 38, y0 + 44), stroke: 20pt + rgb("#ecc8ad"))
  draw.line(P(x0 + w + 38, y0 + 44), P(x0 + w + 56, y0 + 18), stroke: 9pt + rgb("#ecc8ad"))
  draw.circle(P(x0 + w + 54, y0 + 28), radius: 16 * u, fill: rgb("#d8d2c2"), stroke: none)
  draw.line(P(x0 + w + 34, y0 + 70), P(x0 + w + 78, y0 + 60), stroke: 2pt + rgb("#b9b2a2"))
  // 左下：商品详情清单截图（白底小行与彩色圆点）
  draw.rect(P(x0, y0 + h), P(x0 + w, y0 + 2 * h), fill: rgb("#f4f3f0"), stroke: none)
  for j in range(8) {
    draw.circle(P(x0 + 10, y0 + h + 14 + j * 13), radius: 4 * u, fill: rgb("#8fb9c9"), stroke: none)
    draw.line(P(x0 + 18, y0 + h + 12 + j * 13), P(x0 + 96 - calc.rem(j, 3) * 12, y0 + h + 12 + j * 13), stroke: 2pt + rgb("#a8a8a8"))
  }
  // 右下：敷着白色面膜的女子侧脸
  draw.rect(P(x0 + w, y0 + h), P(x0 + 2 * w, y0 + 2 * h), fill: rgb("#3a332e"), stroke: none)
  draw.circle(P(x0 + w + 56, y0 + h + 62), radius: 40 * u, fill: rgb("#e6c3a2"), stroke: none)
  // 白色片状面膜
  draw.rect(P(x0 + w + 34, y0 + h + 26), P(x0 + 2 * w - 6, y0 + h + 96), fill: rgb("#efefeb"), stroke: none, radius: 8 * u)
  // 面膜开孔
  draw.circle(P(x0 + w + 46, y0 + h + 54), radius: 5 * u, fill: rgb("#3a332e"), stroke: none)
  draw.line(P(x0 + w + 66, y0 + h + 52), P(x0 + w + 78, y0 + h + 52), stroke: 2pt + rgb("#cfcfc8"))
  draw.line(P(x0 + w + 62, y0 + h + 74), P(x0 + w + 78, y0 + h + 74), stroke: 2.2pt + rgb("#c06a5e"))
  // 面膜网纹
  for j in range(5) {
    draw.line(P(x0 + w + 38 + j * 12, y0 + h + 30), P(x0 + w + 38 + j * 12, y0 + h + 90), stroke: 0.5pt + rgb("#dcdcd4"))
  }

  // 拼图底部橙色横幅文字
  draw.content(P(x0 + w + 22, y0 + 128), anchor: "center", text(size: 9.4pt, weight: "bold", fill: rgb("#e98a2c"), stroke: 0.8pt + rgb("#c9581a"), tracking: 0.02em)[修复面膜89元上新])

  // 时间与操作按钮
  draw.content(P(103, 586), anchor: "west", text(size: 9.8pt, fill: rgb("#9a9a9a"))[1 月 19 日])
  draw.rect(P(603, 572), P(654, 600), fill: rgb("#f2f2f2"), stroke: none, radius: 5 * u)
  draw.circle(P(620, 586), radius: 2.4 * u, fill: rgb("#6a6a6a"), stroke: none)
  draw.circle(P(632, 586), radius: 2.4 * u, fill: rgb("#6a6a6a"), stroke: none)

  // 底部评论栏
  draw.line(P(0, 1076), P(693, 1076), stroke: 0.6pt + rgb("#e6e6e6"))
  draw.rect(P(12, 1089), P(582, 1131), fill: rgb("#f6f6f6"), stroke: none, radius: 4 * u)
  draw.content(P(30, 1110), anchor: "west", text(size: 10.6pt, fill: rgb("#a0a0a0"))[评论])
  draw.circle(P(630, 1110), radius: 20 * u, stroke: 1.8pt + luma(30), fill: none)
  draw.circle(P(623, 1105), radius: 2.0 * u, fill: luma(30), stroke: none)
  draw.circle(P(637, 1105), radius: 2.0 * u, fill: luma(30), stroke: none)
  draw.line(..arc-pts(630, 1111, 9.5, 25, 155, n: 14), stroke: 1.6pt + luma(30))
})
