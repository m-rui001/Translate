// ============================================================
// 图 15.x robvis 网站首页截图
// 原图：ch15_ch15-0146_0_robvis-app-landingpage.png（1276×406 px）
// 深色导航栏 + 标题/副标题 + About 卡片 + Using the tool 与示例数据集按钮。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 1276
#let H = 406
#let k = kit(W, H, wcm: 14.0)
#let rect = k.rect
#let txt = k.txt
#let ln = k.ln
#let pl = k.pl
#let P = k.P

#let t(x, y, body, size: 5pt, fill: rgb("#333333"), anchor: "west", weight: "regular", style: "normal") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight, style: style)

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")
#set smartquote(enabled: false)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部深色导航栏 ----
  rect(0, 0, W, 40, fill: rgb("#262626"), stroke: none)
  t(9, 20, [robvis], size: 8pt, fill: white)
  rect(86, 0, 143, 40, fill: rgb("#1a1a1a"), stroke: none)
  t(94, 20, [Home], size: 5.2pt, fill: white)
  t(150, 20, [Traffic Light Plot], size: 5.2pt, fill: rgb("#e2e2e2"))
  t(282, 20, [Weighted Summary Plot], size: 5.2pt, fill: rgb("#e2e2e2"))
  t(441, 20, [About], size: 5.2pt, fill: rgb("#e2e2e2"))
  t(494, 20, [FAQs], size: 5.2pt, fill: rgb("#e2e2e2"))

  // ---- 标题区 ----
  t(13, 102, [robvis], size: 15pt, fill: rgb("#222222"), weight: "bold", style: "italic")
  t(13, 168, [Create publication quality risk-of-bias assessment figures], size: 9.6pt, fill: rgb("#777777"))
  ln((0, 189), (W, 189), stroke: st(rgb("#dddddd"), 1.0pt))

  // ---- 左侧 About 卡片 ----
  rect(9, 218, 460, 405, fill: white, stroke: st(rgb("#dddddd"), 1.2pt))
  t(27, 266, [About], size: 8.4pt, fill: rgb("#222222"), weight: "bold")
  let about = (
    [#text(style: "italic")[robvis] makes it easy to produce high quality figures that],
    [summarise the risk-of-bias assessments performed as],
    [part of a systematic review or research synthesis project.],
  )
  for (i, line) in about.enumerate() {
    t(27, 300 + i * 22.5, line, size: 5.2pt, fill: rgb("#333333"), style: "italic")
  }

  // ---- 右侧 Using the tool ----
  t(488, 256, [Using the tool], size: 9.2pt, fill: rgb("#222222"), weight: "bold")
  t(488, 287, [Example datasets], size: 7.4pt, fill: rgb("#222222"), weight: "bold")
  t(488, 319, [To help familiarise users with the tool, we have provided four example datasets which can be downloaded here:], size: 5.4pt, fill: rgb("#333333"))

  // ---- 四个下载按钮 ----
  let btns = ((490, 632, "RoB2.0 dataset"), (638, 800, "ROBINS dataset"), (806, 962, "QUADAS dataset"), (968, 1108, "RoB1 dataset"))
  for (x0, x1, label) in btns {
    rect(x0, 342, x1, 379, fill: rgb("#e9e9e9"), stroke: st(rgb("#bdbdbd"), 1.0pt), radius: 2pt)
    // 下载图标：向下的箭头 + 底座
    let ix = x0 + 20
    ln((ix, 352), (ix, 364), stroke: st(rgb("#333333"), 1.6pt))
    pl(((ix - 5, 359), (ix, 365), (ix + 5, 359)), stroke: st(rgb("#333333"), 1.6pt))
    ln((ix - 7, 369), (ix + 7, 369), stroke: st(rgb("#333333"), 1.6pt))
    t(x0 + 32, 361, label, size: 5.4pt, fill: rgb("#333333"))
  }
})
