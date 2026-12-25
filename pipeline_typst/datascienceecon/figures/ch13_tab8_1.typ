// ======================================================================
// 原图：ch13_tab8_1.png（1573×1000）→ 纯矢量 Typst 表格重排
// 数值逐格对照原图核对；紫色加粗表示 p < 0.05（原书 boldface 标注）。
// ======================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---- 页面与坐标系：与原图同宽高比（1573×1000 px） ----
#let page-w = 16cm
#let page-h = page-w * 1000 / 1573
#set page(width: page-w, height: page-h, margin: 0pt, fill: white)
#set text(font: ("Libertinus Serif", "Noto Sans SC"), size: 5.2pt, lang: "zh", region: "cn")
#set par(justify: false)

// ---- 颜色与辅助函数（与原图取色一致） ----
#let rule-c = rgb("#989898")   // 表格灰色网格线
#let bold-c = rgb("#4a269a")   // p < 0.05 的紫色加粗数字
#let line = 0.42pt + rule-c
#let thick = 1.05pt + rule-c
#let bc(v) = text(fill: bold-c, weight: "bold", v)

// 网格描边：表头上下粗线，内部横竖细线，左右两侧不画外框竖线（同原图）。
#let ncols = 18
#let has-head = true
#let grid-stroke(x, y) = (
  left: if x == 0 { none } else { line },
  right: if x == ncols - 1 { none } else { line },
  top: if y == 0 and has-head { thick } else { line },
  bottom: if y == 0 and has-head { thick } else { line },
)

// 面板标题行：斜体、左对齐、跨全表，行内无竖线；tab8 原图面板标题下方无横线。
#let panel-stroke = (top: none, bottom: none, left: none, right: none)

