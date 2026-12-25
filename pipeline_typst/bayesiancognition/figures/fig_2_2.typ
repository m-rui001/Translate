// 图 2.2 —— 语言的句法树与“香蕉”所指对象（原图 804×675）
// 说明：上半部是句法分析树（S/VP/PP/NP…… 与词性标注及单词），
//       右下角为黄色香蕉与小猴子的示意插画；颜色、文字与原图一致。
#import "_kit.typ": *
#let W = 804
#let H = 675
#let K = kit(W, H, wcm: 14.0)
#let (P, ln, txt, circle, curve) = (K.P, K.ln, K.txt, K.circle, K.curve)
#let mag = rgb("#a8205f")
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let f = 0.8pt
    let edge(a, b) = ln(a, b, stroke: st(rgb("#333333"), 1.0pt))
    // ---- 上半句法树 ----
    edge((245, 72), (48, 222)); edge((245, 72), (322, 112))
    edge((322, 112), (160, 282)); edge((322, 112), (387, 142))
    edge((387, 142), (276, 292)); edge((387, 142), (465, 196))
    edge((465, 196), (395, 288)); edge((465, 196), (493, 300))
    // 左链
    edge((48, 272), (48, 352)); edge((48, 372), (48, 410)); edge((48, 430), (48, 485))
    edge((48, 505), (127, 554))
    // 第二列
    edge((160, 296), (160, 348)); edge((160, 376), (160, 410)); edge((160, 430), (160, 485))
    edge((160, 505), (127, 554))
    // 第三列
    edge((276, 306), (276, 348)); edge((276, 376), (276, 410)); edge((276, 430), (276, 485))
    edge((276, 505), (337, 576))
    // 第四列
    edge((395, 302), (395, 348)); edge((395, 376), (395, 410)); edge((395, 430), (395, 485))
    edge((395, 505), (410, 532))
    // 第五列
    edge((493, 318), (493, 348)); edge((493, 376), (493, 410)); edge((493, 430), (493, 485))
    edge((493, 505), (410, 532))
    // 下方汇合
    edge((127, 566), (245, 628)); edge((337, 588), (245, 628))
    edge((337, 588), (410, 544)); edge((410, 544), (493, 505)); edge((410, 544), (395, 505))
    let lab(x, y, s, col: ink, size: 9.5pt) = txt(x, y, s, size: size, fill: col)
    lab(245, 70, [S]); lab(322, 112, [VP]); lab(387, 142, [PP]); lab(465, 196, [NP])
    lab(48, 222, [NP]); lab(48, 266, [N]); lab(48, 360, [时间], col: mag); lab(48, 418, [Fnit], col: mag); lab(48, 486, [N]); lab(127, 556, [NP])
    lab(160, 286, [V]); lab(160, 360, [会飞], col: mag); lab(160, 418, [会飞], col: mag); lab(160, 486, [N])
    lab(276, 296, [Prep]); lab(276, 360, [like], col: mag); lab(276, 418, [like], col: mag); lab(276, 486, [V])
    lab(395, 290, [det]); lab(395, 360, [一只], col: mag); lab(395, 418, [一只], col: mag); lab(395, 486, [det])
    lab(493, 302, [N]); lab(493, 360, [箭头.], col: mag); lab(493, 418, [香蕉.], col: mag); lab(493, 486, [N])
    lab(410, 534, [NP]); lab(337, 580, [VP]); lab(245, 630, [S])
    // ---- 右上时钟（代表时间）----
    circle(580, 86, 45, stroke: st(rgb("#555555"), 1.4pt))
    ln((587, 87), (594, 70), stroke: st(rgb("#555555"), 1.6pt))
    ln((587, 87), (601, 86), stroke: st(rgb("#555555"), 1.6pt))
    // ---- 灰蓝色箭头（时间流向）----
    draw.line(P(592, 220), P(785, 74), stroke: st(rgb("#8c98c4"), 1.8pt), mark: (end: "stealth", scale: 0.7, fill: rgb("#8c98c4")))
    // ---- 香蕉 ----
    let yel = rgb("#f4d321")
    curve(((555, 470), (565, 410), (600, 382), (635, 398), (675, 445), (692, 505), (688, 540), (665, 545), (640, 500), (608, 478), (575, 492)), stroke: st(rgb("#3a3a20"), 1.6pt), fill: yel, close: true)
    // 香蕉柄与高光轮廓
    curve(((555, 470), (545, 445), (552, 425), (565, 430), (565, 452)), stroke: st(rgb("#3a3a20"), 1.4pt), fill: rgb("#e0b81e"), close: true)
    curve(((575, 468), (600, 430), (638, 430), (668, 478)), stroke: st(rgb("#f8e26a"), 1.6pt))
    // 小猴子（三只，灰色头与耳朵示意）
    let monkey(cx, cy) = {
      circle(cx, cy, 13, fill: rgb("#777777"), stroke: st(rgb("#333333"), 0.8pt))
      circle(cx - 12, cy - 9, 6, fill: rgb("#888888"), stroke: st(rgb("#333333"), 0.8pt))
      circle(cx + 12, cy - 9, 6, fill: rgb("#888888"), stroke: st(rgb("#333333"), 0.8pt))
      circle(cx, cy + 3, 7, fill: rgb("#c9a98a"))
    }
    monkey(724, 470); monkey(756, 495); monkey(700, 502)
  })
}
