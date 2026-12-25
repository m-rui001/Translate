// =====================================================================
// 图 1.1 —— 声波在传播过程中的非线性畸变（波形陡化示意）
// 原图：figures/fig_1.1.png（670×204 px），上下两幅波形共享同一 z 轴
//   · 上幅：初始正弦波，标注节点 0、a、b、c、z
//   · 下幅：传播后波形前沿陡化、后沿展宽的非线性畸变波
// 全部用 CeTZ 采样折线手绘；坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 670
#let H = 204
#let u = 14 / W // 画布宽 14 cm
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

// 像素 → CeTZ 坐标（y 翻转）
#let P(x, y) = (x * u, -y * u)

// 采样折线：输入像素坐标点列
#let pline(pts, stroke: 1.3pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 上幅：初始正弦波 ----------------
  // 基线（z 轴）
  draw.line(P(14, 57), P(640, 57), stroke: 1.1pt)
  // 正弦曲线：从 x=18 开始，波长约 265 px，振幅约 31 px
  let top = ()
  for i in range(0, 241) {
    let x = 18 + i * 2.6
    let y = 57 - 31 * calc.sin(2 * calc.pi * (x - 18) / 265)
    top.push((x, y))
  }
  pline(top, stroke: 1.5pt)

  // ---------------- 下幅：非线性畸变波 ----------------
  // 基线
  draw.line(P(10, 150), P(645, 150), stroke: 1.1pt)
  // 畸变波：基波叠加二次谐波（相位锁定），前沿陡、后沿缓
  // 周期约 315 px（整幅约两个畸变周期），前沿陡、后沿缓
  let bot = ()
  for i in range(0, 241) {
    let x = 14 + i * 2.62
    let th = 2 * calc.pi * (x - 14) / 315 - 0.35
    let y = 150 - 43 * (calc.sin(th) + 0.32 * calc.sin(2 * th) - 0.08 * calc.sin(3 * th))
    bot.push((x, y))
  }
  pline(bot, stroke: 1.5pt)

  // ---------------- 上幅文字标注 ----------------
  draw.content(P(20, 38), text(size: 9pt, style: "italic")[0], anchor: "center")
  draw.content(P(200, 72), text(size: 9pt, style: "italic")[a], anchor: "center")
  draw.content(P(310, 72), text(size: 9pt, style: "italic")[b], anchor: "center")
  draw.content(P(465, 70), text(size: 9pt, style: "italic")[c], anchor: "center")
  draw.content(P(652, 68), text(size: 9pt, style: "italic")[z], anchor: "center")
})
