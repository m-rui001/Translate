// 图 11.10 Mt Isa CD Pb-Zn 矿化硫化物硫同位素箱线图
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 800 / 1402, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1402
#let H = 800
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  box_rows(u, 360, 25, 1010, 610, -20, 40, (
    ([细粒黄铁矿], 6, 10, 12, 15, 25, rgb("#e8e85a"), 12, [n=104], ()),),
    xlabel: [$δ^(34)"S"$ (‰)], xstep: 10)
  // 右侧三组历史数据
  let rows = (
    ([Solomon (1965) 全岩黄铁矿], 10, 15, 18, 20, 30, rgb("#e8e85a"), 18, [n=16], ()),
    ([Solomon (1965) 全岩磁黄铁矿], 12, 14, 16, 18, 29, rgb("#e86a90"), 16, [n=8], ()),
    ([Solomon (1965) 全岩闪锌矿], 13, 17, 19, 21, 25, rgb("#f0b040"), 19, [n=6], ()),
    ([Solomon (1965) 全岩方铅矿], 12, 14, 18, 20, 22, rgb("#4aa0c8"), 17, [n=5], ()),
    ([Smith 等 (1978) 全岩黄铁矿], 17, 18, 19, 20, 22, rgb("#e8e85a"), 19, [n=15], ()),
    ([Smith 等 (1978) 全岩磁黄铁矿], 16, 17, 18, 19, 20, rgb("#e86a90"), 18, [n=10], ()),
    ([Smith 等 (1978) 全岩闪锌矿], 18, 19, 20, 21, 22, rgb("#f0b040"), 20, [n=13], ()),
    ([Smith 等 (1978) 全岩方铅矿], 17, 18, 19, 20, 21, rgb("#4aa0c8"), 19, [n=15], ()))
  for (i, row) in rows.enumerate() {
    let (name, lo, q1, med, q3, hi, fill, mean, n, outs) = row
    let cy = 120 + i * 60
    txt(u, 350, cy, name, size: 9pt, anchor: "east")
    let fx(v) = 360 + (v + 20) / 60 * 1010
    ln(u, fx(lo), cy, fx(q1), cy, w: 0.8pt); ln(u, fx(q3), cy, fx(hi), cy, w: 0.8pt)
    rc(u, fx(q1), cy - 16, fx(q3) - fx(q1), 32, fill: fill, stroke: black, sw: 0.7pt)
    ln(u, fx(med), cy - 16, fx(med), cy + 16, w: 1.2pt)
    ln(u, fx(mean) - 4, cy - 4, fx(mean) + 4, cy + 4, w: 0.6pt); ln(u, fx(mean) - 4, cy + 4, fx(mean) + 4, cy - 4, w: 0.6pt)
    txt(u, fx(hi) + 8, cy, n, size: 9pt, anchor: "west")
  }
  // 海水硫酸盐区
  rc(u, 360 + (21.5 + 20) / 60 * 1010, 30, 6 / 60 * 1010, 700, fill: rgb("#b0c0e0"), stroke: none)
  txt(u, 1010 + 20, 250, [可能的范围], size: 10pt); txt(u, 1010 + 20, 265, [海水硫酸盐], size: 10pt); txt(u, 1010 + 20, 280, [值], size: 10pt)
  ar(u, 1090, 250, 990, 250, w: 1pt)
})
