// ======================================================================
// 原图：ch13_tab13_1.png（1573×1000）→ 纯矢量 Typst 表格重排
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
  place(top + left, dx: 149 * u, dy: 222 * u)[
    #table(
      columns: (1.180cm, 0.661cm, 0.895cm, 0.671cm, 0.824cm, 0.844cm, 0.671cm, 0.661cm, 0.661cm, 0.814cm, 0.712cm, 0.966cm, 0.722cm, 0.915cm, 0.915cm, 0.671cm, 0.692cm, 0.661cm),
      align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
      inset: (x: 0.2pt, y: 2.46pt),
      stroke: grid-stroke,
      table.header([#text(size: 5.3pt, weight: "bold")[HAR#super[∗]]], [#text(size: 5.3pt, weight: "bold")[HAR‑CJ#super[∗]]], [#text(size: 5.3pt, weight: "bold")[RS‑II#super[∗]]], [#text(size: 5.3pt, weight: "bold")[LASSO#super[∗]]], [#text(size: 5.3pt, weight: "bold")[BOOST#super[∗]]], [#text(size: 5.3pt, weight: "bold")[RF#super[∗]]], [#text(size: 5.3pt, weight: "bold")[BAG#super[∗]]], [#text(size: 5.3pt, weight: "bold")[SVR#super[∗]]], [#text(size: 5.3pt, weight: "bold")[LSSVR#super[∗]]], [#text(size: 5.3pt, weight: "bold")[HAR#super[∗∗]]], [#text(size: 5.3pt, weight: "bold")[HAR‑CJ#super[∗∗]]], [#text(size: 5.3pt, weight: "bold")[RS‑II#super[∗∗]]], [#text(size: 5.3pt, weight: "bold")[LASSO#super[∗∗]]], [#text(size: 5.3pt, weight: "bold")[BOOST#super[∗∗]]], [#text(size: 5.3pt, weight: "bold")[RF#super[∗∗]]], [#text(size: 5.3pt, weight: "bold")[BAG#super[∗∗]]], [#text(size: 5.3pt, weight: "bold")[SVR#super[∗∗]]]),
      [HAR#super[∗]], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [HAR‑CJ#super[∗]], [0.2800], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [RS‑II#super[∗]], [#bc("0.0308")], [#bc("0.0370")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [LASSO#super[∗]], [0.1862], [0.7852], [#bc("0.0159")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [BOOST#super[∗]], [0.1080], [0.1468], [#bc("0.0382")], [0.1496], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [RF#super[∗]], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0011")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [BAG#super[∗]], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [0.0761], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [SVR#super[∗]], [0.7212], [0.8405], [0.3878], [0.8732], [0.2890], [#bc("0.0000")], [#bc("0.0000")], [–], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [LSSVR#super[∗]], [#bc("0.0000")], [#bc("0.0001")], [#bc("0.0000")], [#bc("0.0000")], [0.5719], [#bc("0.0002")], [#bc("0.0004")], [#bc("0.0077")], [–], [–], [–], [–], [–], [–], [–], [–], [–],
      [HAR#super[∗∗]], [0.9044], [0.4386], [#bc("0.0467")], [0.2991], [0.1156], [#bc("0.0000")], [#bc("0.0000")], [0.7276], [#bc("0.0000")], [–], [–], [–], [–], [–], [–], [–], [–],
      [HAR‑CJ#super[∗∗]], [0.8329], [0.1081], [0.1848], [0.2450], [0.1071], [#bc("0.0000")], [#bc("0.0000")], [0.6919], [#bc("0.0001")], [0.7446], [–], [–], [–], [–], [–], [–], [–],
      [RS‑II#super[∗∗]], [0.0597], [0.0511], [0.8469], [#bc("0.0244")], [#bc("0.0390")], [#bc("0.0000")], [#bc("0.0000")], [0.3653], [#bc("0.0000")], [#bc("0.0270")], [0.1627], [–], [–], [–], [–], [–], [–],
      [LASSO#super[∗∗]], [#bc("0.0421")], [0.2672], [#bc("0.0050")], [0.0524], [0.2018], [#bc("0.0000")], [#bc("0.0000")], [0.9853], [#bc("0.0001")], [#bc("0.0277")], [#bc("0.0421")], [#bc("0.0042")], [–], [–], [–], [–], [–],
      [BOOST#super[∗∗]], [0.8039], [0.7097], [0.8906], [0.6749], [#bc("0.0234")], [#bc("0.0000")], [#bc("0.0000")], [0.6384], [#bc("0.0246")], [0.7977], [0.8313], [0.8769], [0.5775], [–], [–], [–], [–],
      [RF#super[∗∗]], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0016")], [0.7798], [0.0725], [#bc("0.0000")], [#bc("0.0001")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [–], [–], [–],
      [BAG#super[∗∗]], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0002")], [0.6173], [#bc("0.0045")], [#bc("0.0004")], [#bc("0.0054")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [0.5515], [–], [–],
      [SVR#super[∗∗]], [0.7212], [0.8405], [0.3878], [0.8732], [0.2890], [#bc("0.0000")], [#bc("0.0000")], [0.4629], [#bc("0.0077")], [0.7276], [0.6919], [0.3653], [0.9853], [0.6384], [#bc("0.0000")], [#bc("0.0004")], [–],
      [LSSVR#super[∗∗]], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [0.3831], [#bc("0.0025")], [#bc("0.0022")], [#bc("0.0011")], [#bc("0.0038")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0000")], [#bc("0.0127")], [#bc("0.0015")], [#bc("0.0194")], [#bc("0.0011")],
    )
  ]
})

// 表题（与原图位置对齐）
#place(top + left, dx: 0pt, dy: 0pt, {
  let u = page-w / 1573
  place(top + left, dx: 149 * u, dy: 182 * u)[#text(size: 7.1pt)[#strong[表 13]  Giacomini–White test results]]
})

// 表注（斜体 p 开头）
#place(top + left, dx: 0pt, dy: 0pt, {
  let u = page-w / 1573
  place(top + left, dx: 149 * u, dy: 780 * u)[#text(size: 7.1pt)[#emph[p]-values smaller than 5% are highlighted in boldface]]
})
