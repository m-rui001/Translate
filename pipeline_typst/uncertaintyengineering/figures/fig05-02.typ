// =====================================================================
// 图 5.2 —— 前馈/反馈约束下的“供应商–客户–社会”系统框图
// 原图：figures/fig05-02.png（921×1033 px）
// 版本：中文版。三行分别为 (1) 利润 / (2) 功能 / (3) 影响；
//   左列圆圈为约束比较点（g_s1..g_s3、δg1..δg3），中列依次为
//   (1) 供应商 / (2) 客户 / (3) 社会 头像框与活动清单框（x1..x3）；
//   右侧为反馈链（特定成本、影响）与 F1,g1 / F2,g2 / F3,g3 反馈线。
//   顶部为前馈约束、控制输入与前馈反馈的文字说明。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 921
#let H = 1033
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#111111")
#let lw = (paint: ink, thickness: 1.1pt)
#let th = (paint: ink, thickness: 0.8pt)
#let dash = (paint: ink, thickness: 1.0pt, dash: (4pt, 3pt))

#let txt(x, y, body, size: 8pt, anchor: "center", angle: 0deg, weight: "regular") = {
  let c = text(font: ("Times New Roman", "Noto Sans SC"), size: size, weight: weight, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
#let ln(a, b, s: lw) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)
// 实心箭头
#let arrow(a, b, s: (paint: ink, thickness: 1.2pt)) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s, mark: (end: "stealth", scale: 0.55, fill: ink))
}
// 三角箭头（实心大三角，用于粗箭头）
#let tri(px, py, dir, size) = {
  let d = size
  let pts = if dir == "right" { ((px, py), (px - d, py - d * 0.75), (px - d, py + d * 0.75)) }
    else if dir == "left" { ((px, py), (px + d, py - d * 0.75), (px + d, py + d * 0.75)) }
    else if dir == "up" { ((px, py), (px - d * 0.75, py + d), (px + d * 0.75, py + d)) }
    else { ((px, py), (px - d * 0.75, py - d), (px + d * 0.75, py - d)) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: ink, stroke: none)
}
// 人物头像剪影（头 + 肩），hair 控制长发
#let person(cx, cy, s: 1.0, long: false, beard: false) = {
  // 肩部
  draw.line(P(cx - 28 * s, cy + 48 * s), P(cx - 22 * s, cy + 26 * s), P(cx - 10 * s, cy + 18 * s), P(cx + 10 * s, cy + 18 * s), P(cx + 22 * s, cy + 26 * s), P(cx + 28 * s, cy + 48 * s), close: true, fill: ink, stroke: none)
  // 头（白脸 + 黑发）
  draw.circle(P(cx, cy), radius: 18 * s * u, fill: white, stroke: (paint: ink, thickness: 1.0pt))
  // 头顶黑发
  draw.line(P(cx - 18 * s, cy - 2 * s), P(cx - 14 * s, cy - 15 * s), P(cx, cy - 21 * s), P(cx + 14 * s, cy - 15 * s), P(cx + 18 * s, cy - 2 * s), P(cx + 12 * s, cy - 6 * s), P(cx + 6 * s, cy - 12 * s), P(cx - 6 * s, cy - 12 * s), P(cx - 12 * s, cy - 6 * s), close: true, fill: ink, stroke: none)
  if long {
    // 长发（垂至肩部）
    draw.line(P(cx - 19 * s, cy - 8 * s), P(cx - 26 * s, cy + 10 * s), P(cx - 22 * s, cy + 28 * s), P(cx - 14 * s, cy + 22 * s), P(cx - 16 * s, cy + 4 * s), close: true, fill: ink, stroke: none)
    draw.line(P(cx + 19 * s, cy - 8 * s), P(cx + 26 * s, cy + 10 * s), P(cx + 22 * s, cy + 28 * s), P(cx + 14 * s, cy + 22 * s), P(cx + 16 * s, cy + 4 * s), close: true, fill: ink, stroke: none)
  }
  if beard {
    // 络腮胡
    draw.line(P(cx - 14 * s, cy + 6 * s), P(cx - 10 * s, cy + 16 * s), P(cx, cy + 20 * s), P(cx + 10 * s, cy + 16 * s), P(cx + 14 * s, cy + 6 * s), P(cx + 6 * s, cy + 10 * s), P(cx, cy + 8 * s), P(cx - 6 * s, cy + 10 * s), close: true, fill: ink, stroke: none)
  }
}
// 左列比较圆圈
#let node(x, y) = draw.circle(P(x, y), radius: 15 * u, fill: white, stroke: lw)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶部说明文字 ----------
  txt(15, 28, [前馈], size: 8pt, anchor: "west", weight: "bold")
  txt(88, 28, [前馈], size: 8pt, anchor: "west", weight: "bold")
  txt(229, 28, [控制输入：], size: 8pt, anchor: "west", weight: "bold")
  txt(545, 28, [前馈反馈：], size: 8pt, anchor: "west", weight: "bold")
  txt(35, 56, [约束、], size: 8pt, anchor: "west")
  txt(255, 56, [规定的功能], size: 8pt, anchor: "west")
  txt(407, 56, [或], size: 8pt, anchor: "west")
  txt(614, 56, [评估、沟通], size: 8pt, anchor: "west")
  txt(840, 56, [以及], size: 8pt, anchor: "west")
  txt(50, 82, [与受限], size: 8pt, anchor: "west")
  txt(255, 82, [质量约束], size: 8pt, anchor: "west")
  txt(420, 82, [$g_s$], size: 8pt, anchor: "west")
  txt(587, 82, [利益相关者], size: 8pt, anchor: "west")
  txt(787, 82, [特定质量], size: 8pt, anchor: "west")
  txt(58, 108, [设计空间], size: 8pt, anchor: "west")
  txt(546, 108, [$F$ 与], size: 8pt, anchor: "west")
  txt(650, 108, [度量], size: 8pt, anchor: "west")
  txt(740, 108, [功能的], size: 8pt, anchor: "west")
  txt(881, 108, [$g$], size: 8pt, anchor: "west")
  // 点线下划线
  ln((6, 125), (148, 125), s: (paint: ink, thickness: 0.8pt, dash: (1.5pt, 2.5pt)))
  // 顶部散落符号（原图排版残留）：x 与竖排“需求约束”（原图为双重重印，此处按可辨字形排为单列）
  txt(512, 20, [$x$], size: 8pt)
  for (i, s) in ("需", "求", "约", "束").enumerate() {
    txt(492, 48 + i * 15.5, s, size: 7pt)
  }

  // ---------- 三行左侧标签与比较节点 ----------
  let rows = ((214, "(1) 利润"), (508, "(2) 功能"), (812, "(3) 影响"))
  for (yy, lab) in rows {
    txt(18, yy, lab, size: 8pt, anchor: "west")
    node(254, yy)
    // g_s 输入箭头
    ln((165, yy), (232, yy), s: lw)
    tri(238, yy, "right", 12)
  }
  txt(180, 186, [$g_(s 1)$], size: 8.5pt)
  txt(180, 480, [$g_(s 2)$], size: 8.5pt)
  txt(180, 784, [$g_(s 3)$], size: 8.5pt)
  txt(296, 190, [$delta g_1$], size: 8.5pt)
  txt(296, 480, [$delta g_2$], size: 8.5pt)
  txt(296, 782, [$delta g_3$], size: 8.5pt)

  // ---------- 人物/活动框 ----------
  // (1) 供应商
  draw.rect(P(330, 150), P(492, 290), fill: white, stroke: th)
  txt(410, 168, [(1) 供应商], size: 8pt)
  person(380, 228, s: 1.0, long: true)
  person(445, 228, s: 1.0)
  // (2) 客户
  draw.rect(P(330, 448), P(492, 578), fill: white, stroke: th)
  txt(410, 466, [(2) 客户], size: 8pt)
  person(380, 522, s: 1.0, beard: true)
  person(445, 522, s: 1.0, long: true)
  // (3) 社会
  draw.rect(P(330, 748), P(492, 880), fill: white, stroke: th)
  txt(410, 766, [(3) 社会], size: 8pt)
  person(382, 822, s: 1.0)
  person(445, 822, s: 1.0, long: true)

  // 连接：节点→人物框
  ln((269, 214), (330, 214), s: th)
  ln((269, 508), (330, 508), s: th)
  ln((269, 812), (330, 812), s: th)
  // x1/x2/x3 标签与连线
  txt(516, 190, [$x_1$], size: 8.5pt)
  txt(516, 484, [$x_2$], size: 8.5pt)
  txt(516, 788, [$x_3$], size: 8.5pt)
  ln((492, 214), (540, 214), s: th)
  ln((492, 508), (540, 508), s: th)
  ln((492, 812), (540, 812), s: th)

  // 活动清单框
  draw.rect(P(540, 150), P(692, 290), fill: white, stroke: th)
  txt(572, 184, [- 回收], size: 7.5pt, anchor: "west")
  txt(572, 210, [- 采购], size: 7.5pt, anchor: "west")
  txt(572, 236, [- 设计], size: 7.5pt, anchor: "west")
  txt(572, 262, [- 生产], size: 7.5pt, anchor: "west")
  draw.rect(P(540, 448), P(692, 578), fill: white, stroke: th)
  txt(566, 488, [- 使用], size: 7.5pt, anchor: "west")
  txt(566, 514, [- 再利用], size: 7.5pt, anchor: "west")
  draw.rect(P(540, 748), P(692, 880), fill: white, stroke: th)
  txt(566, 800, [- 福利], size: 7.5pt, anchor: "west")
  txt(566, 826, [- 可持续性], size: 7.5pt, anchor: "west")

  // 活动框→右列节点
  ln((692, 214), (759, 214), s: th)
  ln((692, 508), (759, 508), s: th)
  ln((692, 812), (759, 812), s: th)
  node(774, 214)
  node(774, 508)
  node(774, 812)

  // ---------- 右侧反馈链 ----------
  // 内竖线（连接三个右节点）
  ln((774, 229), (774, 493), s: lw)
  ln((774, 523), (774, 797), s: lw)
  tri(774, 244, "up", 12)
  tri(774, 470, "down", 12)
  tri(774, 544, "down", 12)
  tri(774, 782, "down", 12)
  // 外侧回路：节点1 → 右折线 → 节点3
  ln((789, 214), (860, 300), s: lw)
  ln((860, 300), (860, 700), s: lw)
  ln((860, 700), (789, 812), s: lw)
  tri(860, 380, "up", 12)
  tri(860, 590, "down", 12)
  // 中间斜连线（节点2 到外回路）
  ln((789, 508), (860, 560), s: th)
  ln((860, 640), (789, 508), s: th)
  // 竖排文字
  txt(812, 435, [特定成本], size: 8pt, angle: -90deg)
  txt(812, 565, [影响], size: 8pt, angle: -90deg)

  // ---------- 左侧虚线约束链 ----------
  ln((230, 244), (230, 478), s: dash)
  tri(230, 256, "up", 11)
  tri(230, 470, "down", 11)
  ln((230, 538), (230, 782), s: dash)
  tri(230, 550, "up", 11)
  tri(230, 774, "down", 11)
  // 竖排文字
  txt(196, 320, [需求的], size: 7.5pt, angle: -90deg)
  txt(214, 350, [功能], size: 7.5pt, angle: -90deg)
  txt(196, 590, [上限 限制], size: 7.5pt, angle: -90deg)
  txt(214, 638, [影响], size: 7.5pt, angle: -90deg)

  // ---------- 反馈线 F1,g1 / F2,g2 / F3,g3 ----------
  // 从右节点向左下折线到左节点，再水平向右带箭头
  ln((270, 230), (320, 302), s: th)
  ln((320, 302), (630, 302), s: th)
  tri(500, 302, "left", 12)
  txt(660, 300, [$F_1, g_1$], size: 8.5pt)
  ln((270, 524), (320, 592), s: th)
  ln((320, 592), (630, 592), s: th)
  tri(500, 592, "left", 12)
  txt(660, 592, [$F_2, g_2$], size: 8.5pt)
  ln((270, 828), (320, 896), s: th)
  ln((320, 896), (630, 896), s: th)
  tri(500, 896, "left", 12)
  txt(660, 896, [$F_3, g_3$], size: 8.5pt)

  // 右节点斜引线到上方折线（原图连接）
  ln((774, 229), (740, 270), s: th)
})
