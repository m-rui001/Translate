// 图 11.16 Tom/Jason 矿床供给区硫化物硫同位素箱线图
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 681 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 681
#let u = 15cm / W
#let y = rgb("#e8e85a")
#let o = rgb("#f0b040")
#let b = rgb("#4aa0c8")
#context canvas({
  bg(u, W, H)
  box_rows(u, 470, 15, 1010, 610, 0, 25, (
    ([全岩黄铁矿 Tom], 8.3, 9.0, 10.0, 11.9, 12.4, y, 10.4, [n=7], ()),
    ([全岩闪锌矿 Tom], 11.2, 11.4, 12.3, 13.8, 14.0, o, 12.0, [n=4], ())),
    xlabel: [], xstep: 5)
  let draw_tsr(x, lab) = {
    let xx = 470 + x / 25 * 1010
    ln(u, xx, 15, xx, 625, c: rgb("#4a7ac8"), w: 2pt, dash: "dashed")
    txt(u, xx + 4, 520, lab, size: 13pt, rot: -90deg)
  }
  draw_tsr(9.7, [150°C]); draw_tsr(13.7, [200°C]); draw_tsr(16.2, [250°C]); draw_tsr(18.3, [300°C])
  // 右侧 Group 2 与 Group 1 数据(直接绘制)
  let rows2 = (
    ([全岩闪锌矿 Jason], 16.9, 17.0, 17.2, 17.5, 17.6, o, 17.2, [n=3]),
    ([全岩黄铁矿 Jason], 15.4, 17.0, 17.4, 17.8, 19.0, b, 17.3, [n=8]),
    ([全岩方铅矿 Jason], 7.5, 11.5, 14.7, 17.6, 20.0, b, 14.7, [n=9]))
  for (i, row) in rows2.enumerate() {
    let (name, lo, q1, med, q3, hi, fill, mean, n) = row
    let cy = 120 + i * 100
    txt(u, 460, cy, name, size: 10pt, anchor: "east")
    let fx(v) = 470 + v / 25 * 1010
    ln(u, fx(lo), cy, fx(q1), cy, w: 0.9pt); ln(u, fx(q3), cy, fx(hi), cy, w: 0.9pt)
    ln(u, fx(lo), cy - 12, fx(lo), cy + 12, w: 0.9pt); ln(u, fx(hi), cy - 12, fx(hi), cy + 12, w: 0.9pt)
    rc(u, fx(q1), cy - 22, fx(q3) - fx(q1), 44, fill: fill, stroke: black, sw: 0.8pt)
    ln(u, fx(med), cy - 22, fx(med), cy + 22, w: 1.5pt)
    ln(u, fx(mean) - 8, cy - 8, fx(mean) + 8, cy + 8, w: 1pt); ln(u, fx(mean) - 8, cy + 8, fx(mean) + 8, cy - 8, w: 1pt)
    txt(u, fx(hi) + 12, cy, n, size: 11pt, anchor: "west")
  }
  txt(u, 640, 270, [(Gardner & Hutcheon 1985)], size: 11pt)
  // 海水硫酸盐
  ln(u, 470 + 23.7 / 25 * 1010, 15, 470 + 23.7 / 25 * 1010, 625, c: rgb("#2b6cb0"), w: 5pt)
  txt(u, 470 + 23.7 / 25 * 1010 + 30, 550, [海水硫酸盐], size: 13pt, rot: -90deg)
  txt(u, 470 + 1010/2, 665, [$δ^(34)"S"$ (‰)], size: 18pt)
})
