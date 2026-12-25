// ============================================================
//  图 4.2（原 ch04_fig2.png） 7、11、16 岁时社会/情绪适应不良发生率，
//  按出生时父亲社会阶层分组（1958 年全国儿童发展研究）。
//  原图 1304×924；坐标系沿用原图像素坐标（y 向下）。
//  数据由原图柱高逐项量取。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1304
#let H = 924
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let x0 = 117       // 纵轴
  let x1 = 1265      // 绘图区右端
  let y0 = 735       // 零线
  let ytop = 110     // 25% 网格线
  let vmax = 25
  let y(v) = y0 - v * (y0 - ytop) / vmax

  // 三组年龄的颜色（原图深橄榄绿、深绿、黄绿）
  let colors = (rgb("#5c7a1f"), rgb("#0f6b3f"), rgb("#86b21f"))
  // 四个社会阶层、三个年龄的发生率（%）
  let data = (
    ("I/II", (8.4, 7.4, 4.1)),
    ("IIINM", (10.0, 9.1, 5.6)),
    ("IIIM", (13.6, 12.9, 10.9)),
    ("IV/V", (17.1, 19.0, 18.8)),
  )

  // ---------- 水平网格线与纵轴刻度 ----------
  for v in (0, 5, 10, 15, 20, 25) {
    let yy = y(v)
    ln((x0, yy), (x1, yy), stroke: st(if v == 0 { c-ink } else { c-gray }, if v == 0 { 1.0pt } else { 0.7pt }))
    if v > 0 { txt(98, yy, str(v), size: 7.6pt, anchor: "east") }
  }
  txt(98, y0, [0], size: 7.6pt, anchor: "east")
  ln((x0, ytop - 8), (x0, y0 + 8), stroke: st(c-ink, 1.0pt))

  // ---------- 柱形 ----------
  let bw = 66
  for (gi, (label, vals)) in data.enumerate() {
    let gc = 255 + gi * 300
    for (ai, v) in vals.enumerate() {
      let left = gc + (ai - 1) * bw - bw / 2
      rect(left, y(v), left + bw, y0, fill: colors.at(ai), stroke: st(c-ink, 0.9pt))
    }
    txt(gc, y0 + 36, label, size: 7.8pt)
  }
  // 组间刻度
  for xx in (x0, 405, 705, 1005, x1) {
    ln((xx, y0), (xx, y0 + 12), stroke: st(c-ink, 0.9pt))
  }

  // ---------- 标题与轴标 ----------
  txt(18, 38, [适应不良比例], size: 8.4pt, anchor: "west")
  txt(18, 64, [（%）], size: 8.4pt, anchor: "west")
  txt(665, 805, [出生时社会阶层], size: 8.6pt)

  // ---------- 图例 ----------
  let legend = (("7 岁", colors.at(0)), ("11 岁", colors.at(1)), ("16 岁", colors.at(2)))
  for (i, (lab, col)) in legend.enumerate() {
    let yy = 816 + i * 41
    rect(8, yy - 13, 25, yy + 4, fill: col, stroke: st(c-ink, 0.9pt))
    txt(40, yy - 4, lab, size: 8.0pt, anchor: "west")
  }

  // ---------- 来源 ----------
  txt(1235, 872, [来源：1958 年全国儿童发展研究], size: 7.6pt, anchor: "east")
  txt(1235, 898, [（NCDS）⁶⁴], size: 7.6pt, anchor: "east")
}, length: 1cm))
