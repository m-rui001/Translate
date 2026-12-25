// 图 15.2 不同样品类型 Zn 同位素 δ66Zn 箱线图（JMC-Zn 标尺）
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1156 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1156
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 150; let y0 = 15; let w = 1300; let h = 700
  frame(u, x0, y0, w, h, sw: 2pt)
  let fy(v) = y0 + h - (v + 0.5) / 1.9 * h
  for v in range(-4, 14, step: 1) { let vv = v / 10; ln(u, x0, fy(vv), x0 + 12, fy(vv), w: 1.2pt); txt(u, x0 - 10, fy(vv), str(v / 10), size: 13pt, anchor: "east") }
  txt(u, 35, y0 + h/2, [$δ^(66)"Zn"$ (‰)JMC-Zn], size: 21pt, rot: -90deg)
  ln(u, x0, fy(0), x0 + w, fy(0), w: 1pt, c: rgb("#808080"))
  txt(u, x0 + 70, y0 + 40, [全部], size: 13pt, rot: -90deg); txt(u, x0 + 90, y0 + 40, [数据], size: 13pt, rot: -90deg)
  // 误差棒说明
  ln(u, 400, fy(1.08), 420, fy(1.08), w: 2pt); ln(u, 400, fy(1.10), 400, fy(1.08), w: 1.5pt); ln(u, 420, fy(1.06), 420, fy(1.08), w: 1.5pt); dk(u, 410, fy(1.08), 6, fill: black)
  txt(u, 430, fy(1.08), [单次测量的典型不确定度], size: 15pt, anchor: "west")
  // 箱线图辅助
  let bx(i, lo, q1, med, q3, hi, mean, fill, n, outs: (), ncol: black, show_n: true) = {
    let cx = x0 + 85 + i * 50
    ln(u, cx, fy(lo), cx, fy(q1), w: 1.4pt); ln(u, cx, fy(q3), cx, fy(hi), w: 1.4pt)
    ln(u, cx - 12, fy(lo), cx + 12, fy(lo), w: 1.4pt); ln(u, cx - 12, fy(hi), cx + 12, fy(hi), w: 1.4pt)
    rc(u, cx - 19, fy(q3), 38, fy(q1) - fy(q3), fill: fill, stroke: black, sw: 1.5pt)
    ln(u, cx - 19, fy(med), cx + 19, fy(med), w: 1.5pt)
    if mean != none { dk(u, cx, fy(mean), 5, fill: black) }
    if show_n { txt(u, cx, fy(q1) + 16, n, size: 12pt, c: ncol) }
    for o in outs { el(u, cx, fy(o), 5, 5, fill: white, stroke: rgb("#606060"), sw: 1.2pt) }
  }
  bx(0, -0.45, 0.10, 0.24, 0.49, 1.10, 0.34, rgb("#808080"), [483], outs: (1.19,1.23,1.27,1.35), ncol: white)
  bx(1, -0.45, -0.44, -0.42, 0.20, 0.20, -0.22, rgb("#e8c840"), [3], ncol: black)
  bx(2, -0.30, -0.23, -0.14, -0.11, -0.30, -0.17, rgb("#b08030"), [4])
  bx(3, -0.20, -0.13, -0.04, 0.08, -0.20, -0.03, rgb("#8a9a20"), [7])
  bx(4, -0.09, -0.07, -0.02, 0.09, 0.10, 0.01, rgb("#70a040"), [4])
  bx(5, -0.04, 0.03, 0.06, 0.16, 0.21, 0.09, rgb("#b08030"), [10], ncol: white)
  bx(6, 0.07, 0.08, 0.13, 0.15, 0.17, 0.13, rgb("#404040"), [2], ncol: white)
  bx(7, 0.13, 0.15, 0.18, 0.34, 0.39, 0.19, rgb("#404040"), [4], ncol: white)
  bx(8, -0.34, -0.02, 0.17, 0.29, 0.63, 0.67, rgb("#c8d820"), [255], outs: (0.64, 0.67, 1.37), ncol: black)
  bx(9, 0.10, 0.10, 0.23, 0.34, 0.10, 0.23, rgb("#b090c8"), [4])
  bx(10, 0.10, 0.24, 0.26, 0.30, 0.34, 0.26, rgb("#e8a0b8"), [4])
  bx(11, 0.10, 0.18, 0.23, 0.35, 0.36, 0.21, rgb("#c8c8c8"), [32], outs: (0.70, 0.80))
  bx(12, 0.15, 0.20, 0.26, 0.31, 0.38, 0.26, rgb("#808080"), [3])
  bx(13, 0.22, 0.22, 0.27, 0.40, 0.55, 0.31, rgb("#20c0a0"), [5], ncol: white)
  bx(14, -0.07, 0.11, 0.38, 0.50, 0.50, 0.30, rgb("#f0a020"), [4])
  bx(15, 0.16, 0.29, 0.34, 0.40, 0.50, 0.33, rgb("#40a040"), [10])
  bx(16, 0.11, 0.12, 0.30, 0.47, 0.50, 0.36, rgb("#f0c080"), [3])
  bx(17, 0.05, 0.05, 0.56, 0.83, 1.20, 0.47, rgb("#e83040"), [8], outs: (0.59, 0.34, 0.21))
  bx(18, 0.34, 0.34, 0.52, 0.80, 0.92, 0.58, rgb("#f0a0a0"), [4])
  bx(19, 0.50, 0.82, 0.88, 0.93, 1.15, 0.90, rgb("#c02030"), [41], ncol: white)
  bx(20, 0.32, 0.72, 0.90, 1.10, 1.36, 0.92, rgb("#2070c0"), [52], ncol: white)
  // 横线连接
  ln(u, x0 + 360, fy(0.12), x0 + 470, fy(0.12), w: 2pt); ar(u, x0 + 470, fy(0.12), x0 + 470, fy(0.22), w: 2pt)
  // 标题 Sample Type
  txt(u, 830, 745, [样品类型], size: 22pt)
  ln(u, 660, 760, 1010, 760, w: 1.5pt)
  // 图例(4列)
  let items = (
    (rgb("#808080"), [全部数据]), (rgb("#e8c840"), [黄铜矿]), (rgb("#b08030"), [铁铜矿石]), (rgb("#8a9a20"), [铜锌矿石]), (rgb("#404040"), [长英质火山碎屑岩]), (rgb("#606060"), [火山沉积物]), (rgb("#70a040"), [闪锌矿精矿]), (rgb("#8a6a20"), [锌铜矿石]),
    (rgb("#404040"), [泥岩]), (rgb("#404040"), [铜钴矿石]), (rgb("#404040"), [板岩]), (rgb("#20c0a0"), [白云石]), (rgb("#c8d820"), [闪锌矿]), (rgb("#404040"), [蛇纹岩]), (rgb("#404040"), [集块岩]), (rgb("#404040"), [锌铅矿石]),
    (rgb("#b090c8"), [方铅矿]), (rgb("#e8a0b8"), [脉状铁锰碳酸盐]), (rgb("#c8c8c8"), [海相沉积物]), (rgb("#808080"), [页岩]), (rgb("#20c0a0"), [安山岩]), (rgb("#f0a020"), [铜铁矿石]), (rgb("#40a040"), [玄武岩]), (rgb("#f0c080"), [砂岩]),
    (rgb("#70a040"), [铁锌矿石]), (rgb("#404040"), [花岗闪长岩]), (rgb("#e83040"), [花岗岩]), (rgb("#f0a0a0"), [水系沉积物]), (rgb("#404040"), [黄铁矿]), (rgb("#404040"), [黑色片岩]), (rgb("#c02030"), [锰结核]), (rgb("#2070c0"), [碳酸盐沉积物]))
  for (i, (col, name)) in items.enumerate() {
    let c = calc.floor(i / 8); let r = calc.rem(i, 8)
    let lx = 190 + c * 320; let ly = 790 + r * 32
    dk(u, lx, ly + 6, 11, fill: col, stroke: black, sw: 0.8pt)
    txt(u, lx + 18, ly + 6, name, size: 14pt, anchor: "west")
  }
})
