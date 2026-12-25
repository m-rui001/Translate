// 图 1.5 —— 类别学习中的形状与材质抽象（原图 1040×525）
// (a) “dax” 形状示意与辨别问题；(b) 抽象原则到类别结构与数据。
#import "_kit.typ": *
#let W = 1040
#let H = 525
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, circle, ln, arr, curve) = (K.rect, K.txt, K.circle, K.ln, K.arr, K.curve)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // (a) dax 形状与三个候选
    txt(22, 28, [(一只)], size: 10pt)
    let dax(x, y, s: 1.0) = {
      // 上部双叉、下部细柄的“dax”轮廓
      (K.polygon)(((x - 15 * s, y - 18 * s), (x + 15 * s, y - 22 * s), (x + 18 * s, y - 2 * s), (x + 6 * s, y + 8 * s), (x + 5 * s, y + 28 * s), (x - 5 * s, y + 26 * s), (x - 7 * s, y + 7 * s), (x - 17 * s, y - 1 * s)), fill: rgb("#d8d8d8"), stroke: st(ink, 1.0pt))
      for i in range(5) { circle(x - 8 * s + (calc.rem(i, 3)) * 7 * s, y - 8 * s + (calc.quo(i, 3)) * 10 * s, 1.6 * s, fill: ink) }
    }
    dax(108, 82, s: 1.2)
    txt(65, 122, [This], size: 9pt); txt(65, 139, [是一只达克斯.], size: 9pt)
    txt(92, 182, [哪个是 the 达克斯?], size: 9pt)
    // 候选：弯钩、dax、长条
    curve(((70, 240), (62, 222), (80, 212), (94, 232)), stroke: st(ink, 1.1pt))
    dax(170, 236, s: 0.75)
    (K.pl)(((96, 285), (124, 275), (166, 282), (154, 298), (112, 295)), stroke: st(ink, 1.0pt), close: true, fill: rgb("#d8d8d8"))
    // (b)
    txt(290, 28, [(b)], size: 10pt)
    txt(292, 168, [抽象], size: 9pt); txt(292, 188, [原则], size: 9pt)
    arr((292, 215), (292, 302), col: ink, t: 0.9pt)
    txt(292, 312, [结构], size: 9pt); txt(292, 332, [的类别 $i$], size: 9pt)
    arr((292, 355), (292, 420), col: ink, t: 0.9pt)
    txt(292, 434, [用于…的数据], size: 9pt); txt(292, 454, [类别 $i$], size: 9pt)
    txt(696, 58, $lambda$, size: 9pt)
    arr((696, 66), (696, 96), col: ink, t: 0.8pt)
    txt(630, 110, $alpha_("形状") = 0.1$, size: 8pt)
    txt(800, 110, $alpha_("material") = 5$, size: 8pt)
    txt(570, 142, $phi_("形状")$, size: 8pt); txt(790, 142, $phi_("material")$, size: 8pt)
    let bars(x0, y0, hs, col) = {
      ln((x0, y0 + 10), (x0 + 78, y0 + 10), stroke: st(ink, 1.0pt))
      for (i, h) in hs.enumerate() {
        let x = x0 + 4 + i * 9
        rect(x, y0 + 10 - h, x + 5, y0 + 10, fill: col, stroke: none)
      }
    }
    bars(612, 146, (5, 8, 6, 7, 5, 6, 8), rgb("#222222"))
    bars(812, 146, (5, 8, 6, 7, 5, 6, 8), rgb("#222222"))
    // 四个类别 θ
    for (x, nm) in ((486, "wib"), (576, "zup"), (666, "div"), (756, "lug"), (910, "达克斯")) {}
    for (tx, ty) in ((486, 240), (576, 240), (666, 240), (756, 240), (910, 240)) {
      arr((700, 166), (tx + 20, ty - 4), col: ink, t: 0.7pt)
    }
    txt(486, 188, $theta_("material")$, size: 7.5pt)
    txt(486, 224, $theta_("形状")$, size: 7.5pt)
    // θ 柱形（上=material，下=shape）
    let theta(x, hm, hs) = {
      bars(x, 236, hm, rgb("#222222"))
      ln((x, 270), (x + 76, 270), stroke: st(ink, 1.0pt))
      for (i, h) in hs.enumerate() {
        let xx = x + 4 + i * 9
        rect(xx, 270 - h, xx + 5, 270, fill: rgb("#222222"), stroke: none)
      }
    }
    theta(452, (6, 3, 6, 4, 5, 3, 5), (0, 0, 0, 0, 0, 0, 0))
    theta(544, (6, 4, 5, 3, 6, 4, 5), (0, 0, 0, 0, 0, 0, 22))
    theta(634, (5, 4, 6, 4, 5, 3, 5), (0, 0, 0, 0, 0, 0, 20))
    theta(724, (5, 4, 5, 4, 5, 4, 5), (0, 0, 0, 0, 0, 0, 20))
    theta(880, (5, 6, 5, 4, 5, 3, 5), (0, 0, 0, 0, 0, 0, 16))
    // 向下箭头与类别标签
    for x in (486, 576, 666, 756, 910) { arr((x, 282), (x, 320), col: ink, t: 0.8pt) }
    txt(486, 336, ["wib"], size: 8.5pt); txt(576, 336, ["zup"], size: 8.5pt)
    txt(666, 336, ["div"], size: 8.5pt); txt(756, 336, ["lug"], size: 8.5pt)
    txt(910, 334, ["达克斯"], size: 8.5pt)
    txt(846, 366, [⋯], size: 12pt)
    // 底部四个类别对象示意
    let c = rgb("#bdbdbd")
    // wib：门形/矩形块
    rect(456, 360, 488, 400, fill: c, stroke: st(ink, 0.9pt)); rect(492, 360, 516, 400, fill: c, stroke: st(ink, 0.9pt))
    // zup：椭圆切片
    (K.ellipse)(578, 384, 32, 18, fill: c, stroke: st(ink, 0.9pt)); (K.ellipse)(580, 418, 30, 16, fill: c, stroke: st(ink, 0.9pt))
    for i in range(3) { circle(565 + i * 12, 382 + (calc.rem(i, 2)) * 4, 2, fill: ink) }
    // div：带孔团块
    (K.ellipse)(668, 384, 30, 16, fill: c, stroke: st(ink, 0.9pt)); (K.ellipse)(668, 416, 26, 14, fill: c, stroke: st(ink, 0.9pt))
    // lug：长条弯曲物
    (K.pl)(((748, 360), (770, 366), (774, 430), (758, 436), (750, 390)), stroke: st(ink, 0.9pt), close: true, fill: c)
    (K.pl)(((784, 360), (812, 364), (816, 436), (790, 440), (782, 390)), stroke: st(ink, 0.9pt), close: true, fill: c)
    // dax
    dax(910, 394, s: 0.9)
  })
}
