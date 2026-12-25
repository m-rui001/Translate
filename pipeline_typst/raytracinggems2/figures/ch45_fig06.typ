// ============================================================
// 图 45-6（截图上沿含图 45-4、45-5）：用 FG 梯度着色的云光线追踪
// 原图 ch45_fig06.png（849×749）：自上而下依次为——
// 图 45-4 云路径追踪三幅 + 图注；图 45-5 脑路径追踪三幅 + 图注；
// 图 45-6 云 FG 梯度着色三幅（光线投射/阴影/阴影+AO，深灰背景，
// 亮黄云团 + 亮蓝底云）；各段间以深绿色分隔线隔开。
// 渲染图为矢量示意近似。
// ============================================================
#set page(width: 849pt, height: 749pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_ch45vol.typ": P, oval, cloud, brain
#let P(x, y) = (x, -y)

#let caption(x, y, num, body, size: 15.5pt) = {
  draw.content(P(x, y), anchor: "west",
    text(size: size, fill: rgb(20, 20, 20), font: ("Times New Roman", "Noto Serif SC"))[
      #text(weight: "bold")[#num] #emph[#body]
    ])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 749), fill: white, stroke: none)

  // ===== 上段：图 45-4 云路径追踪（白底） =====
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

  // ===== 中上段：图 45-5 脑路径追踪（白底） =====
  caption(15, 215, "Figure 45-4.", "Cloud path traced. From left to right: 1 spp, 4 spp (denoised), and 32 spp (denoised).")
  brain(172, 358, 84, 122, mode: "path")
  brain(424, 358, 84, 122, mode: "denoise")
  brain(676, 358, 84, 122, mode: "denoise")
  draw.line(P(14, 460), P(836, 460), stroke: 5pt + rgb(0, 71, 49))

  // ===== 中下段：图 45-6 云 FG 梯度着色（深灰背景） =====
  caption(15, 487, "Figure 45-5.", "Brain path traced. From left to right: 1 spp, 4 spp (denoised), and 32 spp (denoised).", size: 15pt)
  for px in (49, 301, 553) {
    draw.rect(P(px, 562), P(px + 246, 700), fill: rgb(86, 86, 86), stroke: none)
  }
  // 第 1 幅：仅光线投射（高光最亮）
  cloud(172, 628, 176, 106, mode: "fg")
  // 第 2 幅：加入阴影（底部与右侧渐暗）
  cloud(424, 628, 176, 106, mode: "fg")
  oval(420, 660, 62, 30, rgb(96, 62, 24, 110))
  oval(470, 676, 44, 18, rgb(70, 44, 18, 120))
  // 第 3 幅：阴影 + AO（整体明显变暗）
  cloud(676, 628, 176, 106, mode: "fg")
  oval(668, 650, 70, 40, rgb(88, 58, 26, 140))
  oval(700, 668, 52, 26, rgb(52, 32, 14, 150))
  oval(650, 684, 80, 18, rgb(60, 40, 20, 130))
  draw.line(P(14, 733), P(836, 733), stroke: 5pt + rgb(0, 71, 49))
})
