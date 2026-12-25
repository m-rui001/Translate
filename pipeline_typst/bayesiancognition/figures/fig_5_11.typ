// 图 5.11 —— 类别学习实验中隐藏状态与推断/预测反应序列（原图 906×665）
#import "_kit.typ": *
#let W = 906
#let H = 665
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 顶部四个高斯分布 A-D
    let curves = ((rgb("#c8c8c8"), 150), (rgb("#b0b0b0"), 230), (rgb("#909090"), 310), (rgb("#303030"), 390))
    for (col, cx) in curves {
      let pts = range(0, 41).map(i => {
        let x = cx - 75 + i * 3.75
        let y = 70 - 36 * calc.exp(-calc.pow((i - 20) / 8, 2))
        (x, y)
      })
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(col, 1.2pt))
      txt(cx, 30, if cx == 150 { [一只] } else if cx == 230 { [B] } else if cx == 310 { [C] } else { [D] }, size: 10pt)
    }
    // 左侧灰色刺激区域
    rect(100, 86, 480, 620, fill: rgb("#e2e2e2"), stroke: st(ink, 0.8pt))
    txt(48, 386, [试次], size: 9pt)
    ln((60, 280), (60, 440), stroke: st(ink, 0.9pt)); ln((52, 428), (60, 444), stroke: st(ink, 0.9pt)); ln((68, 428), (60, 444), stroke: st(ink, 0.9pt))
    // 24 个 X 刺激位置
    let xs = ((176, 178), (182, 157), (168, 278), (218, 268), (203, 330), (222, 436), (192, 404), (275, 508), (240, 494), (270, 536), (150, 132), (138, 118), (90, 884), (108, 922), (398, 538), (405, 558), (435, 570), (432, 610), (372, 524), (360, 548), (366, 564), (442, 636), (458, 630), (530, 580))
    for (x, y) in xs { txt(x, y, [X], size: 10pt) }
    // 底部四段编号条
    let segs = ((1, rgb("#9a9a9a")), (2, rgb("#7a7a7a")), (3, rgb("#555555")), (4, rgb("#2e2e2e")))
    for (i, (lab, col)) in segs.enumerate() {
      rect(100 + i * 95, 635, 100 + (i + 1) * 95, 680, fill: col, stroke: st(ink, 0.8pt))
      txt(100 + i * 95 + 47, 658, str(lab), size: 11pt, fill: if i == 3 { white } else { ink })
    }
    // 右侧三个文本列
    txt(580, 204, [隐藏], size: 10pt); txt(580, 226, [状态], size: 10pt)
    txt(720, 170, [示例反应], size: 10pt)
    txt(696, 204, [推断], size: 10pt); txt(850, 204, [预测], size: 10pt)
    let seq = ("一只","一只","一只","一只","一只","B","B","B","B","D","D","D","D","D","D","D","D","D","D","一只","一只","一只","一只","B","B","一只","一只","一只","一只")
    for (i, s) in seq.enumerate() {
      let yy = 250 + i * 23.5
      let col = if s == "一只" { rgb("#9a9a9a") } else if s == "B" { rgb("#7a7a7a") } else if s == "C" { rgb("#555555") } else { rgb("#2e2e2e") }
      circle(585, yy, 10, fill: col, stroke: st(ink, 0.7pt)); txt(585, yy, s, size: 7.5pt, fill: if s == "D" { white } else { ink })
      let inf1 = if i < 5 { "一只" } else if i < 11 { "B" } else if i < 18 { "D" } else if i < 23 { "一只" } else { "B" }
      let inf2 = if i < 9 { "一只" } else if i < 14 { "B" } else if i < 20 { "D" } else if i < 24 { "一只" } else { "B" }
      let pred1 = if i < 9 { 1 } else if i < 18 { 4 } else if i < 25 { 1 } else { 3 }
      let pred2 = if i < 9 { 1 } else if i < 14 { 2 } else if i < 20 { 4 } else if i < 25 { 1 } else { 4 }
      let boxed(x, s, fill) = {
        circle(x, yy, 9, fill: fill, stroke: st(ink, 0.7pt)); txt(x, yy, s, size: 7.5pt)
      }
      boxed(670, inf1, if inf1 == "D" { rgb("#2e2e2e") } else { rgb("#9a9a9a") })
      boxed(705, inf2, if inf2 == "D" { rgb("#2e2e2e") } else { rgb("#7a7a7a") })
      boxed(795, str(pred1), rgb("#b8b8b8")); boxed(835, str(pred2), rgb("#b8b8b8"))
    }
    txt(700, 230, [S1   S2], size: 9pt); txt(805, 230, [S1   S2], size: 9pt)
  })
}
