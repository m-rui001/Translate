// ============================================================
// 图 45-5（截图上沿含图 45-4）：云与脑数据集的路径追踪对比
// 原图 ch45_fig05.png（849×476）：上方为图 45-4 的云路径追踪三幅与图注，
// 其下为图 45-5 的脑路径追踪三幅（1 spp / 4 spp 降噪 / 32 spp 降噪）
// 与英文图注；两处深绿色分隔线。渲染图为矢量示意近似。
// ============================================================
#set page(width: 849pt, height: 476pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_ch45vol.typ": P, oval, cloud, brain
#let P(x, y) = (x, -y)

// 英文图注：粗体 “Figure 45-x.” + 斜体正文
#let caption(y, num, body) = {
  draw.content(P(15, y), anchor: "west",
    text(size: 16pt, fill: rgb(20, 20, 20), font: ("Times New Roman", "Noto Serif SC"))[
      #text(weight: "bold")[#num] #emph[#body]
    ])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 476), fill: white, stroke: none)

  // ===== 上方：图 45-4 云路径追踪三幅 =====
  cloud(173, 86, 158, 88, mode: "path")
  for i in range(60) {
    let fx = calc.rem(i * 0.6180339887 + 0.03, 1)
    let fy = calc.rem(i * 0.7548776662 + 0.11, 1)
    draw.circle(P(84 + fx * 178, 36 + fy * 112), radius: 1.0 + 1.0 * calc.abs(calc.sin(i * 2.1)),
      fill: if calc.rem(i, 2) == 0 { rgb(120, 128, 146) } else { rgb(206, 200, 188) }, stroke: none)
  }
  cloud(425, 86, 158, 88, mode: "path")
  cloud(677, 86, 158, 88, mode: "path")
  draw.line(P(14, 187), P(836, 187), stroke: 5pt + rgb(0, 71, 49))

  // 图 45-4 图注
  caption(215, "Figure 45-4.", "Cloud path traced. From left to right: 1 spp, 4 spp (denoised), and 32 spp (denoised).")

  // ===== 下方：图 45-5 脑路径追踪三幅 =====
  brain(172, 358, 84, 122, mode: "path")
  brain(424, 358, 84, 122, mode: "denoise")
  brain(676, 358, 84, 122, mode: "denoise")
  draw.line(P(14, 460), P(836, 460), stroke: 5pt + rgb(0, 71, 49))
})
