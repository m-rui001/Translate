// 图 12.4：1930 年出版财务（皇家学会账目页，第 185 页）。
// 整页扫描件重排：泛黄书页底色 + 双栏收支账 + 特殊收支账 + 页边竖排“Financial Statement.”。
// 坐标沿用原图像素（1414 × 868，左上原点、y 向下），便于逐点对照。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 20.0
#let H = W * 868 / 1414
#let u = W / 1414
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

// 配色（自原图取样）
#let ink = rgb("#2a241b")
#let paper = rgb("#fbf7b6")
#let band = rgb("#f4ddb0")
#let edge = rgb("#d9cfae")

// 文字基线补偿：原图量得的是字顶 y，Typst 文本框顶到字顶约 4px
#let T = 4

// 左栏金额列右边界（内列 / 合计外列）
#let L-IN = (512, 540, 570)
#let L-OUT = (627, 655, 684)

// 左栏一行（outer=true 用合计外列）
#let lrow(y, label, amts: none, x: 146, ds: none, italic: false, outer: false, size: none) = {
  let cols = if outer { L-OUT } else { L-IN }
  if label != none {
    let c = if size != none { text(size: size, style: if italic { "italic" } else { "normal" })[#label] } else if italic { text(style: "italic")[#label] } else { label }
    draw.content(P(x, y - T), c, anchor: "north-west")
  }
  if amts != none {
    if ds != none { draw.line(P(ds, y + 6), P(462, y + 6), stroke: (paint: ink, thickness: 0.75pt, dash: (0.6pt, 4.2pt))) }
    for i in range(0, 3) {
      if amts.at(i) != none and amts.at(i) != "" {
        draw.content(P(cols.at(i), y - T), text(font: ("Times New Roman", "Noto Serif SC"))[#(amts.at(i))], anchor: "north-east")
      }
    }
  }
}

// 右栏一行（kind: "item" 用内列, "total" 用外列）
#let rrow(y, label, amts: none, x: 785, ds: 1100, kind: "item", italic: false, size: none) = {
  let cols = if kind == "total" { (1263, 1291, 1319) } else { (1148, 1176, 1205) }
  if label != none {
    let c = if size != none { text(size: size)[#label] } else if italic { text(style: "italic")[#label] } else { label }
    draw.content(P(x, y - T), c, anchor: "north-west")
  }
  if amts != none {
    if ds != none { draw.line(P(ds, y + 6), P(cols.at(0) - 52, y + 6), stroke: (paint: ink, thickness: 0.75pt, dash: (0.6pt, 4.2pt))) }
    for i in range(0, 3) {
      if amts.at(i) != none and amts.at(i) != "" {
        draw.content(P(cols.at(i), y - T), text(font: ("Times New Roman", "Noto Serif SC"))[#(amts.at(i))], anchor: "north-east")
      }
    }
  }
}

// 手绘横线（合计上/下划线）
#let rule(x0, x1, y, th: 1.0pt) = draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: th))

// 逗号同上符号“ ,, ”
#let ditto(x, y) = draw.content(P(x, y - T), [,,\ ], anchor: "north-west")

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, fill: ink, lang: "en")
#context canvas({
  // ---------- 纸张底色 ----------
  draw.rect(P(0, 0), P(1414, 868), fill: paper, stroke: none)
  draw.rect(P(0, 0), P(1414, 34), fill: band, stroke: none)
  draw.line(P(0, 15), P(1414, 15), stroke: (paint: rgb("#84633f"), thickness: 1.2pt))
  draw.rect(P(1338, 0), P(1414, 868), fill: edge, stroke: none)
  draw.rect(P(0, 0), P(4, 868), fill: rgb("#fffbf0"), stroke: none)

  // ---------- 页眉 ----------
  draw.content(P(715, 105 - T), text(size: 8.4pt, weight: "bold")[出版收入与支出（1929 年 11 月 1 日至 1930 年 10 月 31 日）], anchor: "north")

  // 栏头 £ s d
  draw.content(P(460, 147 - T), text(size: 7.2pt, style: "italic")[£ s. d.], anchor: "north-west")
  draw.content(P(1100, 145 - T), text(size: 7.2pt, style: "italic")[£ s. d.], anchor: "north-west")
  draw.content(P(1216, 145 - T), text(size: 7.2pt, style: "italic")[£ s. d.], anchor: "north-west")

  // ================= 左栏：收入 =================
  lrow(156, [销售：], x: 109)
  lrow(172, [《哲学汇刊》], amts: ("1,601", "1", "0"), ds: 441)
  lrow(191, [《会刊》], amts: ("3,932", "10", "8"), ds: 327)
  lrow(210, [杂项], amts: ("22", "17", "5"), ds: 327)
  rule(462, 572, 237)
  lrow(248, none, amts: ("5,556", "9", "1"))
  lrow(267, [#emph[减] Commission], amts: ("553", "12", "10"), ds: 327)
  rule(462, 572, 294)
  lrow(285, none, amts: ("5,002", "16", "3"), outer: true)
  ditto(109, 308)
  lrow(308, [转拨：], x: 146)
  lrow(325, [出版基金], amts: ("568", "13", "5"), ds: 360)
  lrow(344, [\*Messel 遗赠基金], amts: ("1,019", "17", "1"), ds: 360)
  lrow(363, [\*Mond 遗赠基金], amts: ("509", "18", "7"), ds: 350)
  lrow(382, [\*Pedler 基金], amts: ("243", "14", "4"), ds: 320)
  rule(462, 572, 407)
  lrow(398, none, amts: ("2,342", "3", "5"), outer: true)
  ditto(109, 419)
  lrow(419, [政府出版补助], amts: ("2,500", "0", "0"), ds: 445, outer: true)
  ditto(109, 437)
  lrow(437, [帝国化学工业公司捐赠], amts: ("1,000", "0", "0"), ds: 475, outer: true)
  rule(590, 690, 464)
  lrow(475, none, amts: ("£10,844", "19", "8"), outer: true)
  rule(590, 690, 505)
  rule(590, 690, 509, th: 0.7pt)

  // 脚注（斜体）
  draw.content(P(113, 511), text(size: 8pt, style: "italic")[\* 若无这些转拨，出版业务将出现 1,773 英镑 10 先令 0 便士的赤字。], anchor: "north-west")

  // ================= 右栏：支出 =================
  rrow(149, [《哲学汇刊》支出：], x: 750, ds: none)
  rrow(166, [印刷], amts: ("1,328", "1", "7"), ds: 900)
  rrow(185, [纸张], amts: ("200", "0", "0"), ds: 860)
  rrow(204, [雕刻与石印], amts: ("547", "11", "5"), ds: 960)
  rrow(223, [发行], amts: ("115", "10", "2"), ds: 900)
  rrow(242, [装订], amts: ("74", "7", "0"), ds: 860)
  rule(1123, 1205, 266)
  rrow(259, none, amts: ("2,265", "10", "2"), kind: "total", ds: none)
  ditto(753, 281)
  rrow(281, [《会刊》—], x: 785, ds: none)
  rrow(298, [印刷], amts: ("4,600", "2", "3"), ds: 900)
  rrow(317, [纸张], amts: ("875", "0", "0"), ds: 860)
  rrow(336, [雕刻与石印], amts: ("1,120", "18", "0"), ds: 960)
  rrow(355, [发行], amts: ("307", "17", "3"), ds: 900)
  rrow(374, [装订], amts: ("115", "12", "0"), ds: 860)
  rule(1130, 1205, 400)
  rrow(393, none, amts: ("7,019", "9", "6"), kind: "total", ds: none)
  ditto(753, 413)
  rrow(413, [政府出版补助——本年度对], x: 785, ds: none)
  draw.content(P(790, 436 - T), text(size: 6.8pt)[外部出版物之补助], anchor: "north-west")
  draw.line(P(1070, 441), P(1098, 441), stroke: (paint: ink, thickness: 0.75pt, dash: (0.6pt, 4.2pt)))
  draw.content(P(1148, 429 - T), text(font: ("Times New Roman", "Noto Serif SC"))[#("1,560")], anchor: "north-east")
  draw.content(P(1176, 429 - T), text(font: ("Times New Roman", "Noto Serif SC"))[#("0")], anchor: "north-east")
  draw.content(P(1205, 429 - T), text(font: ("Times New Roman", "Noto Serif SC"))[#("0")], anchor: "north-east")
  rule(1210, 1311, 457)
  rrow(470, none, amts: ("£10,844", "19", "8"), kind: "total", ds: none)
  rule(1209, 1322, 498)
  rule(1209, 1322, 502, th: 0.7pt)

  // ================= 下半页：特殊收支账 =================
  draw.content(P(697, 613 - T), text(size: 9.6pt, weight: "bold")[特别收支账目], anchor: "north")

  // 左：INCOME.
  draw.content(P(358, 658 - T), text(size: 9pt, weight: "bold")[收入], anchor: "north-west")
  draw.content(P(505, 675 - T), text(size: 7.2pt, style: "italic")[£ s. d.], anchor: "north-west")
  draw.content(P(115, 694 - T), [排版费收入], anchor: "north-west")
  draw.line(P(330, 700), P(462, 700), stroke: (paint: ink, thickness: 0.75pt, dash: (0.6pt, 4.2pt)))
  draw.content(P(512, 694 - T), text()[#("150")], anchor: "north-east")
  draw.content(P(540, 694 - T), text()[#("0")], anchor: "north-east")
  draw.content(P(570, 694 - T), text()[#("0")], anchor: "north-east")
  rule(462, 572, 714)
  lrow(751, none, amts: ("£150", "0", "0"))
  rule(462, 572, 779)
  rule(462, 572, 783, th: 0.7pt)

  // 右：EXPENDITURE.
  draw.content(P(960, 651 - T), text(size: 9pt, weight: "bold")[支出], anchor: "north-west")
  draw.content(P(1228, 669 - T), text(size: 7.2pt, style: "italic")[£ s. d.], anchor: "north-west")
  draw.content(P(752, 688 - T), [购入 163 英镑 15 先令 11 便士的 4% 基金债券，], anchor: "north-west")
  draw.content(P(752, 710 - T), [1960–1990——排版费投资], anchor: "north-west")
  draw.line(P(1020, 716), P(1196, 716), stroke: (paint: ink, thickness: 0.75pt, dash: (0.6pt, 4.2pt)))
  draw.content(P(1261, 706 - T), text()[#("150")], anchor: "north-east")
  draw.content(P(1288, 706 - T), text()[#("0")], anchor: "north-east")
  draw.content(P(1319, 706 - T), text()[#("0")], anchor: "north-east")
  rule(1205, 1320, 733)
  draw.content(P(1261, 745 - T), text()[#("£150")], anchor: "north-east")
  draw.content(P(1288, 745 - T), text()[#("0")], anchor: "north-east")
  draw.content(P(1319, 745 - T), text()[#("0")], anchor: "north-east")
  rule(1205, 1320, 771)
  rule(1205, 1320, 776, th: 0.7pt)

  // ================= 页边竖排 =================
  draw.content(P(1359, 451), text(size: 9.5pt, style: "italic", weight: "bold", rotate(90deg, reflow: true)[财务报表]), anchor: "center")
  draw.content(P(1361, 772), text(size: 9pt, rotate(90deg, reflow: true)[185]), anchor: "center")
})
