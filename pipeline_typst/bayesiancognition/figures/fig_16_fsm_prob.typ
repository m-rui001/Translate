// ============================================================
// 图 16.x 带转移概率的有限状态机：1:a、2/3:b、1/3:c
// 原图：fig_16_fsm_prob.png（430×225 px）
// 两状态 0、1：a 为 0→1（概率 1），b 为 1→0（2/3），c 为状态 1 自环（1/3）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 430
#let H = 225
#let K = kit(W, H, wcm: 10.0)
#let P = K.P
#let txt = K.txt

#let r = 34
#let s0 = (102, 107)
#let s1 = (242, 107)

#let arcarr(a, b, c1, c2) = {
  draw.bezier(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)),
    stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.55, fill: ink))
}

#set page(width: 10.0cm, height: 10.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for c in (s0, s1) {
    draw.circle(P(c.at(0), c.at(1)), radius: r * K.u, fill: white, stroke: st(ink, 1.8pt))
  }
  txt(s0.at(0), s0.at(1), [0], size: 13pt, style: "italic")
  txt(s1.at(0), s1.at(1), [1], size: 13pt, style: "italic")

  // 起始箭头
  draw.line(P(34, 108), P(66, 108), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.55, fill: ink))

  // a：0 → 1（上方弧），概率 1
  arcarr((127, 84), (217, 84), (148, 60), (198, 60))
  txt(184, 52, [$1 : a$], size: 13pt)

  // b：1 → 0（下方弧），概率 2/3
  arcarr((217, 130), (127, 130), (198, 154), (148, 154))
  txt(174, 168, [$frac(2, 3) : b$], size: 13pt)

  // c：状态 1 自环（右侧），概率 1/3
  arcarr((271, 94), (269, 120), (330, 86), (330, 128))
  txt(358, 110, [$frac(1, 3) : c$], size: 13pt)
})
