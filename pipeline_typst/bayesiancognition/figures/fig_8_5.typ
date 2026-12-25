// 图 8.5 —— 层级结构推理的四个层级：TREE/S、e_i、d_i（原图 1029×982）
#import "_kit.typ": *
#let W = 1029
#let H = 982
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    txt(24, 64, [层级 4: 结构形式], size: 10pt, anchor: "west")
    arr((52, 108), (52, 198), col: ink, t: 0.9pt, scale: 0.5)
    txt(24, 232, [层级 3: 图结构], size: 10pt, anchor: "west")
    arr((52, 278), (52, 498), col: ink, t: 0.9pt, scale: 0.5)
    txt(24, 512, [层级 2: 属性扩展], size: 10pt, anchor: "west")
    arr((52, 552), (52, 802), col: ink, t: 0.9pt, scale: 0.5)
    txt(24, 836, [层级 1: 数据], size: 10pt, anchor: "west")
    // 顶部 TREE / S
    txt(712, 58, [树], size: 11pt)
    arr((712, 74), (712, 108), col: ink, t: 0.8pt, scale: 0.4)
    txt(712, 124, [$S$], size: 11pt)
    // 系统发育树
    ln((712, 146), (712, 172), stroke: st(ink, 0.8pt))
    ln((620, 172), (834, 172), stroke: st(ink, 0.8pt))
    ln((620, 172), (620, 208), stroke: st(ink, 0.8pt)); ln((690, 172), (690, 208), stroke: st(ink, 0.8pt))
    ln((580, 208), (690, 208), stroke: st(ink, 0.8pt))
    ln((580, 208), (580, 232), stroke: st(ink, 0.8pt)); ln((640, 208), (640, 232), stroke: st(ink, 0.8pt))
    ln((780, 172), (780, 208), stroke: st(ink, 0.8pt)); ln((834, 172), (834, 208), stroke: st(ink, 0.8pt))
    ln((780, 208), (834, 208), stroke: st(ink, 0.8pt))
    ln((780, 208), (780, 232), stroke: st(ink, 0.8pt)); ln((834, 208), (834, 232), stroke: st(ink, 0.8pt))
    ln((720, 208), (720, 232), stroke: st(ink, 0.8pt))
    let leaves = (("黑猩猩", 514, 275), ("大猩猩", 558, 275), ("马", 622, 250), ("牛", 658, 250), ("大象", 700, 250), ("犀牛", 742, 250), ("老鼠", 800, 232), ("松鼠", 842, 232), ("海豚", 884, 232), ("海豹", 926, 232))
    for (s, x, y) in leaves {
      txt(x, y, s, size: 7.5pt, angle: 55deg, anchor: "west")
    }
    // 连接叶与属性列 e1..e_new
    let cxs = (470, 552, 626, 706, 786, 858, 918, 986)
    let enames = ($e_1$, $e_2$, $e_3$, $e_4$, $e_5$, [$dots$], $e_n$, $e_"新"$)
    for (i, x) in cxs.enumerate() {
      txt(x, 398, enames.at(i), size: 8pt)
    }
    for (sx, sy, tx) in ((520, 300, 470), (580, 300, 552), (630, 290, 626), (680, 290, 706), (720, 290, 786), (800, 250, 918), (850, 250, 986)) {
      arr((sx, sy), (tx, 382), col: ink, t: 0.8pt, scale: 0.3)
    }
    // 属性矩阵
    let animals = ("黑猩猩", "大猩猩", "马", "牛", "大象", "犀牛", "老鼠", "松鼠", "海豚", "海豹")
    for (r, a) in animals.enumerate() {
      let y = 442 + r * 36
      txt(458, y, a, size: 9pt, anchor: "east")
      for c in range(8) {
        let v = calc.rem(r * 13 + c * 7 + calc.quo(r * c, 2) * 5, 17)
        let fillc = if v < 7 { ink } else { white }
        circle(cxs.at(c), y, 12, fill: fillc, stroke: st(ink, 0.9pt))
      }
    }
    // d 列
    let ds = ($d_1$, $d_2$, $d_3$, $d_4$, $d_5$, [$dots$], $d_n$, $d_"新"$)
    for (i, x) in cxs.enumerate() {
      txt(x, 800, ds.at(i), size: 8pt)
      ln((x, 780), (x, 816), stroke: st(ink, 0.8pt))
    }
    for (r, a) in animals.enumerate() {
      let y = 858 + r * 14.5
      txt(458, y, a, size: 8.5pt, anchor: "east")
      for c in range(8) {
        let v = calc.rem(r * 11 + c * 17 + calc.quo(r * c, 3) * 7, 13)
        if v < 3 { txt(cxs.at(c), y, [$?$], size: 9pt) }
        else {
          let fillc = if v < 7 { ink } else { white }
          circle(cxs.at(c), y, 6.2, fill: fillc, stroke: st(ink, 0.8pt))
        }
      }
    }
  })
}
