// =====================================================================
// 图 9.2  进程内存与窗口之间的 put 和 get
// 原图：pipeline_typst/parallelprogramming/figures/one-sided-getput.png（4646×1747 px）
// 红色 = 窗口（Window），蓝色 = 本地数据（Data）；
// 棕色实线箭头 = Get（从远端窗口读入本地数据），黑色虚线箭头 = Put（写入远端窗口）。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 376 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.89pt, lang: "en")

#let green = rgb("#a6e82a")
#let green-edge = rgb("#7ab81e")
#let brown = rgb("#8b5e3c")

#let para(x0, y0, x1, y1, dx, area, edge) = {
  poly((P(x0 + dx, y0), P(x1 + dx, y0), P(x1, y1), P(x0, y1)), area: area, thick: 0.47pt, fill: edge)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 376), fill: white, stroke: none)

  // ---------- 图例 ----------
  // Window（红）
  para(130, 4, 175, 48, 22, rgb("#ff3b3b"), rgb("#cc2222"))
  tx(P(235, 28), "窗口", size: 6.48pt, anchor: "west")
  // Data（蓝）
  para(145, 62, 190, 88, 20, rgb("#2f5fd0"), rgb("#1e3f90"))
  tx(P(235, 75), "数据", size: 6.48pt, anchor: "west")
  // Get（棕实线箭头）
  ln(P(530, 26), P(640, 26), thick: 1.41pt, fill: brown, arrow: true, scale: 0.8)
  tx(P(670, 26), "获取", size: 6.48pt, anchor: "west")
  // Put（黑虚线箭头）
  ln(P(530, 78), P(640, 78), thick: 1.41pt, fill: ink, dash: "dashed", arrow: true, scale: 0.8)
  tx(P(670, 78), "放置", size: 6.48pt, anchor: "west")

  // ---------- 三个进程 ----------
  para(60, 205, 300, 345, -55, green, green-edge)
  para(355, 205, 595, 345, -55, green, green-edge)
  para(650, 205, 890, 345, -55, green, green-edge)
  tx(P(120, 242), [$P_0$], size: 8.83pt)
  tx(P(415, 242), [$P_1$], size: 8.83pt)
  tx(P(710, 245), [$P_2$], size: 8.83pt)

  // 窗口（红）与本地数据（蓝）
  para(105, 222, 165, 262, 10, rgb("#ff3b3b"), rgb("#cc2222")) // P0 窗口
  para(200, 295, 250, 330, 10, rgb("#2f5fd0"), rgb("#1e3f90")) // P0 数据
  para(500, 222, 565, 264, 10, rgb("#ff3b3b"), rgb("#cc2222")) // P1 窗口
  para(505, 300, 555, 335, 10, rgb("#2f5fd0"), rgb("#1e3f90")) // P1 数据
  para(775, 225, 825, 260, 10, rgb("#2f5fd0"), rgb("#1e3f90")) // P2 数据
  para(860, 275, 925, 315, 10, rgb("#ff3b3b"), rgb("#cc2222")) // P2 窗口

  // Get 曲线：P1 窗口 -> P2 数据（长弧）
  blob((P(525, 220), P(560, 135), P(700, 115), P(830, 155), P(850, 225)), thick: 1.53pt, stroke-col: brown, closed: false, arrow: true, samples: 14)
  // Get 曲线：P0 窗口 -> P0 数据
  blob((P(120, 220), P(140, 120), P(230, 110), P(255, 230), P(240, 293)), thick: 1.53pt, stroke-col: brown, closed: false, arrow: true, samples: 14)

  // Put 虚线：P1 数据 -> P2 窗口
  blob((P(545, 298), P(620, 170), P(790, 130), P(920, 190), P(948, 272)), thick: 1.41pt, stroke-col: ink, closed: false, arrow: true, samples: 14)
})
