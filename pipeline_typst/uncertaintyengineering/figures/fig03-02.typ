// =====================================================================
// 图 3.2 —— 过程状态的不确定性与主/半主动过程结构
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-02.png（1284×677 px）
// 画面：上方为特性 θ 的概率密度分布（θ̄、2σ(θ)）；中部为工序链 k-1…k+2，
// 中心框列出 工件—容量—变换器—传感器—执行器—控制器/设备；
// 下方 (a) 主动：能源直接调节过程；(b) 半主动：能源调节工件/设备；
// 底部三条线：材料、能源、信息（虚线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 1284
#set page(width: 14cm, height: 677 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 箭头线
#let arr(x0, y0, x1, y1, dash: none) = {
  let st = if dash == none { 1.0pt + ink } else { (paint: ink, thickness: 1.0pt, dash: dash) }
  draw.line(P(x0, y0), P(x1, y1), stroke: st)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 11 * ux + 5 * uy, y1 - 11 * uy - 5 * ux),
            P(x1 - 11 * ux - 5 * uy, y1 - 11 * uy + 5 * ux),
            close: true, fill: ink, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(1284, 677), fill: white, stroke: none)

  // ============ 顶部概率密度分布 ============
  draw.line(P(110, 180), P(110, 35), stroke: 1.0pt + ink)
  draw.line(P(110, 180), P(520, 180), stroke: 1.0pt + ink)
  draw.content(P(40, 55), text(size: 9pt)[$p(theta)$], anchor: "center")
  draw.content(P(40, 100), text(size: 9pt)[密度], anchor: "center")
  draw.content(P(40, 135), text(size: 9pt)[功能], anchor: "center")
  // 两条钟形曲线
  for (cx, h, w) in ((230, 105, 110), (340, 95, 90)) {
    let pts = ()
    for i in range(0, 41) {
      let t = i / 40
      let xx = cx - 1.8 * w + 3.6 * w * t
      let yy = 180 - h * calc.exp(-0.5 * ((xx - cx) / (w / 2)) * ((xx - cx) / (w / 2)))
      pts.push(P(xx, yy))
    }
    draw.line(..pts, stroke: 1.2pt + ink)
  }
  draw.line(P(285, 178), P(285, 90), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  draw.content(P(285, 200), text(size: 9pt)[$overline(theta)$], anchor: "center")
  draw.content(P(230, 215), text(size: 9pt)[$2 sigma(theta)$], anchor: "center")
  draw.content(P(240, 240), text(size: 9pt)[特性 $theta$], anchor: "center")
  draw.line(P(180, 225), P(270, 225), stroke: 1.0pt + ink)
  draw.line(P(180, 225), P(188, 220), stroke: 1.0pt + ink)
  draw.line(P(270, 225), P(262, 220), stroke: 1.0pt + ink)

  // ============ 中部工序链 ============
  draw.content(P(115, 300), text(size: 9pt)[过程], anchor: "center")
  // 工序圆
  for x in (260, 440, 620, 800, 980) {
    draw.circle(P(x, 330), radius: 38 * u, stroke: 1.2pt + ink)
  }
  draw.content(P(260, 330), text(size: 9pt)[输入], anchor: "center")
  draw.content(P(260, 355), text(size: 9pt)[k-1], anchor: "center")
  draw.content(P(440, 330), text(size: 9pt)[输出], anchor: "center")
  draw.content(P(440, 355), text(size: 9pt)[k], anchor: "center")
  draw.content(P(620, 330), text(size: 9pt)[输入], anchor: "center")
  draw.content(P(620, 355), text(size: 9pt)[k+1], anchor: "center")
  draw.content(P(800, 330), text(size: 9pt)[输出], anchor: "center")
  draw.content(P(800, 355), text(size: 9pt)[k+2], anchor: "center")
  // 链上箭头
  arr(300, 330, 400, 330)
  arr(480, 330, 580, 330)
  arr(660, 330, 760, 330)
  arr(840, 330, 940, 330)
  arr(1020, 330, 1100, 330)

  // 中心设备框
  draw.rect(P(430, 420), P(900, 520), stroke: 1.2pt + ink)
  draw.content(P(665, 445), text(size: 8.5pt)[工件 - 容量 - 变换器 - 传感器 - 执行器 - 控制器], anchor: "center")
  draw.content(P(665, 480), text(size: 8.5pt)[设备], anchor: "center")
  // 扰动箭头
  arr(360, 270, 360, 420, dash: "dashed")
  arr(1100, 270, 1100, 420, dash: "dashed")

  // (a)(b) 模式说明
  draw.content(P(220, 575), text(size: 9pt)[(a) 主动：能源调节过程直接], anchor: "center")
  draw.content(P(720, 575), text(size: 9pt)[(b) 半主动：], anchor: "center")
  draw.content(P(720, 605), text(size: 9pt)[能源调节工件、设备], anchor: "center")
  arr(300, 520, 300, 550)
  arr(780, 520, 780, 550)

  // 底部三条线
  draw.line(P(110, 590), P(1150, 590), stroke: 1.2pt + ink)
  draw.line(P(110, 615), P(1150, 615), stroke: 1.2pt + ink)
  draw.line(P(110, 640), P(1150, 640), stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  draw.circle(P(180, 590), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(180, 615), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(180, 640), radius: 5 * u, fill: ink, stroke: none)
  draw.content(P(280, 590), text(size: 9pt)[材料], anchor: "center")
  draw.content(P(280, 615), text(size: 9pt)[能源], anchor: "center")
  draw.content(P(280, 640), text(size: 9pt)[信息], anchor: "center")
})
