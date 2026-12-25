// 竖线检测器概率模型：a/b/c 三组 bit 表格与模式识别示例
#set page(width: 15cm, height: 5.31cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, lgray, st
#let K = kit(1122, 397, wcm: 15.0)
#let (P, txt, rect, ln) = (K.P, K.txt, K.rect, K.ln)
// 生成 bit 表格
#let table(ox, oy, seed, rows: 8, cols: 4) = {
  for r in range(rows) {
    let y = oy + r * 16
    txt(ox - 8, y + 8, [#r], size: 4pt, anchor: "end")
    for c in range(cols) {
      let x = ox + c * 18
      rect(x, y, x + 18, y + 16, fill: white, stroke: st(lgray, 0.5pt))
      let bit = calc.rem(calc.floor(calc.abs(calc.sin((r * 7 + c * 13 + seed) * 1.27)) * 4), 2)
      txt(x + 9, y + 8, [#bit], size: 4.5pt)
    }
  }
}
#context canvas({
  draw.rect(P(0,0), P(1122,397), fill: white, stroke: none)
  // a)
  txt(20, 16, [a)], size: 7pt)
  txt(70, 30, [(from h =)], size: 4.5pt)
  table(60, 50, 1.0)
  txt(120, 190, [(data)], size: 5pt)
  // b)
  txt(360, 16, [b)], size: 7pt)
  txt(420, 30, [(from h =)], size: 4.5pt)
  table(410, 50, 2.0)
  txt(500, 196, [data = 1 1 0], size: 5pt)
  // 椭圆圈出两行
  draw.circle(P(448, 120), radius: 1 * K.u, fill: none, stroke: st(ink, 0.8pt))
  // c)
  txt(700, 16, [c)], size: 7pt)
  table(760, 50, 3.0)
  txt(860, 70, [data = 1 1 0], size: 5pt)
  // 右侧 bit 模式示例小框
  for (i, v) in ("1 1 0", "1 0 1").enumerate() {
    txt(920, 130 + i * 40, [p(1,0) * p(1) *], size: 4.5pt)
    txt(980, 142 + i * 40, [=], size: 5pt)
    txt(1000, 130 + i * 40, [0], size: 5pt)
  }
})
