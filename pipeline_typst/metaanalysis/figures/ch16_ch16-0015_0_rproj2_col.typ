// ============================================================
// 图 16.x RStudio “New Project” 对话框：选择创建方式
// 原图：ch16_ch16-0015_0_rproj2_col.png（1036×733 px）
// New Directory / Existing Directory / Version Control 三项及 Cancel 按钮。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 1036
#let H = 733
#let k = kit(W, H, wcm: 13.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let t(x, y, body, size: 5pt, fill: rgb("#222222"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)

// 右侧选择箭头
#let chev(y) = {
  pl(((982, y - 9), (992, y), (982, y + 9)), stroke: st(rgb("#666666"), 2pt))
}

#set page(width: 13.0cm, height: 13.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")
#set smartquote(enabled: false)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f4f4f4"), stroke: none)
  // 标题栏
  rect(0, 0, W, 52, fill: rgb("#dedede"), stroke: st(rgb("#c0c0c0"), 1pt))
  t(24, 27, [New Project], size: 5.4pt, weight: "bold")
  t(24, 150, [Create Project], size: 8.4pt, weight: "bold")

  // ---- 三项选择行 ----
  for (i, (title, desc)) in (
    ("New Directory", "Start a project in a brand new working directory"),
    ("Existing Directory", "Associate a project with an existing working directory"),
    ("Version Control", "Checkout a project from a version control repository"),
  ).enumerate() {
    let y0 = 270 + i * 110
    rect(0, y0, W, y0 + 102, fill: rgb("#fbfbfb"), stroke: st(rgb("#e2e2e2"), 1pt))
    // 图标
    if i == 0 {
      // 浅蓝方块 + 蓝色 R
      draw.line(P(58, y0 + 14), P(158, y0 + 14), P(178, y0 + 34), P(178, y0 + 98), P(58, y0 + 98),
        fill: rgb("#cfe4f4"), stroke: st(rgb("#6a9ac0"), 1.5pt), close: true)
      draw.line(P(158, y0 + 14), P(158, y0 + 34), P(178, y0 + 34), stroke: st(rgb("#6a9ac0"), 1.5pt))
      txt(118, y0 + 62, [R], size: 17pt, fill: rgb("#2a5fa0"), weight: "bold")
    } else if i == 1 {
      // 黄色文件夹 + 蓝 R
      draw.line(P(54, y0 + 26), P(112, y0 + 26), P(122, y0 + 38), P(150, y0 + 38), P(150, y0 + 86), P(54, y0 + 86),
        fill: rgb("#e8b830"), stroke: st(rgb("#b08818"), 1.5pt), close: true)
      draw.line(P(78, y0 + 50), P(142, y0 + 50), P(162, y0 + 70), P(162, y0 + 100), P(78, y0 + 100),
        fill: rgb("#cfe4f4"), stroke: st(rgb("#6a9ac0"), 1.5pt), close: true)
      txt(122, y0 + 80, [R], size: 11pt, fill: rgb("#2a5fa0"), weight: "bold")
    } else {
      // 棕色纸箱
      draw.line(P(46, y0 + 60), P(88, y0 + 40), P(136, y0 + 46), P(184, y0 + 66), P(142, y0 + 96), P(100, y0 + 108),
        P(46, y0 + 86), fill: rgb("#a8622a"), stroke: st(rgb("#6a3a14"), 1.5pt), close: true)
      draw.line(P(46, y0 + 60), P(100, y0 + 72), P(142, y0 + 62), stroke: st(rgb("#6a3a14"), 1.2pt))
      draw.line(P(100, y0 + 72), P(100, y0 + 108), stroke: st(rgb("#6a3a14"), 1.2pt))
      draw.line(P(150, y0 + 46), P(180, y0 + 62), P(150, y0 + 78), P(132, y0 + 70),
        fill: rgb("#cfe4f4"), stroke: st(rgb("#6a9ac0"), 1pt), close: true)
      txt(158, y0 + 66, [R], size: 6pt, fill: rgb("#2a5fa0"), weight: "bold")
    }
    t(208, y0 + 32, title, size: 7.2pt, weight: "bold")
    t(208, y0 + 58, desc, size: 5.4pt, fill: rgb("#555555"))
    chev(y0 + 52)
  }

  // Cancel 按钮
  rect(864, 640, 1010, 694, fill: rgb("#f0f0f0"), stroke: st(rgb("#9a9a9a"), 1.2pt), radius: 6pt)
  t(936, 667, [Cancel], size: 6.2pt, anchor: "center")
})
