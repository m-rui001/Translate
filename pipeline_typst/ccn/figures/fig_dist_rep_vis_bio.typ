// 视觉生物分布式表征：12 个形状调谐单元及其响应值、脉冲放电栅格
#set page(width: 15cm, height: 11.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1598
#let H = 1186
#let K = kit(W, H, wcm: 15.0)
#let (P, txt, rect, ln, curve, circle, arr) = (K.P, K.txt, K.rect, K.ln, K.curve, K.circle, K.arr)
// 形状：0 圆、1 不规则团块、2 三角、3 长条
#let shape(kind, cx, cy, r) = {
  if kind == 0 {
    circle(cx, cy, r, fill: rgb("#111111"), stroke: none)
  } else if kind == 1 {
    curve(((cx - r, cy), (cx - r * 0.6, cy - r), (cx, cy - r * 0.7), (cx + r * 0.7, cy - r * 0.9),
           (cx + r, cy - r * 0.1), (cx + r * 0.7, cy + r * 0.8), (cx, cy + r * 0.7), (cx - r * 0.7, cy + r)), stroke: none, fill: rgb("#111111"), close: true)
  } else if kind == 2 {
    curve(((cx - r, cy + r * 0.8), (cx, cy - r), (cx + r, cy + r * 0.8)), stroke: none, fill: rgb("#111111"), close: true)
  } else {
    curve(((cx - r, cy + r * 0.5), (cx - r * 0.4, cy - r * 0.7), (cx + r * 0.6, cy - r * 0.5), (cx + r, cy + r * 0.4), (cx, cy + r * 0.6)), stroke: none, fill: rgb("#111111"), close: true)
  }
}
// 单个单元：上方形状、下方数值与脉冲
#let unit(cx, cy, kind, val, spikes) = {
  shape(kind, cx, cy - 40, 30)
  txt(cx + 8, cy + 18, [#val], size: 10pt)
  // 基线
  ln((cx - 52, cy + 44), (cx + 66, cy + 44), stroke: st(ink, 0.7pt))
  for i in range(spikes) {
    let x = cx - 42 + calc.rem(i * 5.5, 90)
    let h = 8 + calc.rem(i * 7.3, 26)
    ln((x, cy + 44), (x, cy + 44 - h), stroke: st(ink, 0.8pt))
  }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 左侧 4x3 单元阵列
  let vals = (("1.0", 9), ("0", 0), ("0", 0), ("0.01", 1),
              ("0.01", 1), ("0.49", 5), ("0.22", 4), ("0.15", 3),
              ("0", 0), ("0.05", 1), ("1.36", 10), ("0.82", 8))
  let kinds = (0, 0, 1, 1, 0, 2, 1, 1, 3, 3, 0, 1)
  for i in range(12) {
    let col = calc.rem(i, 4)
    let row = calc.floor(i / 4)
    let cx = 100 + col * 145
    let cy = 100 + row * 130
    unit(cx, cy, kinds.at(i), vals.at(i).at(0), vals.at(i).at(1))
  }
  // 右侧：耳朵/头部轮廓示意（小脑回）
  curve(((1000, 250), (1020, 180), (1100, 140), (1200, 130), (1300, 150), (1360, 210), (1370, 290),
         (1330, 360), (1260, 400), (1180, 410), (1110, 390), (1050, 350), (1010, 300)), stroke: st(ink, 1.4pt))
  curve(((1130, 260), (1180, 230), (1240, 240), (1290, 290), (1260, 340), (1190, 350), (1140, 320)), stroke: st(ink, 1.2pt))
  curve(((1090, 380), (1120, 450), (1180, 500), (1260, 500), (1320, 450)), stroke: st(ink, 1.2pt))
  // 比例尺：30 spikes/s 竖标 + 2 s 横标
  ln((1450, 610), (1450, 500), stroke: st(ink, 1.5pt))
  ln((1450, 610), (1450 + 90, 610), stroke: st(ink, 1.5pt))
  txt(1400, 500, [30], size: 10pt, anchor: "end")
  txt(1420, 540, [1/s], size: 10pt, anchor: "end")
  txt(1500, 660, [2 s], size: 10pt)
})
