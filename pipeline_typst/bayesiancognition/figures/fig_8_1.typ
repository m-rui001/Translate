// 图 8.1 —— 层级推理的四个层级（结构形式、图结构、属性扩展、数据）（原图 1039×828）
#import "_kit.typ": *
#let W = 1039
#let H = 828
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, arr) = (K.rect, K.txt, K.ln, K.circle, K.arr)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 左侧层级与向下箭头
    txt(30, 64, [层级 4: 结构形式], size: 10pt, anchor: "west")
    arr((54, 104), (54, 192), col: ink, t: 0.8pt, scale: 0.45)
    txt(30, 232, [层级 3: 图结构], size: 10pt, anchor: "west")
    arr((54, 278), (54, 430), col: ink, t: 0.8pt, scale: 0.45)
    txt(30, 480, [层级 2: 属性扩展], size: 10pt, anchor: "west")
    arr((54, 540), (54, 690), col: ink, t: 0.8pt, scale: 0.45)
    txt(30, 748, [层级 1: 数据], size: 10pt, anchor: "west")
    // 右侧树
    txt(712, 62, [树], size: 10pt)
    arr((722, 80), (722, 124), col: ink, t: 0.8pt, scale: 0.4)
    txt(722, 140, [$S$], size: 11pt)
    let node(x, y, s) = txt(x, y, s, size: 9pt, angle: 55deg)
    // 树骨架
    ln((722, 144), (722, 170), stroke: st(ink, 0.8pt))
    ln((620, 170), (840, 170), stroke: st(ink, 0.8pt))
    ln((620, 170), (620, 205), stroke: st(ink, 0.8pt)); ln((692, 170), (692, 205), stroke: st(ink, 0.8pt))
    ln((770, 170), (770, 205), stroke: st(ink, 0.8pt)); ln((840, 170), (840, 205), stroke: st(ink, 0.8pt))
    ln((532, 205), (692, 205), stroke: st(ink, 0.8pt))
    for x in (532, 590, 648, 692) { ln((x, 205), (x, 238), stroke: st(ink, 0.8pt)) }
    ln((770, 205), (840, 205), stroke: st(ink, 0.8pt))
    ln((770, 205), (770, 238), stroke: st(ink, 0.8pt)); ln((840, 205), (840, 238), stroke: st(ink, 0.8pt))
    ln((648, 205), (770, 205), stroke: st(ink, 0.8pt))
    let leaves = (("黑猩猩", 512), ("大猩猩", 544), ("马", 588), ("牛", 620), ("大象", 660), ("犀牛", 700), ("老鼠", 742), ("松鼠", 782), ("海豚", 826), ("海豹", 868))
    for (s, x) in leaves {
      ln((x, 238), (x, 258), stroke: st(ink, 0.8pt))
      node(x, 286, s)
    }
    // 属性扩展部分：列 e1..e_new，行动物
    let cols = ("e_1", "e_2", "e_3", "e_4", "e_5", "⋯", "e_n", "e_新")
    let cxs = (474, 558, 642, 712, 790, 852, 922, 990)
    for (i, c) in cols.enumerate() {
      txt(cxs.at(i), 340, $#c$, size: 9pt)
      arr((cxs.at(i), 352), (cxs.at(i) - (if i == 0 { 30 } else if i < 5 { 80 } else if i == 7 { 20 } else { 20 }), 372), col: ink, t: 0.8pt, scale: 0.35)
    }
    let animals = ("黑猩猩", "大猩猩", "马", "牛", "大象", "犀牛", "老鼠", "松鼠", "海豚", "海豹")
    for (r, a) in animals.enumerate() {
      let y = 388 + r * 21
      txt(440, y, a, size: 9pt, anchor: "east")
      for c in range(8) {
        let fillc = if calc.rem(r * 13 + c * 7 + calc.quo(r * c, 2) * 5, 17) < 7 { ink } else if calc.rem(r * 5 + c * 11, 19) < 3 { rgb("#666666") } else { white }
        circle(cxs.at(c), y, 7, fill: fillc, stroke: st(ink, 0.8pt))
      }
    }
    // 数据层：d 列与 ? 标记
    let dcols = ("d_1", "d_2", "d_3", "d_4", "d_5", "⋯", "d_n", "d_新")
    for (i, c) in dcols.enumerate() {
      txt(474 + i * 70, 606, $#c$, size: 9pt)
      ln((474 + i * 70, 590), (474 + i * 70, 618), stroke: st(ink, 0.8pt))
    }
    for (r, a) in animals.enumerate() {
      let y = 640 + r * 21
      txt(440, y, a, size: 9pt, anchor: "east")
      for c in range(8) {
        let v = calc.rem(r * 11 + c * 17 + calc.quo(r * c, 3) * 7, 13)
        if v < 3 {
          txt(474 + c * 70, y, [$?$], size: 9pt)
        } else {
          let fillc = if v < 7 { ink } else { white }
          circle(474 + c * 70, y, 7, fill: fillc, stroke: st(ink, 0.8pt))
        }
      }
    }
  })
}