// 表格主体（按原图页面位置放置；像素坐标 → cm）
#place(top + left, dx: 0pt, dy: 0pt, {
  let u = page-w / 1573
  place(top + left, dx: 151 * u, dy: 116 * u)[
    #table(
      columns: (1.180cm, 0.702cm, 0.844cm, 0.702cm, 0.783cm, 0.804cm, 0.692cm, 0.712cm, 0.692cm, 0.773cm, 0.692cm, 0.956cm, 0.692cm, 0.875cm, 0.905cm, 0.702cm, 0.692cm, 0.692cm),
      align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
      inset: (x: 0.2pt, y: 2.68pt),
      stroke: grid-stroke,
      table.header([#text(size: 5.3pt, weight: "bold")[HAR]], [#text(size: 5.3pt, weight: "bold")[HAR‑CJ]], [#text(size: 5.3pt, weight: "bold")[RS‑II]], [#text(size: 5.3pt, weight: "bold")[LASSO]], [#text(size: 5.3pt, weight: "bold")[BOOST]], [#text(size: 5.3pt, weight: "bold")[RF]], [#text(size: 5.3pt, weight: "bold")[BAG]], [#text(size: 5.3pt, weight: "bold")[SVR]], [#text(size: 5.3pt, weight: "bold")[LSSVR]], [#text(size: 5.3pt, weight: "bold")[HAR#super[∗]]], [#text(size: 5.3pt, weight: "bold")[HAR‑CJ#super[∗]]], [#text(size: 5.3pt, weight: "bold")[RS‑II#super[∗]]], [#text(size: 5.3pt, weight: "bold")[LASSO#super[∗]]], [#text(size: 5.3pt, weight: "bold")[BOOST#super[∗]]], [#text(size: 5.3pt, weight: "bold")[RF#super[∗]]], [#text(size: 5.3pt, weight: "bold")[BAG#super[∗]]], [#text(size: 5.3pt, weight: "bold")[SVR#super[∗]]]),
      table.cell(colspan: 18, align: left + horizon, inset: (x: 2pt, y: 2.68pt), stroke: panel-stroke, [面板 A：前半段]),
      table.cell(stroke: (top: none, bottom: line, left: none, right: line), [HAR]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: none), [–]),
      [HAR‑CJ], [0.1354], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [HAR‑RS‑II], [0.3850], [#bc("0.0068")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [LASSO], [0.0646], [0.0526], [0.6283], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [BOOST], [#bc("0.0005")], [#bc("0.0002")], [#bc("0.0055")], [#bc("0.0008")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [RF], [#bc("0.0004")], [0.0688], [#bc("0.0035")], [#bc("0.0001")], [#bc("0.0000")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [BAG], [#bc("0.0004")], [0.0605], [#bc("0.0035")], [#bc("0.0001")], [#bc("0.0000")], [0.6653], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [SVR], [0.8702], [0.4822], [0.5117], [0.5202], [#bc("0.0011")], [#bc("0.0157")], [#bc("0.0117")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [LSSVR], [#bc("0.0001")], [0.5021], [#bc("0.0349")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0478")], [0.0510], [0.1174], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [HAR#super[∗]], [0.0680], [#bc("0.0375")], [0.3060], [0.1094], [0.0758], [#bc("0.0012")], [#bc("0.0011")], [0.0599], [#bc("0.0073")], [–], [–], [–], [–], [–], [–], [–], [–],
      [HAR‑CJ#super[∗]], [#bc("0.0359")], [#bc("0.0146")], [0.1972], [0.0632], [0.0923], [#bc("0.0004")], [#bc("0.0004")], [#bc("0.0393")], [#bc("0.0032")], [0.4765], [–], [–], [–], [–], [–], [–], [–],
      [HAR‑RS‑II#super[∗]], [#bc("0.0171")], [#bc("0.0036")], [0.0654], [#bc("0.0313")], [0.1620], [#bc("0.0002")], [#bc("0.0002")], [#bc("0.0275")], [#bc("0.0014")], [0.2676], [0.2651], [–], [–], [–], [–], [–], [–],
      [LASSO#super[∗]], [0.0778], [#bc("0.0410")], [0.3285], [0.1230], [0.0656], [#bc("0.0014")], [#bc("0.0012")], [0.0695], [#bc("0.0084")], [0.5238], [0.3100], [0.1910], [–], [–], [–], [–], [–],
      [BOOST#super[∗]], [0.7816], [0.9011], [0.5709], [0.6643], [#bc("0.0066")], [0.3808], [0.3515], [0.8233], [0.7283], [#bc("0.0441")], [#bc("0.0338")], [#bc("0.0231")], [#bc("0.0489")], [–], [–], [–], [–],
      [RF#super[∗]], [#bc("0.0000")], [#bc("0.0053")], [#bc("0.0005")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0243")], [#bc("0.0322")], [#bc("0.0002")], [#bc("0.0015")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0164")], [–], [–], [–],
      [BAG#super[∗]], [#bc("0.0014")], [#bc("0.0156")], [#bc("0.0027")], [#bc("0.0007")], [#bc("0.0000")], [0.0601], [0.0693], [#bc("0.0019")], [#bc("0.0122")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0001")], [0.1855], [–], [–],
      [SVR#super[∗]], [0.8731], [0.4808], [0.5130], [0.5227], [#bc("0.0011")], [#bc("0.0156")], [#bc("0.0116")], [0.4224], [0.1169], [0.0601], [#bc("0.0394")], [#bc("0.0276")], [0.0698], [0.8224], [#bc("0.0002")], [#bc("0.0019")], [–],
      [LSSVR#super[∗]], [#bc("0.0169")], [0.2273], [#bc("0.0259")], [#bc("0.0066")], [#bc("0.0000")], [0.8966], [0.8164], [#bc("0.0438")], [0.2843], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [0.3193], [#bc("0.0034")], [#bc("0.0047")], [#bc("0.0436")],
      table.cell(colspan: 18, align: left + horizon, inset: (x: 2pt, y: 2.68pt), stroke: panel-stroke, [面板 B：后半段]),
      table.cell(stroke: (top: none, bottom: line, left: none, right: line), [HAR]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: line), [–]), table.cell(stroke: (top: none, bottom: line, left: line, right: none), [–]),
      [HAR‑CJ], [#bc("0.0005")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [HAR‑RS‑II], [0.4168], [0.8623], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [LASSO], [0.1433], [0.1745], [0.6130], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [BOOST], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
    )
  ]
})

// 表题（与原图位置对齐）
#place(top + left, dx: 0pt, dy: 0pt, {
  let u = page-w / 1573
  place(top + left, dx: 151 * u, dy: 78 * u)[#text(size: 7.1pt)[#strong[表 8]  Giacomini–White test results by different sample periods ($h = 1$)]]
})
