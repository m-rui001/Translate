// 图 8.3  典型三轮机器人的车辆几何结构（全局/局部坐标系与朝向）
// 原图 1358×844
#import "_kit.typ": *
#fig(1358, 844, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr, arc, curve, lines) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr, h.arc, h.curve, h.lines)
  let redc = rgb("#e02020")
  // 顶部宽度 W 尺寸线
  ln((230, 20), (230, 150), stroke: st(ink, 1.4pt))
  ln((447, 20), (447, 150), stroke: st(ink, 1.4pt))
  arr((232, 78), (445, 78), col: ink, t: 1.4pt, scale: 0.5, both: true)
  txt(338, 46, [$W$], size: 12pt)
  // 左侧 B 尺寸线
  ln((0, 240), (60, 240), stroke: st(ink, 1.4pt))
  ln((0, 618), (62, 618), stroke: st(ink, 1.4pt))
  arr((30, 242), (30, 616), col: ink, t: 1.4pt, scale: 0.5, both: true)
  txt(58, 440, [$B$], size: 12pt)
  // 三个轮子（黑色粗斜线）与支架
  let wheel(cx, cy, ang) = {
    let p1 = (cx - 26 * calc.cos(ang) - 12 * calc.sin(ang), cy - 26 * calc.sin(ang) + 12 * calc.cos(ang))
    let p2 = (cx + 26 * calc.cos(ang) + 12 * calc.sin(ang), cy + 26 * calc.sin(ang) - 12 * calc.cos(ang))
    ln(p1, p2, stroke: st(ink, 10pt))
  }
  let tilt = -40deg
  wheel(170, 236, tilt)
  wheel(447, 210, tilt)
  // 中间红色转向轮
  ln((292, 250), (266, 330), stroke: st(redc, 11pt))
  // 车轮安装支架小方块
  for (x, y) in ((200, 236), (440, 236)) {
    pl(((x - 10, y - 8), (x + 14, y - 14), (x + 24, y + 8), (x, y + 14)), stroke: st(ink, 1.4pt), close: true, fill: white)
  }
  // 车体连接线
  ln((170, 236), (450, 214), stroke: st(ink, 1.4pt))
  // 瞬时旋转中心点虚线（三轮汇交）
  let icr = (1320, 652)
  ln((170, 296), icr, stroke: st(ink, 1.1pt, dash: "dashed"))
  ln((296, 300), icr, stroke: st(ink, 1.1pt, dash: "dashed"))
  ln((470, 264), icr, stroke: st(ink, 1.1pt, dash: "dashed"))
  ln((310, 648), icr, stroke: st(ink, 1.1pt, dash: "dashed"))
  // 蓝色弧形箭头（指示旋转方向）
  arc(icr.at(0), icr.at(1), 122, -155, -82, stroke: st(blue, 2.4pt))
  // 右侧 ICR 文字
  lines(720, 470, ("瞬时转动", "中心"), size: 13pt, anchor: "west")
  // 底部 Rr 尺寸
  ln((308, 690), (308, 842), stroke: st(ink, 1.4pt))
  ln((1346, 680), (1346, 842), stroke: st(ink, 1.4pt))
  arr((310, 810), (1344, 810), col: ink, t: 1.4pt, scale: 0.5, both: true)
  txt(720, 778, [$R_r$], size: 12pt)
})
