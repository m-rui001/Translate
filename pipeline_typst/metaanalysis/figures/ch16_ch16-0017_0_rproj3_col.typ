// ============================================================
// 图 16.x RStudio “New Project” 对话框：项目类型列表
// 原图：ch16_ch16-0017_0_rproj3_col.png（1044×737 px）
// Back/Project Type 标题、7 个项目类型行（New Project 高亮 + 提示气泡）与 Cancel。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 1044
#let H = 737
#let k = kit(W, H, wcm: 13.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let t(x, y, body, size: 5pt, fill: rgb("#222222"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)
#let chev(y) = pl(((982, y - 9), (992, y), (982, y + 9)), stroke: st(rgb("#666666"), 2pt))

#set page(width: 13.0cm, height: 13.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")
#set smartquote(enabled: false)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f4f4f4"), stroke: none)
  rect(0, 0, W, 52, fill: rgb("#dedede"), stroke: st(rgb("#c0c0c0"), 1pt))
  t(24, 27, [New Project], size: 5.4pt, weight: "bold")
  // Back 按钮
  draw.line(P(30, 120), P(60, 150), P(30, 180), P(176, 180), P(176, 120),
    fill: rgb("#e4e4e4"), stroke: st(rgb("#b0b0b0"), 1.2pt), close: true)
  t(84, 150, [Back], size: 6pt, weight: "bold", anchor: "center")
  t(260, 154, [Project Type], size: 8.2pt, weight: "bold")

  // 项目类型列表
  let rows = ("New Project", "R Package", "Shiny Web Application", "R Package using Rcpp",
    "R Package using RcppArmadillo", "R Package using RcppEigen", "R Package using RcppParallel")
  for (i, s) in rows.enumerate() {
    let y0 = 240 + i * 68
    let focused = i == 0
    rect(0, y0, W, y0 + 64, fill: if focused { rgb("#cfe2f5") } else { rgb("#fbfbfb") }, stroke: st(rgb("#e0e0e0"), 1pt))
    // 小图标
    if i == 0 {
      draw.circle(P(48, y0 + 32), radius: 16 * k.u, fill: rgb("#cfe4f4"), stroke: st(rgb("#6a9ac0"), 1.2pt))
      txt(48, y0 + 34, [R], size: 8pt, fill: rgb("#2a5fa0"), weight: "bold")
    } else if i == 1 {
      rect(30, y0 + 16, 62, y0 + 48, fill: rgb("#8ab4d8"), stroke: st(rgb("#5a8ab0"), 1pt), radius: 3pt)
    } else if i == 2 {
      draw.circle(P(48, y0 + 32), radius: 16 * k.u, fill: rgb("#d8ecf8"), stroke: st(rgb("#6a9ac0"), 1.2pt))
      txt(48, y0 + 34, [R], size: 8pt, fill: rgb("#2a5fa0"))
    }
    t(76, y0 + 34, s, size: 6.2pt, weight: if i == 0 { "bold" } else { "regular" })
    chev(y0 + 32)
  }
  // 提示气泡
  rect(688, 384, 884, 470, fill: rgb("#3a3a3a"), stroke: none, radius: 3pt)
  t(700, 402, [Create a new], size: 5pt, fill: white)
  t(700, 426, [project in an empty], size: 5pt, fill: white)
  t(700, 450, [directory], size: 5pt, fill: white)
  // Cancel 按钮
  rect(870, 644, 1016, 698, fill: rgb("#f0f0f0"), stroke: st(rgb("#9a9a9a"), 1.2pt), radius: 6pt)
  t(942, 671, [Cancel], size: 6.2pt, anchor: "center")
})
