// =====================================================================
// 图（第 16 章 图 6）—— 拉丁铭文（第 16 章图版）
// 原图：pipeline_typst/livedreligion/figures/ga_p338.jpg（549×1055）
// 上中下为三张石刻照片，底部为手绘释文（D I S  C V M A E D E ...）。
// 以矢量重现三幅灰色图版与底部释文版面；文字逐行照录原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8
#let u = W / 549
#set page(width: W * 1cm, height: 1055 * u * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Times New Roman", "Noto Serif SC"), size: 8pt)
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(549, 1055), fill: white, stroke: none)

  // 灰色照片图版（三幅）
  draw.rect(P(8, 10), P(541, 330), fill: rgb("#8f8f8f"), stroke: 1pt + rgb("#333333"))
  for i in range(0, 28) {
    let x = 20 + calc.rem(i * 37, 500)
    let y = 26 + calc.rem(i * 61, 290)
    draw.line(P(x, y), P(x + 24, y + 14), stroke: 0.8pt + rgb("#6c6c6c"))
  }
  // 顶栏黑白相间的标尺
  for k in range(0, 6) {
    let x = 10 + k * 22
    draw.rect(P(x, 10), P(x + 22, 22), fill: (if calc.rem(k, 2) == 0 { rgb("#eeeeee") } else { rgb("#222222") }), stroke: 0.5pt + rgb("#222222"))
  }
  draw.rect(P(8, 400), P(541, 700), fill: rgb("#7d7d7d"), stroke: 1pt + rgb("#333333"))
  for i in range(0, 24) {
    let x = 18 + calc.rem(i * 43, 500)
    let y = 414 + calc.rem(i * 53, 270)
    draw.line(P(x, y), P(x + 22, y + 18), stroke: 0.8pt + rgb("#5e5e5e"))
  }
  // 底部白底：手写释文
  draw.rect(P(8, 708), P(541, 1050), fill: white, stroke: 1pt + rgb("#333333"))
  let lines = (
    ("DIIS CVMAEDE", 762, 40),
    ("ET IA CVAA QVI", 822, 40),
    ("VOTO MISIS CO", 884, 40),
    ("TVR", 946, 24),
    ("G C CALP RVFI", 1008, 38),
    ("NVS V C", 1050, 32),
  )
  for (t, yy, sz) in lines {
    draw.content(P(24, yy), text(size: sz * 1pt, weight: "regular", fill: rgb("#222222"))[#t], anchor: "west")
  }
  // 字母间的手绘小点/横线
  draw.circle(P(160, 1018), radius: 2pt, fill: rgb("#333333"), stroke: none)
  draw.circle(P(250, 1018), radius: 2pt, fill: rgb("#333333"), stroke: none)
  draw.circle(P(340, 1018), radius: 2pt, fill: rgb("#333333"), stroke: none)
})
