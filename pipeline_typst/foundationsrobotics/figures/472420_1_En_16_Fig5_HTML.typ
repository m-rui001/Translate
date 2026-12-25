// 图 16.5  基于生命伦理学与 AI 伦理原则的公共卫生保健无人机伦理框架
// 原图 1357×670
#import "_kit.typ": *
#fig(1357, 670, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let lw = st(blk, 2.2pt)
  let thin = st(blk, 1.4pt)
  // ===== 顶层根节点：无人机图标 + 黑色框 =====
  circle(548, 38, 36, fill: white, stroke: lw)
  // 小无人机图标
  for (dx, dy) in ((-16, -10), (16, -10), (-16, 10), (16, 10)) {
    ellipse(548 + dx, 38 + dy, 12, 5, fill: white, stroke: lw)
  }
  ln((532, 28), (564, 48), stroke: lw)
  ln((532, 48), (564, 28), stroke: lw)
  circle(548, 38, 5, fill: blk, stroke: none)
  rect(535, 18, 760, 86, fill: rgb("#1a1a1a"), stroke: none)
  txt(648, 40, "公共场所的无人机", size: 20pt, fill: white)
  txt(648, 66, "医疗", size: 20pt, fill: white)
  // 从根节点向下的连接线
  ln((545, 88), (545, 118), stroke: lw)
  ln((155, 118), (1140, 118), stroke: lw)
  // 5 个伦理原则（图标圆 + 矩形框）
  let principle(cx, y0, y1, label, icon) = {
    ln((cx, 118), (cx, y0), stroke: lw)
    circle(cx, y0, 38, fill: white, stroke: lw)
    // 图标简笔
    icon(cx, y0)
    rect(cx - 6, y0 + 32, cx + 255, y1, fill: white, stroke: lw)
    txt(cx + 128, (y0 + 32 + y1) / 2, label, size: 20pt)
  }
  // 图标函数
  let thumbs-up(cx, cy) = {
    rect(cx - 16, cy - 6, cx - 8, cy + 18, fill: blk, stroke: none, radius: 2pt)
    pl(((cx - 4, cy - 4), (cx + 4, cy - 20), (cx + 12, cy - 20), (cx + 10, cy - 4), (cx + 22, cy - 4),
        (cx + 18, cy + 16), (cx - 4, cy + 16)), fill: blk, stroke: none, close: true)
  }
  let thumbs-down(cx, cy) = {
    rect(cx - 16, cy - 18, cx - 8, cy + 6, fill: blk, stroke: none, radius: 2pt)
    pl(((cx - 4, cy + 4), (cx + 4, cy + 20), (cx + 12, cy + 20), (cx + 10, cy + 4), (cx + 22, cy + 4),
        (cx + 18, cy - 16), (cx - 4, cy - 16)), fill: blk, stroke: none, close: true)
  }
  let book(cx, cy) = {
    rect(cx - 20, cy - 18, cx - 2, cy + 20, fill: blk, stroke: none)
    rect(cx + 2, cy - 18, cx + 20, cy + 20, fill: blk, stroke: none)
    ln((cx, cy - 18), (cx, cy + 20), stroke: st(white, 2pt))
  }
  let gavel(cx, cy) = {
    ln((cx - 16, cy + 18), (cx + 6, cy - 4), stroke: st(blk, 6pt))
    rect(cx - 2, cy - 22, cx + 22, cy - 2, fill: blk, stroke: none)
    rect(cx - 18, cy + 14, cx + 12, cy + 22, fill: blk, stroke: none)
  }
  let traffic(cx, cy) = {
    rect(cx - 10, cy - 22, cx + 10, cy + 22, fill: blk, stroke: none, radius: 4pt)
    circle(cx, cy - 13, 5, fill: white, stroke: none)
    circle(cx, cy, 5, fill: white, stroke: none)
    circle(cx, cy + 13, 5, fill: white, stroke: none)
  }
  principle(45, 152, 180, "1. Beneficence", thumbs-up)
  principle(290, 152, 180, "2. Non-Maleficence", thumbs-down)
  principle(548, 152, 180, "3. Autonomy", book)
  principle(795, 152, 180, "4. Justice", gavel)
  principle(1028, 152, 180, "5. Explicability", traffic)
  // ===== 价值子项 =====
  let value(x_parent, x_icon, y, label) = {
    ln((x_icon, y), (x_icon - 36, y), stroke: lw)
    circle(x_icon, y, 28, fill: white, stroke: lw)
    // 通用小图标（简化为实心图形）
    rect(x_icon - 8, y - 10, x_icon + 8, y + 10, fill: blk, stroke: none)
    rect(x_icon - 4, y + 12, x_icon + 30, y + 48, fill: white, stroke: lw)
    txt(x_icon + 13, y + 30, label, size: 15pt)
  }
  // 各原则的垂直主线
  let vline(x, y0, y1) = ln((x, y0), (x, y1), stroke: lw)
  // Beneficence 子项
  vline(45, 196, 440)
  value(45, 45, 250, "Human welfare")
  value(45, 45, 360, "Jobs/human skills")
  value(45, 45, 440, "Environmental sustainability")
  // Non-Maleficence 子项
  vline(290, 196, 640)
  value(290, 290, 250, "Privacy")
  value(290, 290, 330, "Safety")
  value(290, 290, 430, "Security")
  value(290, 290, 510, "Jobs/human skills")
  value(290, 290, 582, "Calmness")
  value(290, 290, 650, "Environmental sustainability")
  // Autonomy 子项
  vline(548, 196, 430)
  value(548, 548, 250, "Agency")
  value(548, 548, 330, "Responsibility")
  value(548, 548, 410, "Trust")
  // Justice 子项
  vline(795, 196, 260)
  value(795, 795, 250, "Fairness")
  // Explicability 子项
  vline(1028, 196, 350)
  value(1028, 1028, 250, "Intelligibility")
  value(1028, 1028, 330, "Accountability")
  // 右侧括号：Ethical principles / Values
  let brace(x, y0, y1) = {
    let mid = (y0 + y1) / 2
    pl(((x, y0), (x + 12, y0 + 4), (x + 14, y0 + 20), (x + 14, mid - 12), (x + 20, mid),
        (x + 14, mid + 12), (x + 14, y1 - 20), (x + 12, y1 - 4), (x, y1)), stroke: st(blk, 1.6pt))
  }
  brace(1254, 118, 200)
  txt(1290, 160, "伦理", size: 20pt)
  txt(1290, 186, "原则", size: 20pt)
  brace(1254, 224, 664)
  txt(1290, 444, "价值观", size: 20pt)
})
