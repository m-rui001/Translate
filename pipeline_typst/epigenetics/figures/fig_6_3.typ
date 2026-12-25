// 图 6.3：ARGONAUTE（AGO）蛋白的系统发育树和结构域结构
// 混合图：a 系统发育树（栅格）、c 三维结构（栅格）保留；图例与 b 结构域示意用 CeTZ 重绘为中文。
#set page(width: 13cm, height: (13 * 848 / 1510) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 848
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// ===== 结构域配色（纵向光泽渐变） =====
#let n-fill = gradient.linear(rgb("#e9edf2"), rgb("#b9c3ce"))
#let paz-fill = gradient.linear(rgb("#fdf5dc"), rgb("#f6d67a"))
#let mid-fill = gradient.linear(rgb("#e2ebf8"), rgb("#a5c3ea"))
#let mc-fill = gradient.linear(rgb("#6fa3d8"), rgb("#3f7ec0"))
#let link-fill = gradient.linear(rgb("#e6ecf8"), rgb("#c2d3ef"))
#let piwi-fill = gradient.linear(rgb("#fcecd6"), rgb("#f2c78f"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 图例（原图右上） =====
  let sw = (
    (rgb("#ea790a"), "动物 AGO"),
    (rgb("#91c162"), "植物 AGO"),
    (rgb("#8677b4"), "动物 PIWI"),
    (rgb("#f3d125"), "WAGO"),
    (rgb("#dce6eb"), "真菌 AGO"),
  )
  let ys = (15, 55, 92, 126, 166)
  for i in range(5) {
    let (col, lab) = sw.at(i)
    draw.rect(P(554, ys.at(i)), P(595, ys.at(i) + 26), fill: col, stroke: 1pt + rgb("#333333"))
    draw.content(P(602, ys.at(i) + 13), text(size: 7.2pt, fill: ink, lab), anchor: "west")
  }

  // ===== 面板 b：AGO 蛋白结构域结构（N–PAZ–Mid/MC–PIWI–C） =====
  draw.content(P(822, 40), text(size: 8.6pt, fill: ink, weight: "bold", "b"), anchor: "center")
  let y0 = 76
  let y1 = 119
  let yc = 97.5
  let dom(x0, x1, fill, lab, tsize: 8.2pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: 1.1pt + rgb("#222222"), radius: 0.07)
    if lab != "" {
      draw.content(P((x0 + x1) / 2, yc), text(size: tsize, fill: ink, lab), anchor: "center")
    }
  }
  dom(820, 865, n-fill, "N", tsize: 8.4pt)
  dom(865, 990, paz-fill, "PAZ")
  dom(990, 1145, mid-fill, "Mid")
  dom(1145, 1183, mc-fill, "MC", tsize: 7.2pt)
  dom(1183, 1200, link-fill, "")
  dom(1200, 1447, piwi-fill, "PIWI")
  // 右侧 C 端连线与 “C”
  draw.line(P(1447, yc), P(1488, yc), stroke: 1.8pt + ink)
  draw.content(P(1488, yc), text(size: 8.2pt, fill: ink, "C"), anchor: "west")
})

// ===== 保留的栅格面板：a 系统发育树、c 三维结构 =====
#place(top + left, dx: 0cm, dy: 0cm, image("fig_6_3_tree.png", width: 765 * u * 1cm))
#place(top + left, dx: 780 * u * 1cm, dy: 150 * u * 1cm, image("fig_6_3_struct.png", width: 730 * u * 1cm))
