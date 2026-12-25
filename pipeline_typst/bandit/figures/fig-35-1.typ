// =====================================================================
// 图 35.1 —— 何时停止游玩？一臂贝叶斯赌博机
// 原图：figures/fig-35-1.png（305×404）
// 一名神情沮丧的玩家站在老虎机前，机器面板显示三个图案与“£34.5”，
// 右侧拉杆高高抬起。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 305
#let H = 404
#let WCM = 8.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe UI", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 玩家头部 ----
  draw.circle(P(140, 52), radius: 36 * u, fill: white, stroke: st(ink, 3.4pt))
  // 帽子（黑色半圆）
  draw.line(P(104, 38), P(118, 10), P(162, 10), P(176, 38), fill: ink, stroke: st(ink, 2pt), close: true)
  draw.line(P(100, 40), P(180, 40), stroke: st(ink, 4pt))
  // 眼睛
  draw.circle(P(124, 50), radius: 9 * u, fill: white, stroke: st(ink, 2.6pt))
  draw.circle(P(156, 50), radius: 9 * u, fill: white, stroke: st(ink, 2.6pt))
  draw.circle(P(125, 51), radius: 3.2 * u, fill: ink, stroke: none)
  draw.circle(P(155, 51), radius: 3.2 * u, fill: ink, stroke: none)
  // 鼻子与嘴
  draw.line(P(140, 56), P(136, 70), P(146, 70), stroke: st(ink, 2.4pt))
  draw.line(P(122, 82), P(160, 82), stroke: st(ink, 2.6pt))

  // ---- 围巾 ----
  draw.line(P(104, 92), P(172, 92), stroke: st(ink, 3pt))
  draw.line(P(118, 94), P(106, 150), P(128, 142), P(130, 94), fill: luma(235), stroke: st(ink, 2.8pt), close: true)
  draw.line(P(146, 94), P(150, 152), P(172, 142), P(164, 94), fill: luma(235), stroke: st(ink, 2.8pt), close: true)

  // ---- 机器机身 ----
  draw.line(P(40, 150), P(200, 150), P(212, 386), P(34, 386), fill: luma(150), stroke: st(ink, 4pt), close: true)

  // 拉杆
  draw.line(P(212, 190), P(266, 96), stroke: st(ink, 6pt))
  draw.circle(P(266, 92), radius: 14 * u, fill: luma(170), stroke: st(ink, 4pt))

  // 卷轴窗口
  rect(64, 232, 186, 288, fill: white, stroke: st(ink, 3pt))
  for x in (106, 146) {
    draw.line(P(x, 234), P(x, 286), stroke: st(ink, 2.6pt))
  }
  // 三个图案（简化：奔跑人形 / 奔跑人形 / 帆船）
  for (cx, kind) in ((85, "run"), (126, "run"), (166, "boat")) {
    if kind == "run" {
      draw.line(P(cx - 6, 258), P(cx, 250), P(cx + 6, 256), stroke: st(ink, 2.2pt))
      draw.line(P(cx, 250), P(cx - 2, 268), P(cx + 8, 272), stroke: st(ink, 2.2pt))
    } else {
      draw.line(P(cx - 10, 270), P(cx + 10, 270), P(cx + 4, 278), P(cx - 4, 278), fill: ink, stroke: st(ink, 2pt), close: true)
      draw.line(P(cx, 270), P(cx, 250), P(cx + 10, 266), fill: luma(220), stroke: st(ink, 2pt), close: true)
    }
  }

  // 金额显示
  rect(92, 306, 158, 342, fill: white, stroke: st(ink, 3pt))
  txt(125, 324, [£34.5], size: 13.5pt, weight: "bold")
})
