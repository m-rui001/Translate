// 图 1.72 —— 夏科–马里–图斯病（CMT1A，17p11.2）位点的 NAHR 机制
// 原图 877×558
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 877
#let H = 558
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#5b8fd4")
  let yel = rgb("#e8c21e")
  let oran = rgb("#f08a2e")
  let dgrey = rgb("#3a3a3a")
  // A 标题
  txt(8, 14, "A. Mispairing of parental homologs during meiosis", size: 8pt, anchor: "west")
  // 1.4 Mb 括号
  txt(330, 44, "1.4 Mb", size: 6.8pt)
  pl(((240, 56), (240, 48), (430, 48), (430, 56)), stroke: st(dgrey, 0.8pt))
  // 两条同源染色体
  let chrom(x0, y, segs, label_left, label_right) = {
    // segs: (fraction, color, label)
    let total = 480
    let x = x0
    for (f, c, lab, labtop) in segs {
      let w = total * f
      rect(x, y, x + w, y + 24, fill: c, stroke: st(rgb("#333333"), 0.5pt))
      if lab != "" {
        txt(x + w / 2, if labtop { y - 24 } else { y + 42 }, lab, size: 6pt, weight: "bold")
      }
      x += w
    }
    txt(x0 - 8, y + 14, label_left, size: 6.4pt, anchor: "east")
    txt(x0 + total + 8, y + 14, label_right, size: 6.4pt, anchor: "west")
  }
  let seg1 = ((0.22, blue, "CMT1A-REP", true), (0.10, yel, "PMP22", false), (0.62, yel, "", false), (0.06, white, "CMT1A-REP", true), (0.5, oran, "", false))
  // 用精确分段重画：蓝 0-110，黄 110-420（PMP22 黑条 190-200），白 420-440，橙 440-540
  let chromrow(y, second: false) = {
    let x0 = if second { 200 } else { 55 }
    rect(x0, y, x0 + 115, y + 24, fill: blue, stroke: st(rgb("#333333"), 0.5pt))
    rect(x0 + 115, y, x0 + 250, y + 24, fill: yel, stroke: st(rgb("#333333"), 0.5pt))
    rect(x0 + 250, y + 2, x0 + 262, y + 22, fill: rgb("#222222"), stroke: none)
    rect(x0 + 262, y, x0 + 430, y + 24, fill: yel, stroke: st(rgb("#333333"), 0.5pt))
    rect(x0 + 430, y, x0 + 452, y + 24, fill: white, stroke: st(rgb("#333333"), 0.5pt))
    rect(x0 + 452, y, x0 + 530, y + 24, fill: oran, stroke: st(rgb("#333333"), 0.5pt))
    txt(x0 - 8, y + 14, "17p11.2", size: 6.4pt, anchor: "east")
    txt(x0 + 538, y + 14, "17p12", size: 6.4pt, anchor: "west")
    txt(x0 + 60, y - 10, "CMT1A-REP", size: 6pt)
    txt(x0 + 458, y - 10, "CMT1A-REP", size: 6pt)
    txt(x0 + 256, y + 40, "PMP22", size: 6pt, style: "italic")
  }
  chromrow(92)
  chromrow(150, second: true)
  // 交叉线
  ln((491, 112), (509, 150), stroke: st(rgb("#333333"), 1.2pt))
  ln((509, 112), (491, 150), stroke: st(rgb("#333333"), 1.2pt))
  // 大黑箭头
  pl(((590, 195), (615, 235), (605, 235), (605, 255), (575, 255), (575, 235), (565, 235)), fill: rgb("#222222"), stroke: none, close: true)
  // B 标题
  txt(8, 290, "B. Alternate products of nonallelic recombination", size: 8pt, anchor: "west")
  // 串联重复
  chromrow(320, second: true)
  // 重画 B 第一条：蓝 200-315，黄 315-560（黑条 420-432，第二黑条 700-712）
  rect(200, 320, 315, 344, fill: blue, stroke: st(rgb("#333333"), 0.5pt))
  rect(315, 320, 560, 344, fill: yel, stroke: st(rgb("#333333"), 0.5pt))
  rect(420, 322, 432, 342, fill: rgb("#222222"), stroke: none)
  rect(560, 320, 582, 344, fill: white, stroke: st(rgb("#333333"), 0.5pt))
  rect(582, 320, 700, 344, fill: yel, stroke: st(rgb("#333333"), 0.5pt))
  rect(700, 322, 712, 342, fill: rgb("#222222"), stroke: none)
  rect(712, 320, 790, 344, fill: yel, stroke: st(rgb("#333333"), 0.5pt))
  rect(790, 320, 812, 344, fill: white, stroke: st(rgb("#333333"), 0.5pt))
  rect(812, 320, 860, 344, fill: oran, stroke: st(rgb("#333333"), 0.5pt))
  txt(192, 334, "17p11.2", size: 6.4pt, anchor: "east")
  txt(868, 334, "17p12", size: 6.4pt, anchor: "west")
  txt(426, 308, "PMP22", size: 6pt, style: "italic")
  txt(706, 308, "PMP22", size: 6pt, style: "italic")
  txt(300, 358, "Tandem duplication (CMT1A)", size: 6.8pt, anchor: "west")
  // 缺失产物
  rect(200, 385, 315, 409, fill: blue, stroke: st(rgb("#333333"), 0.5pt))
  rect(315, 385, 470, 409, fill: oran, stroke: st(rgb("#333333"), 0.5pt))
  txt(192, 399, "17p11.2", size: 6.4pt, anchor: "east")
  txt(478, 399, "17p12", size: 6.4pt, anchor: "west")
  // 底部文字
  txt(8, 465, "The affected region contains a dosage-sensitive gene named PMP22, which", size: 8pt, anchor: "west")
  txt(8, 487, "encodes a peripheral myelin protein.", size: 8pt, anchor: "west")
})
