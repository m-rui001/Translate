// =====================================================================
// 图 4.70 —— 苯在水/表面活性剂体系中经 Fe 催化、H2O2 氧化制苯酚（CeTZ 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_70.png（449×114 px）
//
// 内容：苯环 ——[Fe], H2O2 / water, surfactant——> 苯酚（OH 取代）。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 449
#let H = 114
#let u = 12 / W // 画布宽 12 cm
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "zh", region: "cn")

// 原图像素 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板与线型 -------------------------
#let c-ink = rgb("#1A1A1A")
#let st-main = stroke(paint: c-ink, thickness: 1.5pt, join: "round", cap: "round") // 环与键
#let st-thin = stroke(paint: c-ink, thickness: 1.4pt, join: "round", cap: "round") // 箭头

// ------------------------- 基础绘图函数 -------------------------
// 实线键
#let bond(x1, y1, x2, y2, st: st-main) = draw.line(P(x1, y1), P(x2, y2), stroke: st)

// 苯环（六边形 + 三条交替的内侧双键线）
//   cx, cy：环心；rx, ry：外接六边形的水平/垂直半轴（尖顶朝上）
#let benzene(cx, cy, rx, ry) = {
  // 六个顶点：从其正上方顶点开始顺时针
  let v = (
    (cx, cy - ry), // 上
    (cx + rx, cy - ry / 2), // 右上
    (cx + rx, cy + ry / 2), // 右下
    (cx, cy + ry), // 下
    (cx - rx, cy + ry / 2), // 左下
    (cx - rx, cy - ry / 2), // 左上
  )
  let pts = v.map(p => P(p.at(0), p.at(1)))
  draw.line(..pts, close: true, stroke: st-main)

  // 三条内侧双键线：左侧竖边、右上斜边、右下斜边，均与对应外边平行并偏向环心
  // 左侧竖边
  bond(cx - rx * 0.80, cy - ry * 0.31, cx - rx * 0.80, cy + ry * 0.31)
  // 右上斜边：与外边 (cx, cy-ry)→(cx+rx, cy-ry/2) 平行
  bond(cx + rx * 0.18, cy - ry * 0.82, cx + rx * 0.80, cy - ry * 0.49)
  // 右下斜边：与外边 (cx, cy+ry)→(cx+rx, cy+ry/2) 平行
  bond(cx + rx * 0.18, cy + ry * 0.82, cx + rx * 0.80, cy + ry * 0.49)
}

// =====================================================================
#canvas({
  // 白色底板固定整页边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：苯（反应物） =================
  // 环心 (48, 54.5)，水平半轴 37、垂直半轴 39
  benzene(48, 54.5, 37, 39)

  // ================= 反应箭头与条件 =================
  // 主箭头：x 98 → 290，y = 55
  draw.line(P(98, 55), P(290, 55), stroke: st-thin)
  // 开放式箭头（两翼）
  draw.line(P(290, 55), P(276, 46), P(290, 55), P(276, 64), stroke: st-thin)

  // 箭头上方：[Fe]，H2O2（下标 2 使用数学排版）
  draw.content(P(186, 33),
    text(size: 15pt, fill: c-ink)[[Fe], H#sub[2]O#sub[2]],
    anchor: "center")
  // 箭头下方：water, surfactant
  draw.content(P(197, 73),
    text(size: 15pt, fill: c-ink)[water, surfactant],
    anchor: "center")

  // ================= 右侧：苯酚（产物） =================
  // 环心 (347.5, 58)，水平半轴 38.5、垂直半轴 40
  benzene(347.5, 58, 38.5, 40)
  // 酚羟基：自右上顶点 (386, 38) 向右上方伸出 C–O 键
  bond(386, 40, 404, 30)
  // OH 标签
  draw.content(P(421, 24), text(size: 15pt, fill: c-ink)[OH], anchor: "center")
})
