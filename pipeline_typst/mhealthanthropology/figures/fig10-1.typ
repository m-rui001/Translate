// ============================================================
// 图 10.1 WhatsApp 群组中分享的营养小贴士（矢量重绘）
// 原图：mhealthanthropology/figures/fig10-1.jpg（308×460）
// 说明：按原截图像素坐标重绘聊天界面、葡萄牙语消息文本与底部输入栏。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8.4
#let H = W * 460 / 308
#let u = W / 308
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "pt")

#let P(x, y) = (x * u, -y * u)

// 以屏幕坐标（y 向下）画圆弧：角度 0° 向右、90° 向下
#let arc-pts(cx, cy, r, a0, a1, n: 28) = {
  let pts = ()
  for i in range(n + 1) {
    let t = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r * calc.cos(t), cy + r * calc.sin(t)))
  }
  pts
}

#context canvas({
  import draw: *
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(308, 460), fill: white, stroke: none)

  // 聊天壁纸（浅米色底 + 简化的暗纹涂鸦）
  draw.rect(P(0, 0), P(308, 440), fill: rgb("#ece5dd"), stroke: none)
  let doodle = rgb("#e0d6c9")
  for i in range(0, 9) {
    for j in range(0, 12) {
      let cx = 12 + j * 27
      let cy = 18 + i * 39
      if calc.even(i + j) {
        draw.circle(P(cx, cy), radius: 5 * u, stroke: 0.4pt + doodle, fill: none)
      } else {
        draw.line(P(cx - 5, cy - 3), P(cx + 5, cy + 3), stroke: 0.4pt + doodle)
        draw.line(P(cx - 5, cy + 3), P(cx + 5, cy - 3), stroke: 0.4pt + doodle)
      }
    }
  }

  // 消息气泡
  draw.rect(P(13, 0), P(282, 373), fill: white, stroke: none, radius: 3 * u)
  // 转发箭头与“Forwarded”
  draw.line(P(17, 11), P(27, 11), stroke: 0.8pt + rgb("#9a9a9a"))
  draw.line(P(17, 11), P(21, 8), stroke: 0.8pt + rgb("#9a9a9a"))
  draw.line(P(17, 11), P(21, 14), stroke: 0.8pt + rgb("#9a9a9a"))
  draw.content(P(32, 11), anchor: "west", text(size: 6.8pt, fill: rgb("#9a9a9a"), style: "italic")[Forwarded])

  // 标题 BANANA（加粗、宽字距）+ 五根香蕉表情（简化的黄色月牙）
  let ban = "BANANA"
  for (k, ch) in ban.clusters().enumerate() {
    draw.content(P(22 + k * 11.8, 38), anchor: "west", text(size: 10.8pt, weight: "bold", fill: luma(20))[#ch])
  }
  for k in range(5) {
    let bx = 100 + k * 17.4
    let by = 40
    // 月牙由两段圆弧围成
    let outer = arc-pts(bx, by, 7.6, 200, 340, n: 18)
    let inner = arc-pts(bx, by + 2.6, 5.0, 340, 200, n: 18)
    draw.line(..outer, ..inner, close: true, fill: rgb("#f2cc3b"), stroke: none)
    draw.line(P(bx - 6.6, by - 2.6), P(bx - 8.0, by - 5.0), stroke: 1.1pt + rgb("#8a6b1f"))
  }

  // 正文（逐行复刻原截图的换行）
  let body-size = 8.2pt
  let fg = luma(25)
  let line(x, y, s) = draw.content(P(x, y), anchor: "north-west", text(size: body-size, fill: fg, font: ("Arial", "Noto Sans SC"))[#s])
  let para(y0, lines-in) = {
    for (i, s) in lines-in.enumerate() {
      line(22, y0 + i * 15.3, s)
    }
  }
  para(65, (
    "Nunca esqueça a banana na",
    "geladeira!",
    "Isto é interessante.",
    "Depois de ler isto, você nunca vai",
    "olhar para uma banana da mesma",
    "maneira novamente.",
  ))
  para(179, (
    "A banana contém três açúcares",
    "naturais - sacarose, frutose e glicose,",
    "combinados com fibra. A banana",
    "dá uma instantânea e substancial",
    "elevação da energia.",
  ))
  para(276, (
    "Pesquisas provam que apenas",
    "duas bananas fornecem energia",
    "suficiente para um treino de 90",
    "minutos extenuantes. Não é à toa que",
    "a banana é a fruta número um dos",
    "maiores atletas do mundo.",
  ))

  // 右侧“跳到最新”圆形按钮
  draw.circle(P(285, 356), radius: 11.5 * u, fill: white, stroke: 0.4pt + rgb("#e2e2e2"))
  draw.line(P(279, 352), P(285, 358), stroke: 1.1pt + rgb("#8a8a8a"))
  draw.line(P(291, 352), P(285, 358), stroke: 1.1pt + rgb("#8a8a8a"))
  draw.line(P(279, 360), P(285, 366), stroke: 1.1pt + rgb("#8a8a8a"))
  draw.line(P(291, 360), P(285, 366), stroke: 1.1pt + rgb("#8a8a8a"))

  // 底部输入栏
  draw.rect(P(13, 391), P(259, 433), fill: white, stroke: 0.4pt + rgb("#e0e0e0"), radius: 21 * u)
  // 笑脸图标
  draw.circle(P(29, 412), radius: 7.4 * u, stroke: 1.0pt + rgb("#9a9a9a"), fill: none)
  draw.circle(P(26.4, 409.8), radius: 0.9 * u, fill: rgb("#9a9a9a"), stroke: none)
  draw.circle(P(31.6, 409.8), radius: 0.9 * u, fill: rgb("#9a9a9a"), stroke: none)
  draw.line(..arc-pts(29, 413, 4.2, 20, 160, n: 16), stroke: 1.0pt + rgb("#9a9a9a"))
  draw.content(P(44, 412), anchor: "west", text(size: 6.8pt, fill: rgb("#a8a8a8"), font: ("Arial", "Noto Sans SC"))[Type a message])
  // 回形针
  draw.line(..arc-pts(198, 407, 5.6, -50, 220, n: 22), stroke: 1.1pt + rgb("#8a8a8a"))
  draw.line(P(202.5, 403), P(196.5, 412), stroke: 1.1pt + rgb("#8a8a8a"))
  // 相机
  draw.rect(P(224, 405), P(244, 421), fill: rgb("#8a8a8a"), stroke: none, radius: 2.4 * u)
  draw.circle(P(234, 413), radius: 5.2 * u, fill: white, stroke: none)
  draw.circle(P(234, 413), radius: 3.6 * u, fill: rgb("#8a8a8a"), stroke: none)
  draw.rect(P(227, 402), P(236, 406), fill: rgb("#8a8a8a"), stroke: none, radius: 1 * u)

  // 绿色语音按钮
  draw.circle(P(285, 411), radius: 17.5 * u, fill: rgb("#1a9e78"), stroke: none)
  draw.rect(P(281, 401), P(289, 412), fill: white, stroke: none, radius: 4 * u)
  draw.line(..arc-pts(285, 409, 7.5, 20, 160, n: 16), stroke: 1.5pt + white)
  draw.line(P(285, 416), P(285, 421), stroke: 1.5pt + white)
  draw.line(P(280, 421), P(290, 421), stroke: 1.5pt + white)

  // 安卓底部导航栏
  draw.rect(P(0, 440), P(308, 460), fill: rgb("#2f2f2f"), stroke: none)
  // 返回三角形
  draw.line(P(76, 446), P(86, 452), P(76, 458), close: true, fill: rgb("#d8d8d8"), stroke: none)
  // 主页圆
  draw.circle(P(168, 452), radius: 6.2 * u, stroke: 1.6pt + rgb("#d8d8d8"), fill: none)
  draw.circle(P(168, 452), radius: 2.4 * u, fill: rgb("#d8d8d8"), stroke: none)
  // 最近任务方块
  draw.rect(P(242, 447), P(254, 458), fill: rgb("#d8d8d8"), stroke: none, radius: 1 * u)
})
