// =====================================================================
// 图 5.8 —— 四种不同边界条件下前两阶振型函数对比（实线/虚线）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_8.png（1061×618 px）
// 左上：静止刚体（0 阶）；右上/左下/右下：不同边界条件的一、二阶模态
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1061
#let Hp = 618
#let Wc = 16
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "en")

#let axis-grey = luma(170)
#let ink = luma(30)

// 绘制一组坐标轴（无刻度数字）；x0..x1 为横轴像素，y0 为纵轴零线像素，dy 为单位像素
#let axes(x0, x1, ytop, ybot, yzero) = {
  draw.line(P(x0, ytop), P(x0, ybot), stroke: 0.7pt + axis-grey)
  draw.line(P(x0, yzero), P(x1, yzero), stroke: 0.7pt + axis-grey)
  // 横轴 0..1 的六等分小刻度
  for i in range(0, 6) {
    let x = x0 + i / 5 * (x1 - x0)
    draw.line(P(x, yzero - 4), P(x, yzero + 4), stroke: 0.5pt + axis-grey)
  }
}

// 绘制采样曲线
#let sample(f, x0, x1, yzero, height, stroke) = {
  let n = 160
  for i in range(0, n) {
    let xa = i / n
    let xb = (i + 1) / n
    draw.line(
      P(x0 + xa * (x1 - x0), yzero - f(xa) * height),
      P(x0 + xb * (x1 - x0), yzero - f(xb) * height),
      stroke: stroke,
    )
  }
}

// 横轴刻度标注 0.0 … 1.0
#let xlabels(x0, x1, yzero) = {
  let labs = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for i in range(0, 6) {
    let x = x0 + i / 5 * (x1 - x0)
    draw.content(P(x, yzero + 16), text(size: 7pt, fill: ink)[#labs.at(i)], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ================= 左上：0 阶（静止/刚体） =================
  let x0 = 18
  let x1 = 512
  let yb = 282
  let yt = 8
  axes(x0, x1, yt, yb, yb)
  // 左侧纵轴刻度
  for i in range(0, 5) {
    let y = yb - i / 4 * (yb - yt)
    draw.line(P(x0 - 4, y), P(x0 + 4, y), stroke: 0.5pt + axis-grey)
  }
  xlabels(x0, x1, yb)
  sample(x => x, x0, x1, yb, yb - yt, 0.9pt + ink) // 虚线为线性
  sample(x => x, x0, x1, yb, yb - yt, (paint: ink, thickness: 0.9pt, dash: (4pt, 3pt)))
  sample(x => calc.pow(x, 2.3), x0, x1, yb, yb - yt, 0.9pt + ink)
  // 重新画虚线在上层，与原图一致
  sample(x => x, x0, x1, yb, yb - yt, (paint: ink, thickness: 0.9pt, dash: (4pt, 3pt)))

  // ================= 右上：两端简支（对称） =================
  let x0r = 580
  let x1r = 1042
  let yzr = 118
  let dyr = 108
  axes(x0r, x1r, 4, 232, yzr)
  for i in range(-3, 4) {
    let y = yzr - i / 2 * dyr
    draw.line(P(x0r - 4, y), P(x0r + 4, y), stroke: 0.5pt + axis-grey)
    let labs = ("-1.5", "-1.0", "-0.5", "0.0", "0.5", "1.0", "1.5")
    draw.content(P(x0r - 8, y), text(size: 7pt)[#labs.at(i + 3)], anchor: "east")
  }
  xlabels(x0r, x1r, yzr)
  sample(x => 1.5 * calc.sin(2 * calc.pi * x), x0r, x1r, yzr, dyr, 0.9pt + ink)
  sample(x => 1.0 * calc.sin(2.5 * calc.pi * x), x0r, x1r, yzr, dyr, (paint: ink, thickness: 0.9pt, dash: (4pt, 3pt)))

  // ================= 左下：一端固支一端自由（非对称） =================
  let x0l = 18
  let x1l = 512
  let yzl = 468
  let dyl = 94
  axes(x0l, x1l, 320, 612, yzl)
  for i in range(0, 6) {
    let y = yzl - i / 4 * 150
    draw.line(P(x0l - 4, y), P(x0l + 4, y), stroke: 0.5pt + axis-grey)
  }
  xlabels(x0l, x1l, yzl)
  // 实线：先升后降的弯曲模态（分段正弦近似）
  let fbl(x) = {
    if x <= 0.8 {
      1.0 * calc.sin(calc.pi * x / 0.8)
    } else {
      -1.5 * calc.sin(calc.pi * (x - 0.8) / 0.6)
    }
  }
  sample(fbl, x0l, x1l, yzl, dyl, 0.9pt + ink)
  sample(x => 1.5 * calc.sin(calc.pi * x / 0.65), x0l, x1l, yzl, dyl, (paint: ink, thickness: 0.9pt, dash: (4pt, 3pt)))

  // ================= 右下：另一种边界（反对称/高阶） =================
  let x0b = 580
  let x1b = 1042
  let yzb = 468
  let dyb = 94
  axes(x0b, x1b, 320, 612, yzb)
  for i in range(-3, 4) {
    let y = yzb - i / 2 * dyb
    draw.line(P(x0b - 4, y), P(x0b + 4, y), stroke: 0.5pt + axis-grey)
    let labs = ("-1.5", "-1.0", "-0.5", "0.0", "0.5", "1.0", "1.5")
    draw.content(P(x0b - 8, y), text(size: 7pt)[#labs.at(i + 3)], anchor: "east")
  }
  xlabels(x0b, x1b, yzb)
  sample(x => 1.5 * calc.sin(2.5 * calc.pi * x), x0b, x1b, yzb, dyb, 0.9pt + ink)
  sample(x => 1.0 * calc.sin(2 * calc.pi * x), x0b, x1b, yzb, dyb, (paint: ink, thickness: 0.9pt, dash: (4pt, 3pt)))
})
