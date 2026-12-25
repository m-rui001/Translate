// =====================================================================
// 图 8.6 —— 澳大利亚水生沉积物中二恶英类化学物质的浓度
// 原图：figures/fig8.6.jpg（1007×543 px，书内中文版）
// 对数纵轴（0.01–1000 pg TEQ_DF+PCB g⁻¹ dm）；淡水、河口、海军陆战队
// 三组箱线图（箱体、中位数、须线）与离群点圆点及其样品标注。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let px-w = 1007
#let px-h = 543
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-ink = rgb("#222222")

// 纵轴换算：由原图刻度（1000→y=40，每十倍 97.5 px）
#let Y(v) = 331.5 - 97.5 * calc.log(v, base: 10)

// 箱线图：给定箱体、中位数、须线端点
#let boxplot(x1, x2, yq3, ymed, yq1, ytop, ybot, ycapw: 28) = {
  let cx = (x1 + x2) / 2
  // 须线
  draw.line(P(cx, ytop), P(cx, yq3), stroke: (paint: c-ink, thickness: 1.1pt))
  draw.line(P(cx, yq1), P(cx, ybot), stroke: (paint: c-ink, thickness: 1.1pt))
  draw.line(P(cx - ycapw, ytop), P(cx + ycapw, ytop), stroke: (paint: c-ink, thickness: 1.1pt))
  draw.line(P(cx - ycapw, ybot), P(cx + ycapw, ybot), stroke: (paint: c-ink, thickness: 1.1pt))
  // 箱体
  draw.rect(P(x1, yq3), P(x2, yq1), fill: white, stroke: (paint: c-ink, thickness: 1.1pt))
  draw.line(P(x1, ymed), P(x2, ymed), stroke: (paint: c-ink, thickness: 1.1pt))
}

// 实心离群点
#let dot(x, y, r: 5.2) = draw.circle(P(x, y), radius: L(r), fill: c-ink, stroke: none)

// 文字辅助
#let tc(x, y, body, sz: 7.2pt, anchor: "center") = draw.content(P(x, y), anchor: anchor, text(size: sz, fill: c-ink, body))
#let tl(x, y, body, sz: 7.2pt) = draw.content(P(x, y), anchor: "west", text(size: sz, fill: c-ink, body))

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 纵轴与刻度 ----------
  draw.line(P(103, 33), P(103, 527), stroke: (paint: c-ink, thickness: 1.2pt))
  for (v, lab) in ((1000, "1000"), (100, "100"), (10, "10"), (1, "1"), (0.1, "0.1"), (0.01, "0.01")) {
    let yy = Y(v)
    draw.line(P(95, yy), P(103, yy), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.content(P(88, yy), anchor: "east", text(size: 8pt, fill: c-ink)[#lab])
  }
  // 纵轴标题（旋转）
  draw.content(P(24, 262), anchor: "center",
    text(size: 9pt, rotate(-90deg, reflow: true)[浓度 (pg $"TEQ"_("DF+PCB")$ g⁻¹ dm)]))

  // ---------- 分组标题 ----------
  tc(315, 16, [淡水], sz: 9pt)
  tc(315, 36, [(n=33)], sz: 8pt)
  tc(577, 16, [河口 (n=30)], sz: 9pt)
  tc(864, 16, [海军陆战队 (n=12)], sz: 9pt)

  // ---------- 淡水组 ----------
  // 箱体 x 243–376，须线顶 324、底 470，中位数 402
  boxplot(243, 376, 351, 402, 427, 324, 470, ycapw: 28)
  // 离群点（3.1 与 2.2，两点相邻）
  dot(311, 283)
  dot(311, 296)
  tc(311, 490, [0.042], sz: 7.6pt)
  tl(384, 402, [0.2], sz: 7.6pt)
  tl(140, 262, [3.1-坎宁 R. (FW1A)], sz: 7.2pt)
  tl(140, 286, [2.2 - 坎宁 R. (FW1B)], sz: 7.2pt)

  // ---------- 河口组 ----------
  // 箱体 x 511–643，顶 252、中位 298、底 364；下须线至 443
  boxplot(511, 643, 252, 298, 364, 252, 443, ycapw: 28)
  tc(577, 462, [0.066], sz: 7.6pt)
  tl(652, 298, [2.3], sz: 7.6pt)
  // 离群点
  dot(576, 67)
  dot(576, 127)
  dot(576, 139)
  dot(576, 150)
  dot(576, 178)
  // 两个空心圆
  for cy in (202, 211) {
    draw.circle(P(576, cy), radius: L(5.2), fill: white, stroke: (paint: c-ink, thickness: 1.1pt))
  }
  tl(606, 60, [520-下帕拉马塔R. (ES1B)], sz: 7.0pt)
  tl(606, 122, [下帕拉马塔R (ES1A)], sz: 7.0pt)
  tl(606, 146, [杰克逊港东(FS1A)], sz: 7.0pt)
  tl(606, 170, [植物湾 (ES1A)], sz: 7.0pt)

  // ---------- 海军陆战队组 ----------
  // 箱体 x 818–911，顶 377、中位 425、底 469；上下须线 350/494
  boxplot(818, 911, 377, 425, 469, 350, 494, ycapw: 28)
  tc(864, 513, [0.029], sz: 7.6pt)
  tl(922, 425, [0.12], sz: 7.6pt)
  dot(843.7, 273.3)
  dot(843.7, 294.9)
  tl(748, 244, [4.2-菲利普港湾中心 (MA1A)], sz: 7.2pt)
})
