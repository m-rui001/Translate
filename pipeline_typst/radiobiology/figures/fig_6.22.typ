// =====================================================================
// 图 6.22 —— 诊断用放射性核素（T1/2=30 min）与治疗用核素（T1/2=6 h）
// 的肿瘤/血浆時間-活度曲线（TAC）及治疗选择窗
// 原图：fig_6.22.png（1458×342 px）
// 纯 CeTZ 手绘：左右两个 TAC 坐标图、蓝色血浆衰减曲线、绿色肿瘤
// 摄取曲线、诊断静态成像时间窗阴影框与双向箭头、高选择性箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1458
#let H = 342
#let wcm = 18
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8.5pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let blue = rgb("#1f6fb5")
#let green = rgb("#1a9a4a")

// 坐标轴
#let axes(x0, x1, y0, y1) = {
  draw.line(P(x0, y1), P(x0, y0), stroke: (paint: black, thickness: 2.4pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: (paint: black, thickness: 2.4pt))
  draw.content(P(x0 - 26, (y0 + y1) / 2), text(size: 9.5pt, rotate(-90deg, reflow: true)[浓度]), anchor: "center")
  T((x0 + x1) / 2, y1 + 22, [时间], size: 9.5pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：Diagnostic radionuclide =================
  T(320, 20, [诊断用放射性核素（T#sub[1/2] = 30 min）], size: 10pt)
  let lx0 = 100
  let lx1 = 660
  let ly0 = 20
  let ly1 = 300
  axes(lx0, lx1, ly0, ly1)
  // 蓝色血浆曲线：快速指数衰减
  let bp = ()
  for i in range(0, 100) {
    let t = i / 99
    let yv = 0.95 * calc.exp(-5.2 * t)
    bp.push(P(lx0 + 8 + t * 540, ly1 - 10 - yv * 250))
  }
  draw.line(..bp, stroke: (paint: blue, thickness: 3pt))
  // 绿色肿瘤曲线：先升后降
  let gp = ()
  for i in range(0, 100) {
    let t = i / 99
    let yv = 4.2 * t * calc.exp(-2.2 * t) * 0.9
    gp.push(P(lx0 + 8 + t * 540, ly1 - 10 - yv * 250))
  }
  draw.line(..gp, stroke: (paint: green, thickness: 3pt))
  // 静态成像时间窗阴影框
  draw.rect(P(228, 62), P(334, 250), fill: rgb("#cfe0f0").transparentize(35%), stroke: (paint: blue, thickness: 2pt))
  // 双向箭头
  draw.line(P(290, 88), P(290, 232), stroke: (paint: black, thickness: 4pt))
  draw.line(P(290, 88), P(282, 102), stroke: (paint: black, thickness: 4pt))
  draw.line(P(290, 88), P(298, 102), stroke: (paint: black, thickness: 4pt))
  draw.line(P(290, 232), P(282, 218), stroke: (paint: black, thickness: 4pt))
  draw.line(P(290, 232), P(298, 218), stroke: (paint: black, thickness: 4pt))
  // 蓝色箭头与文字
  draw.line(P(340, 214), P(392, 214), stroke: (paint: blue, thickness: 3pt))
  draw.line(P(392, 214), P(380, 208), stroke: (paint: blue, thickness: 3pt))
  draw.line(P(392, 214), P(380, 220), stroke: (paint: blue, thickness: 3pt))
  T(488, 214, [静态成像时间窗], size: 9.5pt)

  // ================= 右：Therapeutic radionuclide =================
  T(1090, 20, [治疗用放射性核素（T#sub[1/2] = 6 h）], size: 10pt)
  let rx0 = 806
  let rx1 = 1380
  axes(rx0, rx1, ly0, ly1)
  // 血浆：快速下降后缓慢
  let rp = ()
  for i in range(0, 100) {
    let t = i / 99
    let yv = 0.92 * calc.exp(-7 * t) + 0.06 * (1 - t)
    rp.push(P(rx0 + 6 + t * 540, ly1 - 10 - yv * 250))
  }
  draw.line(..rp, stroke: (paint: blue, thickness: 3pt))
  // 肿瘤：上升并平台
  let rg = ()
  for i in range(0, 100) {
    let t = i / 99
    let yv = 0.72 * (1 - calc.exp(-9 * t)) + 0.04 * calc.sin(t * 3.14)
    rg.push(P(rx0 + 6 + t * 540, ly1 - 10 - yv * 250))
  }
  draw.line(..rg, stroke: (paint: green, thickness: 3pt))
  // 长双向箭头
  draw.line(P(974, 78), P(974, 238), stroke: (paint: black, thickness: 4pt))
  draw.line(P(974, 78), P(966, 92), stroke: (paint: black, thickness: 4pt))
  draw.line(P(974, 78), P(982, 92), stroke: (paint: black, thickness: 4pt))
  draw.line(P(974, 238), P(966, 224), stroke: (paint: black, thickness: 4pt))
  draw.line(P(974, 238), P(982, 224), stroke: (paint: black, thickness: 4pt))
  // 箭头与文字
  draw.line(P(1030, 214), P(1082, 214), stroke: (paint: blue, thickness: 3pt))
  draw.line(P(1082, 214), P(1070, 208), stroke: (paint: blue, thickness: 3pt))
  draw.line(P(1082, 214), P(1070, 220), stroke: (paint: blue, thickness: 3pt))
  T(1256, 214, [对肿瘤的损伤选择性高于血浆], size: 9.5pt)

  // ================= 图例 =================
  draw.line(P(1270, 46), P(1300, 46), stroke: (paint: green, thickness: 3pt))
  T(1308, 46, [肿瘤 TAC], size: 9.5pt, anchor: "west")
  draw.line(P(1270, 68), P(1300, 68), stroke: (paint: blue, thickness: 3pt))
  T(1308, 68, [血浆 TAC], size: 9.5pt, anchor: "west")
})
