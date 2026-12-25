// 图 4.3 —— 原因与结果的概率推断：三类任务示意（原图 977×1535）
// (a) 因果图模型（五个因素 F1–F5、共同原因与结果）；(b)(c) 推理任务中的条件概率示意。
#import "_kit.typ": *
#let W = 977
#let H = 1535
#let K = kit(W, H, wcm: 12.5)
#let (rect, txt, ln, arr, circle, pl) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.pl)
#set page(width: 12.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let f(x, y, s) = { circle(x, y, 18, fill: white, stroke: st(ink, 1.1pt)); txt(x, y, s, size: 9pt) }
    // 上半：因果图
    txt(48, 60, [(一只)], size: 11pt)
    f(300, 130, $F_1$); f(520, 150, $F_2$); f(740, 170, $F_3$)
    f(640, 350, $F_4$); f(300, 420, $F_5$)
    let circ(x, y) = { circle(x, y, 22, fill: white, stroke: st(ink, 1.1pt)); txt(x, y, [C], size: 9pt) }
    arr((318, 140), (400, 540), col: ink, t: 0.8pt)
    arr((520, 168), (448, 540), col: ink, t: 0.8pt)
    arr((740, 188), (640, 330), col: ink, t: 0.8pt)
    arr((620, 360), (460, 550), col: ink, t: 0.8pt)
    arr((322, 410), (410, 542), col: ink, t: 0.8pt)
    // 中段：概率表/任务说明框
    txt(48, 650, [(b)], size: 11pt)
    for i in range(4) {
      rect(80, 690 + i * 110, 890, 772 + i * 110, fill: white, stroke: st(ink, 0.8pt))
      txt(110, 730 + i * 110, [任务 ] + str(i + 1), size: 9pt, anchor: "west")
      for k in range(4) {
        txt(300 + k * 130, 730 + i * 110, [$P(F_#(k+1) | C = 1)$], size: 8pt)
      }
    }
    // 下半：(c) 任务比较柱状/曲线
    txt(48, 1170, [(c)], size: 11pt)
    rect(80, 1200, 890, 1480, fill: white, stroke: st(ink, 0.8pt))
    let groups = ("强原因", "弱原因", "共同原因", "解释消除")
    for (i, g) in groups.enumerate() {
      let x = 150 + i * 200
      txt(x, 1460, g, size: 8pt)
      for k in range(3) {
        let h = 30 + calc.rem(i * 7 + k * 13, 11) * 9
        rect(x - 30 + k * 22, 1435 - h, x - 14 + k * 22, 1435, fill: rgb("#3a3a3a"), stroke: none)
      }
    }
    ln((110, 1435), (860, 1435), stroke: st(ink, 0.8pt))
    ln((110, 1215), (110, 1435), stroke: st(ink, 0.8pt))
  })
}
