// ============================================================
// 图 16.x 有限状态机：if … / then … 五状态（0–4）
// 原图：fig_16_fsm_ifthen.png（755×259 px）
// 0→1 if…，1→2 then…，2→3 if…，3→4 then…；2→0、4→0 为返回弧。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 755
#let H = 259
#let K = kit(W, H, wcm: 15.0)
#let P = K.P
#let txt = K.txt

#let r = 31
// 五个状态圆的圆心（按原图像素量取）
#let cs = ((108, 98), (246, 98), (383, 98), (538, 98), (688, 98))

#let arcarr(a, b, c1, c2, w: 1.7pt) = {
  draw.bezier(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)),
    stroke: st(ink, w), mark: (end: "stealth", scale: 0.55, fill: ink))
}

#set page(width: 15.0cm, height: 15.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 状态圆与编号
  for (i, c) in cs.enumerate() {
    draw.circle(P(c.at(0), c.at(1)), radius: r * K.u, fill: white, stroke: st(ink, 1.5pt))
    txt(c.at(0), c.at(1), [#i], size: 13pt, style: "italic")
  }

  // 起始箭头
  draw.line(P(34, 99), P(74, 99), stroke: st(ink, 1.7pt), mark: (end: "stealth", scale: 0.55, fill: ink))

  // 上方四条前向弧
  arcarr((133, 76), (218, 76), (150, 55), (200, 55))
  arcarr((271, 76), (355, 76), (288, 55), (338, 55))
  arcarr((408, 76), (510, 76), (432, 55), (486, 55))
  arcarr((564, 76), (660, 76), (585, 55), (640, 55))
  txt(176, 48, [#text(style: "italic")[如果] ...], size: 12pt)
  txt(306, 48, [#text(style: "italic")[则] ...], size: 12pt)
  txt(452, 48, [#text(style: "italic")[如果] ...], size: 12pt)
  txt(607, 48, [#text(style: "italic")[则] ...], size: 12pt)

  // 下方返回弧：2 → 0 与 4 → 0
  arcarr((370, 121), (135, 118), (320, 152), (185, 152))
  arcarr((668, 123), (126, 116), (645, 212), (165, 218))
})
