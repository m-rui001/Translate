// ============================================================
// 图 16.x 有限状态机（简单词序列）：a / b / c
// 原图：fig_16_fsm_simple.png（384×205 px）
// 两状态 0、1：a 为 0→1，b 为 1→0，c 为状态 1 的自环。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 384
#let H = 205
#let K = kit(W, H, wcm: 9.0)
#let P = K.P
#let txt = K.txt

// 状态圆参数（按原图像素量取）
#let r = 34
#let s0 = (104, 99)
#let s1 = (244, 99)

// 弧线箭头：从 a 到 b，经控制点 c1/c2 的二次贝塞尔
#let arcarr(a, b, c1, c2) = {
  draw.bezier(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)),
    stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.55, fill: ink))
}

#set page(width: 9.0cm, height: 9.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 两个状态圆
  for c in (s0, s1) {
    draw.circle(P(c.at(0), c.at(1)), radius: r * K.u, fill: white, stroke: st(ink, 1.8pt))
  }
  txt(s0.at(0), s0.at(1), [0], size: 13pt, style: "italic")
  txt(s1.at(0), s1.at(1), [1], size: 13pt, style: "italic")

  // 起始箭头
  draw.line(P(36, 99), P(68, 99), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.55, fill: ink))

  // a：0 → 1（上方弧）
  arcarr((129, 76), (219, 76), (150, 52), (200, 52))
  txt(174, 44, [一只], size: 13pt, style: "italic")

  // b：1 → 0（下方弧）
  arcarr((219, 121), (129, 121), (200, 145), (150, 145))
  txt(176, 158, [b], size: 13pt, style: "italic")

  // c：状态 1 的自环（右侧）
  arcarr((273, 86), (271, 112), (335, 78), (335, 122))
  txt(344, 100, [c], size: 13pt, style: "italic")
})
