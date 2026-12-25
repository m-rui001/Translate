// =====================================================================
// 图 31.2 —— 2017 年与 2000 年世界建筑能耗行业结构（百分比饼图）
// 原图：fig_31_31_2.png（883×403 px）
// 左：2017 年（Industry 66%、Residential 13%、Transport 9%、
//     Other 8%、Agriculture 2%、Construction 2%）；
// 右：2000 年（Industry 70%、Residential 11%、Transport 8%、
//     Other 6%、Agriculture 3%、Construction 2%）。
// 灰色系扇区 + 白边分隔；标签为引线框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 883
#let H0 = 403
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 灰度配色（近原图）
#let c-ind = rgb("#666666")
#let c-res = rgb("#595959")
#let c-tra = rgb("#4D4D4D")
#let c-oth = rgb("#7A7A7A")
#let c-agr = rgb("#707070")
#let c-con = rgb("#8A8A8A")

// 扇区：角度自 12 点顺时针（度）；用折线逼近圆弧
#let slice(cx, cy, r, a0, a1, fill) = {
  let n = calc.max(2, int(calc.ceil((a1 - a0) / 3)))
  let pts = range(n + 1).map(i => {
    let ang = (a0 + (a1 - a0) * i / n) * 1deg
    P(cx + r * calc.sin(ang), cy - r * calc.cos(ang))
  })
  draw.line(..pts, close: true, fill: fill, stroke: (paint: white, thickness: 1.2pt))
}

// 饼图：data 为 (百分比, 颜色) 列表，自 12 点顺时针绘制
#let pie(cx, cy, r, data) = {
  let a = 0.0
  for (pct, col) in data {
    let b = a + pct * 3.6
    slice(cx, cy, r, a, b, col)
    a = b
  }
}

// 白底标签框（两行：名称 + 百分比）
#let label-box(cx, cy, w, h, name, pct) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2),
    fill: white, stroke: (paint: luma(130), thickness: 0.7pt))
  txt(cx, cy - 9, name, size: 9pt)
  txt(cx, cy + 9, pct, size: 9pt)
}

// 引线（浅灰折线）
#let lead(pts) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))),
    stroke: (paint: luma(140), thickness: 0.7pt))
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 两块面板外框
  draw.rect(P(8, 6), P(441, 397), fill: none, stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))
  draw.rect(P(451, 6), P(875, 397), fill: none, stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))

  // ================= 左：2017 =================
  let lc = (228, 192)
  let r = 150
  pie(lc.at(0), lc.at(1), r, (
    (66, c-ind), (2, c-con), (9, c-tra), (8, c-oth), (13, c-res), (2, c-agr),
  ))
  txt(392, 30, "2017", size: 12pt)
  // 标签框 + 引线
  label-box(268, 38, 106, 44, "农业", "2%")
  lead(((268, 60), (246, 52), (218, 44)))
  label-box(117, 66, 108, 44, "住宅", "13%")
  lead(((140, 88), (154, 64)))
  label-box(57, 142, 70, 44, "其他", "8%")
  lead(((92, 142), (92, 130)))
  label-box(60, 228, 88, 44, "交通", "9%")
  lead(((104, 228), (80, 215)))
  label-box(122, 310, 110, 44, "建筑业", "2%")
  lead(((140, 288), (97, 265)))
  label-box(392, 310, 110, 44, "工业", "66%")
  lead(((370, 288), (358, 268)))

  // ================= 右：2000 =================
  let rc = (668, 192)
  pie(rc.at(0), rc.at(1), r, (
    (70, c-ind), (2, c-con), (8, c-tra), (6, c-oth), (11, c-res), (3, c-agr),
  ))
  txt(830, 30, "2000", size: 12pt)
  label-box(690, 40, 106, 44, "农业", "3%")
  lead(((690, 62), (668, 44)))
  label-box(540, 64, 108, 44, "住宅", "11%")
  lead(((565, 86), (582, 69)))
  label-box(484, 140, 70, 44, "其他", "6%")
  lead(((519, 140), (538, 117)))
  label-box(484, 226, 88, 44, "交通", "8%")
  lead(((528, 226), (518, 201)))
  label-box(540, 310, 110, 44, "建筑业", "2%")
  lead(((560, 288), (523, 229)))
  label-box(812, 310, 110, 44, "工业", "70%")
  lead(((790, 288), (798, 268)))
})
