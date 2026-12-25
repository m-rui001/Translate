// =====================================================================
// 图 4.10 —— 切削过程模型框图（切屑截面、力、刀具与工件轮廓的闭环耦合）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-10.png（913×297 px）
// 画面：五个方框（切屑截面模型、力模型、工件轮廓、刀具路径、刀具模型）
//   与两个求和点（+、−），构成表示刀具位置、切屑尺寸、径向力、径向偏转
//   反馈关系的信号流闭环。所有方框与连线坐标均由原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 13 / 913
#set page(width: 13cm, height: 297 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 实心小箭头：从 (x,y) 指向 (tx,ty)
#let head(x, y, tx, ty, size: 12) = {
  let dx = tx - x
  let dy = ty - y
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  let bx = tx - ux * size
  let by = ty - uy * size
  let hw = size * 0.35
  draw.line(
    P(tx, ty),
    P(bx + px * hw, by + py * hw),
    P(bx - px * hw, by - py * hw),
    close: true,
    fill: c-ink,
    stroke: none,
  )
}

// 折线箭头：points 为折线顶点，箭头画在最后一段末端
#let poly-arrow(pts) = {
  let n = pts.len()
  let last = pts.at(n - 1)
  let prev = pts.at(n - 2)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-ink)
  head(prev.at(0), prev.at(1), last.at(0), last.at(1))
}

// 方框
#let box(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.2pt + c-ink)

// 求和点
#let sum-point(x, y, sym) = {
  draw.circle(P(x, y), radius: 13 * u, fill: white, stroke: 1.1pt + c-ink)
  draw.content(P(x, y), text(size: 14pt)[#sym], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(913, 297), fill: white, stroke: none)

  // --- 1. 五个方框 ---
  box(52, 12, 255, 88)       // 切屑截面模型
  box(622, 12, 775, 88)      // 力模型
  box(402, 112, 542, 187)    // 工件轮廓
  box(76, 186, 210, 232)     // 刀具路径
  box(666, 241, 817, 288)    // 刀具模型

  // --- 2. 求和点 ---
  sum-point(27, 210, "+")
  sum-point(310, 150, "−")

  // --- 3. 连线与箭头 ---
  // 刀具位置：+ 上端 → 向上 → 折向右进入切屑截面模型
  poly-arrow(((27, 196), (27, 48), (52, 48)))
  // 切屑尺寸：切屑截面模型 → 力模型
  poly-arrow(((255, 48), (622, 48)))
  // 切屑截面分支：从切屑尺寸线向下接入 − 求和点
  poly-arrow(((308, 48), (308, 137)))
  // 工件轮廓 → − 求和点（向左）
  poly-arrow(((402, 150), (323, 150)))
  // − 求和点输出 → 向左再向上进入切屑截面模型底部
  poly-arrow(((297, 150), (158, 150), (158, 88)))
  // 刀具路径 → + 求和点（向左）
  poly-arrow(((76, 210), (40, 210)))
  // 径向偏转：刀具模型 → 向左 → 向上进入 + 求和点底部
  poly-arrow(((666, 265), (27, 265), (27, 223)))
  // 径向力：力模型 → 向右 → 向下 → 向左进入刀具模型右侧
  poly-arrow(((775, 48), (857, 48), (857, 265), (817, 265)))

  // --- 4. 方框内文字 ---
  draw.content(P(150, 34), text(size: 10.5pt)[切屑截面], anchor: "center")
  draw.content(P(98, 64), text(size: 10.5pt)[模型], anchor: "center")
  draw.content(P(688, 34), text(size: 10.5pt)[力], anchor: "center")
  draw.content(P(688, 64), text(size: 10.5pt)[模型], anchor: "center")
  draw.content(P(442, 133), text(size: 10.5pt)[工件], anchor: "center")
  draw.content(P(442, 163), text(size: 10.5pt)[轮廓], anchor: "center")
  draw.content(P(143, 209), text(size: 10.5pt)[刀具路径], anchor: "center")
  draw.content(P(742, 265), text(size: 10.5pt)[刀具模型], anchor: "center")

  // --- 5. 连线旁的文字标注 ---
  draw.content(P(45, 127), text(size: 10.5pt)[刀具], anchor: "center")
  draw.content(P(45, 157), text(size: 10.5pt)[位置], anchor: "center")
  draw.content(P(438, 34), text(size: 10.5pt)[切屑尺寸], anchor: "center")
  draw.content(P(362, 86), text(size: 10pt)[切屑截面], anchor: "center")
  draw.content(P(822, 34), text(size: 10.5pt)[径向力], anchor: "center")
  draw.content(P(238, 277), text(size: 10.5pt)[径向偏转], anchor: "center")
})
