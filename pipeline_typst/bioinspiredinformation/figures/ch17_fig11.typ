// =====================================================================
//  图 ch17_fig11 —— 双神经元相互连接的脉冲时序依赖可塑性（STDP）
//  (a) 两神经元 A/B 组成的回路（Su、G_u、Ref、S_A、M_g、S_B）；
//  (b) 前后脉冲时序协议（Δt 正/负对应 LTP/LTD）；
//  (c) 权重变化百分比随脉冲间隔 ΔT 的变化（两子图：pre-post / post-pre）
//  原图：figures/ch17_fig11.png（685×378）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 378, wcm: 13.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 13.0cm, height: 378 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f6fb0")
#let redc = rgb("#c04040")
#let greenc = rgb("#2f8a4a")

#context canvas({
  draw.rect(P(0, 0), P(685, 378), fill: white, stroke: none)

  // ================= (a) 双神经元回路 =================
  txt(4, 14, [(a)], size: 9pt)
  // 两个三角形神经元 A 与 B
  draw.line(P(70, 42), P(70, 88), P(112, 65), close: true, fill: rgb("#f4e8e8"), stroke: st(redc, 1.2pt))
  txt(84, 65, [A], size: 9pt)
  circle(168, 96, 24, fill: rgb("#f4e8e8"), stroke: st(redc, 1.2pt))
  txt(168, 96, [B], size: 9pt)
  // 开关 Su
  txt(40, 102, [Su], size: 8pt, style: "italic")
  draw.line(P(48, 96), P(58, 104), stroke: st(ink, 1.2pt))
  // S_A 输出与反馈
  draw.line(P(112, 65), P(140, 65), P(140, 72), stroke: st(ink, 1pt))
  txt(120, 54, [S_A], size: 8pt, style: "italic")
  // Refractory
  txt(190, 44, [Ref], size: 7pt)
  txt(206, 54, [不应期], size: 6.5pt)
  // M_g 突触与 S_B
  draw.line(P(140, 96), P(144, 96), stroke: st(ink, 1pt))
  txt(140, 116, [M_g], size: 8pt, style: "italic")
  draw.line(P(192, 96), P(220, 96), stroke: st(ink, 1pt))
  txt(200, 86, [S_B], size: 8pt, style: "italic")
  // 反馈到 A 的脉冲
  let spike(x, y) = {
    draw.line(P(x - 8, y), P(x - 2, y), P(x, y - 14), P(x + 3, y + 4), P(x + 6, y), P(x + 12, y), stroke: st(ink, 1pt))
  }
  spike(96, 146)
  spike(132, 146)
  spike(168, 146)
  txt(52, 150, [Su], size: 8pt, style: "italic")
  draw.line(P(60, 142), P(92, 146), stroke: st(ink, 0.8pt))
  // 下行方向文字
  txt(72, 172, [S_A], size: 7pt, style: "italic")
  txt(120, 172, [0], size: 7pt)
  txt(160, 172, [S_B], size: 7pt, style: "italic")

  // ================= (b) 脉冲配对协议 =================
  txt(250, 14, [(b)], size: 9pt)
  // 时间轴
  draw.line(P(270, 100), P(430, 100), stroke: st(ink, 0.8pt), mark: (end: "stealth", scale: 0.35, fill: ink))
  txt(436, 100, [t], size: 8pt, style: "italic")
  // 左组：pre 先于 post（LTP）
  draw.line(P(290, 100), P(290, 54), stroke: st(bluec, 1.8pt))
  draw.line(P(320, 100), P(320, 54), stroke: st(redc, 1.8pt))
  txt(282, 46, [前], size: 6.5pt, fill: bluec)
  txt(314, 46, [后], size: 6.5pt, fill: redc)
  draw.line(P(278, 44), P(350, 44), stroke: st(rgb("#aaaaaa"), 0.5pt))
  txt(305, 36, [LTP], size: 7pt, fill: rgb("#2f8a4a"))
  txt(305, 112, [Δt > 0], size: 6.5pt)
  // 右组：post 先于 pre（LTD）
  draw.line(P(366, 100), P(366, 54), stroke: st(redc, 1.8pt))
  draw.line(P(396, 100), P(396, 54), stroke: st(bluec, 1.8pt))
  txt(358, 46, [后], size: 6.5pt, fill: redc)
  txt(390, 46, [前], size: 6.5pt, fill: bluec)
  txt(381, 36, [LTD], size: 7pt, fill: redc)
  txt(381, 112, [Δt < 0], size: 6.5pt)

  // ================= (c) 两幅 Δw–ΔT 曲线 =================
  txt(250, 150, [(c)], size: 9pt)
  // 左：pre-post（正相关，LTP）
  let lx0 = 280
  let lx1 = 425
  let ly0 = 168
  let ly1 = 300
  draw.line(P(lx0, ly0), P(lx0, ly1), stroke: st(ink, 0.8pt))
  draw.line(P(lx0, ly1), P(lx1, ly1), stroke: st(ink, 0.8pt))
  // 水平零线
  draw.line(P(lx0, (ly0 + ly1) / 2 + 10), P(lx1, (ly0 + ly1) / 2 + 10), stroke: st(rgb("#aaaaaa"), 0.6pt))
  for t in (0, 20, 40, 60, 80) {
    let x = lx0 + t / 80 * (lx1 - lx0)
    txt(x, ly1 + 10, [#t], size: 6pt)
  }
  txt((lx0 + lx1) / 2, ly1 + 22, [Δt [ms]], size: 7pt)
  txt(lx0 - 26, (ly0 + ly1) / 2, [Δw/w [%]], size: 7pt, angle: 90deg)
  txt(lx0 + 6, ly0 + 10, [前—后], size: 6.5pt)
  // 曲线：正 LTP 随 ΔT 指数衰减 + 负 LTD 区
  let c1 = ((0, -0.25), (5, 0.85), (10, 0.45), (20, 0.22), (40, 0.08), (80, 0.0))
  let c2 = ((-80, 0.0), (-40, -0.25), (-20, -0.55), (-10, -0.85))
  // 用像素坐标绘制（横轴含负半轴另画）
  let Xl(t) = lx0 + (t + 80) / 160 * (lx1 - lx0)
  // 重画坐标（-80..80）
  // 清除已画简化坐标后直接重画
  rect(lx0 - 4, ly0 - 4, lx1 + 4, ly1 + 24, fill: white, stroke: none)
  draw.line(P(lx0, ly0), P(lx0, ly1), stroke: st(ink, 0.8pt))
  draw.line(P(lx0, ly1), P(lx1, ly1), stroke: st(ink, 0.8pt))
  let Xl2(t) = lx0 + (t + 80) / 160 * (lx1 - lx0)
  let Yl(v) = ly1 - (v + 1.0) / 2.0 * (ly1 - ly0)
  draw.line(P(Xl2(0), ly0), P(Xl2(0), ly1), stroke: st(ink, 0.7pt))
  draw.line(P(lx0, Yl(0)), P(lx1, Yl(0)), stroke: st(rgb("#aaaaaa"), 0.6pt))
  for t in (-80, -40, 0, 40, 80) {
    txt(Xl2(t), ly1 + 10, [#t], size: 6pt)
  }
  txt((lx0 + lx1) / 2, ly1 + 22, [成对间隔 [ms]], size: 7pt)
  txt(lx0 - 26, (ly0 + ly1) / 2, [Δw/w [%]], size: 7pt, angle: 90deg)
  // 曲线 pre-post: 左负、右正
  let pts = ((-80, -0.35), (-40, -0.25), (-20, -0.55), (-8, -0.85), (0, 0.9), (8, 0.6), (20, 0.3), (40, 0.12), (80, 0.03))
  pl(pts.map(p => (Xl2(p.at(0)), Yl(p.at(1)))), stroke: st(bluec, 1.0pt))
  txt(lx0 + 42, ly0 + 8, [前—后], size: 6.5pt, fill: bluec)

  // 右：post-pre
  let rx0 = 510
  let rx1 = 650
  draw.line(P(rx0, ly0), P(rx0, ly1), stroke: st(ink, 0.8pt))
  draw.line(P(rx0, ly1), P(rx1, ly1), stroke: st(ink, 0.8pt))
  let Xr(t) = rx0 + (t + 80) / 160 * (rx1 - rx0)
  let Yr(v) = ly1 - (v + 1.0) / 2.0 * (ly1 - ly0)
  draw.line(P(Xr(0), ly0), P(Xr(0), ly1), stroke: st(ink, 0.7pt))
  draw.line(P(rx0, Yr(0)), P(rx1, Yr(0)), stroke: st(rgb("#aaaaaa"), 0.6pt))
  for t in (-80, -40, 0, 40, 80) {
    txt(Xr(t), ly1 + 10, [#t], size: 6pt)
  }
  txt((rx0 + rx1) / 2, ly1 + 22, [成对间隔 [ms]], size: 7pt)
  txt(rx0 - 26, (ly0 + ly1) / 2, [Δw/w [%]], size: 7pt, angle: 90deg)
  // 曲线 post-pre: 对称反向
  let pts2 = ((-80, -0.03), (-40, -0.12), (-20, -0.30), (-8, -0.60), (0, -0.90), (8, 0.85), (20, 0.55), (40, 0.25), (80, 0.35))
  pl(pts2.map(p => (Xr(p.at(0)), Yr(p.at(1)))), stroke: st(redc, 1.0pt))
  txt(rx0 + 40, ly0 + 8, [后—前], size: 6.5pt, fill: redc)

  // 图例
  draw.line(P(520, 350), P(542, 350), stroke: st(bluec, 1.0pt))
  txt(546, 350, [模型], size: 6.5pt, anchor: "west")
  txt(600, 350, [实验], size: 6.5pt)
})