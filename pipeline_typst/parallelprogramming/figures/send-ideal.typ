// =====================================================================
// 图 4.3(左)  理想情况下的发送-接收交互
// 原图：pipeline_typst/parallelprogramming/figures/img/send-ideal.png（6295×3163 px）
// 两条竖直时间带表示两个进程；蓝色块 = 通信（comm），绿色 = 计算（work）；
// 消息经 Network 云从左侧进程传至右侧进程。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1000
#let H = 503 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.42pt, lang: "en")

#let comm = rgb("#1c3fc4")
#let work = rgb("#8bea3b")
#let work2 = rgb("#a6f06a")
#let cloud-c = rgb("#d6e6f8")

// 竖直时间带（带向下箭头的宽箭头形）
#let timearrow(xc, w, ytop) = {
  let top = ytop
  let bot = 465
  let tri = 38
  let hw = w / 2
  // 主体（亮绿→浅绿渐变用分两段近似）
  rc(P(xc - hw, top), P(xc + hw, bot), fill: work, stroke: 0.55pt + rgb("#6fbf3a"))
  rc(P(xc - hw, bot - 90), P(xc + hw, bot), fill: work2, stroke: 0pt + work2)
  // 底部大三角箭头
  poly((P(xc - hw - 18, bot), P(xc + hw + 18, bot), P(xc, bot + tri)), fill: work2, thick: 0.55pt, close: true)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 503), fill: white, stroke: none)

  // 左进程时间带（x 26..102）
  timearrow(64, 76, 0)
  rc(P(26, 67), P(102, 140), fill: comm, stroke: 0.55pt + rgb("#102a80"))
  // 右进程时间带（x 625..701）
  timearrow(663, 76, 0)
  rc(P(625, 252), P(701, 325), fill: comm, stroke: 0.55pt + rgb("#102a80"))

  // Network 云（若干圆叠合 + 浅蓝填充分块）
  let c1 = P(330, 150)
  let c2 = P(390, 125)
  let c3 = P(450, 150)
  let c4 = P(300, 205)
  let c5 = P(420, 215)
  let c6 = P(360, 245)
  let c7 = P(395, 95)
  for (c, r) in ((c1, 0.85), (c2, 0.95), (c3, 0.85), (c4, 0.95), (c5, 0.9), (c6, 0.9), (c7, 0.75)) {
    draw.circle(c, radius: r, fill: cloud-c, stroke: 0pt + cloud-c)
  }
  for (c, r) in ((c1, 0.85), (c2, 0.95), (c3, 0.85), (c4, 0.95), (c5, 0.9), (c6, 0.9), (c7, 0.75)) {
    draw.circle(c, radius: r, fill: none, stroke: 0.44pt + rgb("#8fb2d8"))
  }
  tx(P(386, 196), "网络", size: 9.38pt)

  // 虚线消息：左 comm -> 云；云 -> 右 comm（带箭头）
  ln(P(102, 104), P(258, 160), thick: 0.83pt, dash: "dashed", fill: rgb("#222222"))
  ln(P(482, 240), P(620, 284), thick: 0.83pt, dash: "dashed", fill: rgb("#222222"), arrow: true, scale: 0.8)

  // 图例
  rc(P(775, 115), P(851, 188), fill: comm, stroke: none)
  tx(P(906, 150), "通信", size: 9.94pt, anchor: "west")
  rc(P(775, 238), P(851, 306), fill: work, stroke: none)
  tx(P(906, 272), "工作", size: 9.94pt, anchor: "west")
})
