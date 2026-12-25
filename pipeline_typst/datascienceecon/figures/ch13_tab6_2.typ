// ======================================================================
// 原图：ch13_tab6_2.png（1573×1000）→ 纯矢量 Typst 表格重排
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
#let panel-stroke = (top: none, bottom: line, left: none, right: none)

// 表格主体（按原图页面位置放置；像素坐标 → cm）
#place(top + left, dx: 0pt, dy: 0pt, {
  let u = page-w / 1573
  place(top + left, dx: 144 * u, dy: 110 * u)[
    #table(
      columns: (1.190cm, 0.702cm, 0.854cm, 0.712cm, 0.793cm, 0.814cm, 0.712cm, 0.692cm, 0.712cm, 0.783cm, 0.702cm, 0.956cm, 0.712cm, 0.885cm, 0.905cm, 0.712cm, 0.702cm, 0.702cm),
      align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
      inset: (x: 0.2pt, y: 2.68pt),
      stroke: grid-stroke,
      table.header([#text(size: 5.3pt, weight: "bold")[HAR]], [#text(size: 5.3pt, weight: "bold")[HAR‑CJ]], [#text(size: 5.3pt, weight: "bold")[RS‑II]], [#text(size: 5.3pt, weight: "bold")[LASSO]], [#text(size: 5.3pt, weight: "bold")[BOOST]], [#text(size: 5.3pt, weight: "bold")[RF]], [#text(size: 5.3pt, weight: "bold")[BAG]], [#text(size: 5.3pt, weight: "bold")[SVR]], [#text(size: 5.3pt, weight: "bold")[LSSVR]], [#text(size: 5.3pt, weight: "bold")[HAR#super[∗]]], [#text(size: 5.3pt, weight: "bold")[HAR‑CJ#super[∗]]], [#text(size: 5.3pt, weight: "bold")[RS‑II#super[∗]]], [#text(size: 5.3pt, weight: "bold")[LASSO#super[∗]]], [#text(size: 5.3pt, weight: "bold")[BOOST#super[∗]]], [#text(size: 5.3pt, weight: "bold")[RF#super[∗]]], [#text(size: 5.3pt, weight: "bold")[BAG#super[∗]]], [#text(size: 5.3pt, weight: "bold")[SVR#super[∗]]]),
      [BOOST], [#bc("0.0001")], [#bc("0.0000")], [#bc("0.0058")], [#bc("0.0001")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [RF], [0.9827], [0.5018], [0.7248], [0.9271], [#bc("0.0000")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [BAG], [0.3567], [0.0966], [0.9803], [0.3041], [#bc("0.0001")], [0.0950], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [SVR], [0.1930], [#bc("0.0459")], [0.7289], [0.1745], [#bc("0.0037")], [0.2397], [0.5826], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [LSSVR], [0.0867], [0.3051], [0.2939], [0.1249], [#bc("0.0000")], [#bc("0.0194")], [#bc("0.0034")], [#bc("0.0018")], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [HAR#super[∗]], [0.3361], [0.1173], [0.9117], [0.3096], [#bc("0.0006")], [0.4461], [0.8991], [0.7049], [#bc("0.0397")], [–], [–], [–], [–], [–], [–], [–], [–],
      [HAR‑CJ#super[∗]], [0.3795], [0.1278], [0.9562], [0.3464], [#bc("0.0006")], [0.4930], [0.9666], [0.6494], [#bc("0.0453")], [0.3877], [–], [–], [–], [–], [–], [–], [–],
      [HAR‑RS‑II#super[∗]], [0.1598], [0.0691], [0.1972], [0.1440], [#bc("0.0133")], [0.3375], [0.5270], [0.8385], [0.0968], [0.4019], [0.3561], [–], [–], [–], [–], [–], [–],
      [LASSO#super[∗]], [0.4266], [0.1472], [0.9967], [0.3629], [#bc("0.0005")], [0.5362], [0.9615], [0.5975], [0.0501], [0.3700], [0.6529], [0.3185], [–], [–], [–], [–], [–],
      [BOOST#super[∗]], [0.1798], [0.1015], [0.4720], [0.1766], [#bc("0.0070")], [0.1471], [0.3213], [0.6014], [#bc("0.0325")], [0.3494], [0.3291], [0.7675], [0.3065], [–], [–], [–], [–],
      [RF#super[∗]], [#bc("0.0011")], [#bc("0.0095")], [#bc("0.0333")], [#bc("0.0024")], [#bc("0.0000")], [#bc("0.0001")], [#bc("0.0000")], [#bc("0.0008")], [#bc("0.0325")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0019")], [#bc("0.0000")], [#bc("0.0002")], [–], [–], [–],
      [BAG#super[∗]], [#bc("0.0002")], [#bc("0.0018")], [#bc("0.0115")], [#bc("0.0005")], [#bc("0.0000")], [#bc("0.0001")], [#bc("0.0000")], [#bc("0.0002")], [#bc("0.0081")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0003")], [#bc("0.0000")], [#bc("0.0000")], [0.1547], [–], [–],
      [SVR#super[∗]], [0.1520], [#bc("0.0330")], [0.6768], [0.1374], [#bc("0.0046")], [0.1969], [0.5057], [#bc("0.0059")], [#bc("0.0012")], [0.6298], [0.5754], [0.8949], [0.5260], [0.6515], [#bc("0.0006")], [#bc("0.0001")], [–],
      [LSSVR#super[∗]], [0.1008], [0.3379], [0.2743], [0.1405], [#bc("0.0000")], [0.0646], [#bc("0.0103")], [#bc("0.0103")], [0.9700], [#bc("0.0008")], [#bc("0.0012")], [0.0516], [#bc("0.0015")], [#bc("0.0237")], [#bc("0.0060")], [#bc("0.0014")], [#bc("0.0073")],
    )
  ]
})

// 表题（与原图位置对齐）
#place(top + left, dx: 0pt, dy: 0pt, {
  let u = page-w / 1573
  place(top + left, dx: 144 * u, dy: 68 * u)[#text(size: 7.1pt)[#strong[表 6]  (continued)]]
})

// 表注（斜体 p 开头）
#place(top + left, dx: 0pt, dy: 0pt, {
  let u = page-w / 1573
  place(top + left, dx: 144 * u, dy: 580 * u)[#text(size: 7.1pt)[#emph[p]-values smaller than 5% are highlighted in boldface]]
})
