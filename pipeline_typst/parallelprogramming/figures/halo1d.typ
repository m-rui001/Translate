// =====================================================================
// 图 4.5  左右通信的 halo 区域（一维三点模板）
// 原图：pipeline_typst/parallelprogramming/figures/halo1d.png（1002×277 px）
// 进程 p-1 的局部数据与进程 p 相邻；进程 p 左右各有一个缓冲（halo）接收邻居数据，
// 上方弧线表示跨进程发送，三点组合示意 3pt sum。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1002
#let H = 277 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

// 灰色局部数据块 + 白色标签底
#let local(x0, x1, label-x) = {
  rc(P(x0, 76), P(x1, 145), fill: rgb("#999999"), stroke: 1.2pt + luma(40))
  rc(P(label-x - 42, 96), P(label-x + 42, 122), fill: rgb("#dddddd"), stroke: none)
  tx(P(label-x, 109), "本地数据", size: 8.5pt)
}
// 浅蓝 halo 缓冲块
#let buf(x0, x1) = {
  rc(P(x0, 68), P(x1, 152), fill: rgb("#bcd5ee"), stroke: 1.4pt + rgb("#444444"))
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1002, 277), fill: white, stroke: none)

  // 左侧进程 p-1 与右侧进程 p 的局部数据
  local(8, 215, 118)
  local(365, 716, 540)
  local(748, 1002, 880)
  buf(195, 248)
  buf(285, 340)
  buf(695, 748)

  // 弧线：p-1 右端 halo 发给 p 的左缓冲
  blob((P(218, 66), P(226, 28), P(258, 10), P(296, 22), P(312, 66)), thick: 1.5pt, closed: false, arrow: true, samples: 14)
  // 弧线：p-1? 右侧邻居发给 p 的右缓冲
  blob((P(722, 66), P(732, 22), P(770, 8), P(806, 26), P(800, 66)), thick: 1.5pt, closed: false, arrow: true, samples: 14)

  // 3pt sum：从标签引出的三条细线指向进程 p 顶部三个模板点
  tx(P(605, 16), "3 点求和", size: 8pt)
  for x in (378, 420, 560) {
    ln(P(600, 34), P(x, 76), thick: 0.9pt)
  }

  // 缓冲说明文字
  tx(P(312, 172), "缓冲区", size: 8pt, anchor: "north")
  tx(P(312, 188), "左侧", size: 8pt, anchor: "north")
  tx(P(312, 204), "数据", size: 8pt, anchor: "north")
  tx(P(750, 172), "缓冲区", size: 8pt, anchor: "north")
  tx(P(750, 188), "右侧", size: 8pt, anchor: "north")
  tx(P(750, 204), "数据", size: 8pt, anchor: "north")

  // 底部区间标注：p-1 与 on process p
  ln(P(15, 222), P(255, 222), thick: 0.9pt)
  ln(P(15, 214), P(15, 230), thick: 0.9pt)
  ln(P(255, 214), P(255, 230), thick: 0.9pt)
  tx(P(110, 216), "p-1", size: 8pt, fill: white)
  ln(P(285, 250), P(758, 250), thick: 0.9pt)
  ln(P(285, 242), P(285, 258), thick: 0.9pt)
  ln(P(758, 242), P(758, 258), thick: 0.9pt)
  tx(P(470, 243), "在进程 p 上", size: 8pt, fill: white)
})
