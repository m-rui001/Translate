// =====================================================================
// 图 7.16 —— 景天酸代谢（CAM）光合作用对干热环境的适应
// 原图：figures/fig_7.16.jpeg（1286×1025）
// 上：夜间气孔开放，CO2 固定为 OAA→苹果酸，储存在液泡；
// 下：白天气孔关闭，苹果酸氧化释放 CO2 供卡尔文循环合成糖类。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1286
#let H = 1025
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.18pt, lang: "zh", region: "cn")

#let cyto = rgb("#b8b8b8")
#let chl = rgb("#10e0a0")
#let chld = rgb("#101010")
#let mag = rgb("#6a1a8a")

// 细胞质背景（灰色颗粒）
#let cellbox(x0, y0, x1, y1) = {
  rect(x0, y0, x1, y1, fill: rgb("#e8e8e8"), stroke: st(ink, 1.5pt), radius: 34pt)
  rect(x0 + 22, y0 + 22, x1 - 22, y1 - 22, fill: cyto, stroke: st(ink, 1.4pt), radius: 26pt)
  for i in range(120) {
    let px = x0 + 35 + calc.rem(i * 61, 991) / 991 * (x1 - x0 - 70)
    let py = y0 + 35 + calc.rem(i * 97 + 31, 983) / 983 * (y1 - y0 - 70)
    circle(px, py, 1.5, fill: rgb("#a6a6a6"))
  }
}
#let chloroplast(cx, cy, rx, ry) = {
  ellipse(cx, cy, rx, ry, fill: chl, stroke: st(chld, 1.2pt))
  ellipse(cx, cy, rx - 7, ry - 7, fill: none, stroke: st(rgb("#0c8a64"), 1pt))
}
#let arrow(pts, col: ink, t: 2.6pt) = poly(pts, stroke: st(col, t), mark: (end: "stealth", scale: 0.6, fill: col))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(643, 24, [景天酸代谢（CAM）光合作用：], size: 11.51pt, weight: "bold")
  txt(643, 78, [对炎热干旱环境的适应], size: 11.51pt, weight: "bold")

  // ================= 上：夜间 =================
  cellbox(10, 108, 762, 540)
  txt(335, 140, [绿色组织细胞（类似于叶肉细胞）], size: 8.34pt, weight: "bold")
  chloroplast(340, 330, 292, 152)
  txt(330, 420, [叶绿体], size: 8.34pt, weight: "bold")
  txt(145, 482, [胞质], size: 8.34pt, weight: "bold")

  txt(85, 312, [6CO#sub[2]], size: 8.73pt, weight: "bold")
  txt(255, 215, [OAA], size: 8.73pt, weight: "bold")
  txt(470, 215, [苹果酸], size: 8.73pt, weight: "bold")
  txt(265, 355, [PEP], size: 8.73pt, weight: "bold")
  txt(520, 355, [碳水化合物], size: 8.73pt, weight: "bold")
  txt(185, 295, [PEP羧化酶], size: 7.15pt, weight: "bold")
  // 6CO2 汇入
  arrow(((138, 318), (185, 300), (205, 275)), t: 2.6pt)
  // PEP → OAA
  arrow(((240, 335), (230, 245)), t: 2.8pt)
  // OAA → malic acid
  arrow(((270, 222), (415, 222)), t: 2.8pt)
  // carbohydrate → PEP
  arrow(((435, 355), (315, 355)), t: 2.8pt)
  // malic acid → 胞质 malic acid
  arrow(((525, 232), (640, 265)), t: 2.8pt)
  txt(700, 290, [苹果酸], size: 8.73pt, weight: "bold")
  // 进入液泡
  arrow(((660, 300), (650, 350)), t: 2.8pt)
  ellipse(645, 440, 78, 58, fill: rgb("#eeeeee"), stroke: st(ink, 1.2pt))
  txt(645, 440, [苹果酸\液泡], size: 7.94pt, weight: "bold")

  // 右侧说明文字
  let para(x, y, lines, size: 10.32pt) = {
    for (i, ln_ ) in lines.enumerate() {
      draw.content(P(x, y + i * 42), anchor: "north-west", text(size: size, weight: "bold", ln_))
    }
  }
  para(800, 230, (
    [夜间，#text(style: "italic")[气孔]开放],
    [吸收 CO#sub[2]，固定为],
    [草酰乙酸（OAA）。OAA],
    [被转化成苹果酸],
    [储存在液泡中。],
  ), size: 10.32pt)

  // ================= 下：白天 =================
  cellbox(10, 595, 762, 1000)
  txt(330, 630, [同一个绿色组织细胞！], size: 8.34pt, weight: "bold")
  chloroplast(360, 820, 285, 130)
  txt(420, 900, [叶绿体], size: 8.34pt, weight: "bold")
  txt(285, 948, [胞质], size: 8.34pt, weight: "bold")

  txt(160, 708, [6CO#sub[2]], size: 8.73pt, weight: "bold")
  // 外界 CO2 由苹果酸氧化产生
  txt(100, 925, [6CO#sub[2]], size: 8.73pt, weight: "bold")
  arrow(((150, 895), (195, 765)), t: 2.8pt)
  txt(420, 955, [苹果酸], size: 8.73pt, weight: "bold")
  // 液泡 malic acid
  ellipse(668, 910, 78, 52, fill: rgb("#eeeeee"), stroke: st(ink, 1.2pt))
  txt(668, 905, [苹果酸\液泡], size: 7.94pt, weight: "bold")
  arrow(((600, 925), (515, 955)), t: 2.8pt)
  // 6CO2 → Calvin Cycle
  circle(440, 712, 58, fill: none, stroke: st(ink, 2.4pt))
  txt(440, 712, [卡尔文\循环], size: 8.73pt, weight: "bold")
  arrow(((215, 718), (380, 722)), t: 2.8pt)
  // Calvin Cycle 产物
  txt(565, 692, [NADPH], size: 7.94pt, weight: "bold")
  draw.content(P(560, 738), anchor: "center", text(size: 8.34pt, weight: "bold", fill: rgb("#e01010"))[ATP])
  txt(585, 790, [2 (3PGA)], size: 8.34pt, weight: "bold")
  txt(520, 855, [碳水化合物], size: 8.73pt, weight: "bold")
  // 自 Calvin Cycle 引出的短线
  poly(((495, 700), (525, 690), (545, 690)), stroke: st(ink, 2.2pt))
  poly(((498, 735), (525, 740), (545, 738)), stroke: st(ink, 2.2pt))
  poly(((495, 760), (530, 785), (555, 790)), stroke: st(ink, 2.2pt))
  arrow(((595, 820), (545, 840)), t: 2.6pt)

  // 右侧说明文字
  para(775, 615, (
    [在白天，气孔],
    [关闭以保存 H#sub[2]O。],
    [苹果酸被氧化为],
    [胞质中的 CO#sub[2]。],
    [光合作用产生的 ATP 和],
    [NADPH 用于],
    [卡尔文循环还原 CO#sub[2]],
    [生成 3PGA。该循环使],
    [叶绿体中的葡萄糖],
    [转化为多糖],
  ), size: 9.53pt)
})
