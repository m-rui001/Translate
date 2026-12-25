// 图 10.8 —— 人类与模型对动物简笔画的相似性表征（原图 1040×549）
// 左：逐画探索轨迹；右：t-SNE 嵌入，四类（长颈鹿/马/猫/狗）用不同符号与颜色。
#import "_kit.typ": *
#let W = 1040
#let H = 549
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 左框：探索轨迹
    rect(22, 44, 504, 536, fill: white, stroke: st(ink, 1.0pt))
    let trails = (
      (rgb("#222222"), ((92, 300), (120, 260), (160, 280), (140, 230), (200, 290), (250, 250), (210, 310), (280, 280), (250, 330))),
      (rgb("#e09090"), ((300, 280), (340, 240), (380, 270), (320, 310), (420, 330), (360, 360), (460, 380))),
      (rgb("#d04040"), ((110, 300), (160, 360), (200, 310), (240, 380), (280, 300), (320, 340), (360, 300), (400, 350))),
      (rgb("#a0a0a0"), ((92, 280), (130, 200), (170, 240), (200, 180), (240, 220), (270, 260), (320, 230), (370, 250), (420, 320)))
    )
    for (col, pts) in trails {
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(col, 0.9pt))
    }
    circle(320, 220, 8, fill: rgb("#c02020"), stroke: none)
    circle(374, 236, 8, fill: rgb("#202020"), stroke: none)
    circle(285, 356, 7, fill: rgb("#f08080"), stroke: none)
    // 右框：t-SNE 嵌入
    rect(536, 44, 1018, 536, fill: white, stroke: st(ink, 1.0pt))
    // 四类点
    let colors = (rgb("#d02020"), rgb("#222222"), rgb("#20a050"), rgb("#2a4ac0"))
    let centers = ((150, 360), (220, 180), (360, 380), (380, 290))
    for k in range(4) {
      let (cx, cy) = centers.at(k)
      for i in range(42) {
        let u = calc.rem(i * 37 + k * 23, 89) / 89.0
        let v = calc.rem(i * 53 + k * 31 + 7, 97) / 97.0
        let r = 20 + 55 * calc.sqrt(u)
        let ang = v * 6.283
        let x = 660 + (cx - 150) * 1.3 + calc.cos(ang) * r * 0.9
        let y = 300 + (cy - 180) * 0.9 + calc.sin(ang) * r * 0.8
        if k == 0 { txt(x, y, [×], size: 9pt, fill: colors.at(0)) }
        if k == 1 { circle(x, y, 6, fill: white, stroke: st(colors.at(1), 1.0pt)) }
        if k == 2 { txt(x, y, [+], size: 9pt, fill: colors.at(2)) }
        if k == 3 { txt(x, y, [✱], size: 10pt, fill: colors.at(3)) }
      }
    }
    // 图标圆圈（动物简笔画）
    let icon(cx, cy, col) = {
      circle(cx, cy, 34, fill: white, stroke: st(col, 1.1pt))
      // 简笔四足
      (K.pl)(((cx - 14, cy + 14), (cx - 10, cy - 10), (cx + 4, cy - 8), (cx + 12, cy + 6), (cx + 16, cy + 16)), stroke: st(ink, 1.0pt))
      ln((cx - 10, cy - 10), (cx - 16, cy - 18), stroke: st(ink, 1.0pt)); ln((cx + 4, cy - 8), (cx + 6, cy - 18), stroke: st(ink, 1.0pt))
    }
    icon(868, 138, rgb("#222222")); icon(596, 260, rgb("#222222"))
    icon(552, 360, rgb("#d02020")); icon(600, 482, rgb("#d02020"))
    icon(700, 344, rgb("#2a4ac0")); icon(736, 440, rgb("#2a4ac0"))
    icon(858, 440, rgb("#20a050")); icon(916, 390, rgb("#20a050"))
    // 图例
    txt(914, 114, [$times$ 长颈鹿], size: 9pt, anchor: "west", fill: colors.at(0))
    txt(914, 138, [$circle$ 马], size: 9pt, anchor: "west", fill: colors.at(1))
    txt(914, 162, [$+$ 猫], size: 9pt, anchor: "west", fill: colors.at(2))
    txt(914, 186, [$ast$ 狗], size: 9pt, anchor: "west", fill: colors.at(3))
  })
}
