// =====================================================================
// 图 7.43 —— 热等静压（HIP）前后钛合金显微组织对比（矢量示意）
// 原图：figures/fig7.43.jpg（778×448）。3 行 × 2 列金相显微照片：
// 左列 未经 HIP、右列 经 HIP；逐行展示同一试样的孔隙、柱状晶
// 宽度/长度与 α 片层厚度。右侧文字注释 + 左侧比例尺（1000/500/20 μm）。
// 显微照片以灰阶/色块纹理矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 448
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 行参数：y0, y1, 面板 x 范围, 纹理类型
#let rows = (
  (y0: 34, y1: 140, kind: "孔隙", scale: "1000 μm"),
  (y0: 150, y1: 256, kind: "晶粒", scale: "500 μm"),
  (y0: 266, y1: 390, kind: "片", scale: "20 μm"),
)
#let xl = (20, 318)
#let xr = (326, 624)

// 画一幅显微组织示意：底色 + 纹理
#let micro(x0, y0, x1, y1, kind, hip) = {
  rect(x0, y0, x1, y1, fill: rgb("#dcdcdc"), stroke: none)
  let w = x1 - x0
  let h = y1 - y0
  if kind == "孔隙" {
    // 低倍：大块灰晶粒 + 黑色孔隙
    for i in range(34) {
      let px = x0 + calc.rem(i * 53 + 17, w)
      let py = y0 + calc.rem(i * 37 + 11, h)
      let r = 8 + calc.rem(i * 7, 12)
      ell(px, py, r, r * 0.8, fill: if (calc.rem(i, 3) == 0) { rgb("#b8b8b8") } else { rgb("#cccccc") }, stroke: st(rgb("#a0a0a0"), 0.4pt))
    }
    // 孔隙（HIP 后更少/更小）
    let n = if hip { 9 } else { 26 }
    for i in range(n) {
      let px = x0 + 10 + calc.rem(i * 41 + 23, w - 20)
      let py = y0 + 8 + calc.rem(i * 29 + 13, h - 16)
      let r = if hip { 1.3 + calc.rem(i, 2) * 0.6 } else { 2.0 + calc.rem(i, 3) * 1.0 }
      ell(px, py, r, r * 0.8, fill: rgb("#1a1a1a"), stroke: none)
    }
  } else if kind == "晶粒" {
    // 中倍：柱状晶（纵向拉长的灰条）
    for i in range(26) {
      let px = x0 + 4 + i * (w - 8) / 26
      let wid = 4 + calc.rem(i * 3, 5)
      let yoff = calc.rem(i * 7, 12)
      pl(((px, y0 + 2), (px + wid, y0 + 2), (px + wid + 2, y1 - 2 - yoff), (px + 1, y1 - 2 - yoff)), close: true, fill: if (calc.rem(i, 2) == 0) { rgb("#c4c4c4") } else { rgb("#e0e0e0") }, stroke: st(rgb("#9a9a9a"), 0.3pt))
    }
    // 晶界深线
    for i in range(9) {
      let ix = i * 3
      let px = x0 + 4 + ix * (w - 8) / 26
      ln((px, y0 + 4), (px + 1, y1 - 6), stroke: st(rgb("#7a7a7a"), 0.5pt))
    }
    // 少量孔隙
    let n = if hip { 4 } else { 12 }
    for i in range(n) {
      let px = x0 + 8 + calc.rem(i * 47 + 19, w - 16)
      let py = y0 + 8 + calc.rem(i * 31 + 7, h - 16)
      ell(px, py, 1.8, 1.4, fill: rgb("#1a1a1a"), stroke: none)
    }
  } else {
    // 高倍：α 片层（细密斜向亮条） + 少量孔隙
    for i in range(70) {
      let px = x0 + calc.rem(i * 13, w)
      let py = y0 + calc.rem(i * 29 + 7, h)
      let len = 10 + calc.rem(i * 5, 16)
      ln((px, py), (px + len * 0.7, py + len * 0.5), stroke: st(if (calc.rem(i, 2) == 0) { rgb("#a8a8a8") } else { rgb("#f0f0f0") }, 1.1pt))
    }
    let n = if hip { 1 } else { 5 }
    for i in range(n) {
      let px = x0 + 12 + calc.rem(i * 43 + 11, w - 24)
      let py = y0 + 10 + i * (h - 20) / 5
      ell(px, py, 2.2, 1.8, fill: rgb("#1a1a1a"), stroke: none)
    }
  }
  // 面板边框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: st(rgb("#999999"), 0.5pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列表头
  txt(168, 16, [未经 HIP], size: 10pt, fill: black)
  txt(474, 16, [经 HIP], size: 10pt, fill: black)

  // 六幅显微图
  for r in rows {
    micro(xl.at(0), r.y0, xl.at(1), r.y1, r.kind, false)
    micro(xr.at(0), r.y0, xr.at(1), r.y1, r.kind, true)
  }

  // 左侧比例尺（红色横线 + 文字）
  let scalebar(y, label, wpx) = {
    ln((xl.at(0) + 10, y), (xl.at(0) + 10 + wpx, y), stroke: st(rgb("#e02020"), 2.0pt))
    txt(xl.at(0) + 14 + wpx, y, label, size: 7.5pt, fill: rgb("#e02020"), anchor: "west")
  }
  scalebar(128, [1000 μm], 30)
  scalebar(246, [500 μm], 30)
  scalebar(380, [20 μm], 30)
  // 右下角的绿色比例尺
  ln((xr.at(1) - 40, 380), (xr.at(1) - 10, 380), stroke: st(rgb("#20a020"), 2.0pt))
  txt(xr.at(1) - 44, 380, [20 μm], size: 7.5pt, fill: rgb("#20a020"), anchor: "east")

  // 右侧红色箭头注释
  let note(y, y_from, y_to, l1, l2, col: rgb("#c02020")) = {
    // 箭头
    ln((640, y_from), (640, y_to), stroke: st(col, 1.0pt))
    pl(((640, y_to), (636, y_to - 6), (644, y_to - 6)), close: true, fill: col, stroke: none)
    txt(648, y, l1, size: 6.2pt, fill: black, anchor: "west")
    if l2 != "" { txt(648, y + 10, l2, size: 6.2pt, fill: black, anchor: "west") }
  }
  note(164, 150, 140, [Porosity in the], [same sample])
  note(250, 258, 250, [Individual columnar 晶粒s:], [width and length])
  note(384, 392, 384, [α 片厚度], [])

  // 微弱红色箭头/标记（原图中的测量指示）
  ln((92, 60), (112, 76), stroke: st(rgb("#d02020"), 0.8pt))
  ln((72, 92), (88, 104), stroke: st(rgb("#d02020"), 0.8pt))
  ln((430, 170), (480, 186), stroke: st(rgb("#d02020"), 0.8pt))
  ln((470, 300), (520, 318), stroke: st(rgb("#d02020"), 0.8pt))
})
