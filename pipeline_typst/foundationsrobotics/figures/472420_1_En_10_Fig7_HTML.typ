// 图 10.7  PPR-2PRP 并联机器人的几何结构
// 原图 886×691（三根平行导轨 + 倾斜动平台杆）
#import "_kit.typ": *
#fig(886, 691, wcm: 12, h => {
  let (P, rect, circle, txt, ln, pl, arr, arc, lines) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr, h.arc, h.lines)
  let blk = rgb("#111111")
  let red = rgb("#e02020")
  let blue = rgb("#1f6fc8")
  let gry = rgb("#8c8c8c")
  // 斜线地基花纹
  let hatch(x0, x1, y, dy) = {
    for i in range(0, int((x1 - x0) / 24) + 1) {
      let x = x0 + i * 24
      if x + 16 <= x1 {
        ln((x, y), (x + 16, y + dy), stroke: st(gry, 1.2pt))
      }
    }
  }
  // 顶部水平导轨
  ln((118, 84), (750, 84), stroke: st(blk, 2pt))
  hatch(118, 230, 84, -22)
  hatch(640, 750, 84, -22)
  // 左侧竖直导轨（地基）
  ln((214, 84), (214, 620), stroke: st(blk, 2pt))
  hatch(214, 238, 170, -18)
  // 左导轨上端斜纹
  for i in range(0, 4) {
    ln((190, 190 - i * 24), (238, 174 - i * 24), stroke: st(gry, 1.2pt))
  }
  for i in range(0, 4) {
    ln((190, 660 - i * 24), (238, 644 - i * 24), stroke: st(gry, 1.2pt))
  }
  // 右侧竖直导轨
  ln((655, 170), (655, 620), stroke: st(blk, 2pt))
  for i in range(0, 4) {
    ln((631, 190 - i * 24), (679, 174 - i * 24), stroke: st(gry, 1.2pt))
  }
  for i in range(0, 4) {
    ln((631, 660 - i * 24), (679, 644 - i * 24), stroke: st(gry, 1.2pt))
  }
  // 底部水平基准线
  ln((100, 620), (745, 620), stroke: st(blk, 1.6pt))
  // 倾斜杆（贯穿三个滑块）
  ln((0, 500), (850, 214), stroke: st(blk, 2pt))
  // 顶部滑块
  rect(400, 74, 490, 106, fill: white, stroke: st(blk, 1.5pt))
  // 顶部滑块向下的竖杆
  ln((445, 106), (445, 475), stroke: st(blk, 2pt))
  // 左下滑块（倾斜放置）
  // 旋转矩形块：手算四个顶点与中心圆位置
  let block(cx, cy, ang) = {
    let a = ang
    let cs = calc.cos(a)
    let sn = calc.sin(a)
    let hw = 50
    let hh = 24
    let pt(dx, dy) = (cx + dx * cs - dy * sn, cy + dx * sn + dy * cs)
    pl((pt(-hw, -hh), pt(hw, -hh), pt(hw, hh), pt(-hw, hh)), fill: white, stroke: st(blk, 1.5pt), close: true)
    circle(cx, cy, 20, fill: white, stroke: st(blk, 1.5pt))
  }
  block(216, 430, -18.5deg)
  // 右滑块
  block(642, 292, -18.5deg)
  // 平台 C（小方块 + 圆）
  rect(414, 329, 476, 387, fill: white, stroke: st(blk, 1.5pt))
  circle(445, 358, 16, fill: white, stroke: st(blk, 1.5pt))
  txt(340, 345, [$C$], size: 14pt, anchor: "west")
  // 平动局部坐标系 x' y'
  arr((445, 358), (628, 272), col: blk, t: 1.4pt, scale: 0.45)
  txt(548, 290, [$x'$], size: 13pt)
  arr((445, 358), (392, 240), col: blk, t: 1.4pt, scale: 0.45)
  txt(400, 262, [$y'$], size: 13pt)
  // 倾角 theta 弧
  arc(445, 358, 88, -0.5, 18, stroke: st(blk, 1.4pt))
  txt(525, 372, [$theta$], size: 13pt)
  // 蓝色水平参考虚线与 h、x 尺寸
  ln((445, 358), (820, 358), stroke: st(blue, 1.5pt, dash: "dashed"))
  arr((520, 358), (520, 427), col: blue, t: 1.6pt, scale: 0.5)
  arr((520, 427), (520, 358), col: blue, t: 1.6pt, scale: 0.5)
  txt(545, 398, [$h$], size: 13pt)
  arr((215, 474), (432, 474), col: blue, t: 1.6pt, scale: 0.5)
  arr((432, 474), (215, 474), col: blue, t: 1.6pt, scale: 0.5)
  txt(310, 484, [$x$], size: 13pt)
  // 红色 s 与 l 尺寸
  arr((214, 548), (655, 548), col: red, t: 1.6pt, scale: 0.5)
  arr((655, 548), (214, 548), col: red, t: 1.6pt, scale: 0.5)
  txt(432, 552, [$s$], size: 13pt)
  ln((745, 355), (800, 355), stroke: st(blk, 1.4pt))
  ln((745, 425), (800, 425), stroke: st(blk, 1.4pt))
  arr((765, 355), (765, 425), col: red, t: 1.6pt, scale: 0.5)
  arr((765, 425), (765, 355), col: red, t: 1.6pt, scale: 0.5)
  txt(790, 395, [$l$], size: 13pt)
  // 尺寸 d1, rho1, rho2, rho3, d3
  arr((175, 40), (250, 40), col: blk, t: 1.4pt, scale: 0.5)
  arr((250, 40), (175, 40), col: blk, t: 1.4pt, scale: 0.5)
  txt(198, 26, [$d_1$], size: 13pt, anchor: "center")
  arr((250, 40), (445, 40), col: blk, t: 1.4pt, scale: 0.5)
  arr((445, 40), (250, 40), col: blk, t: 1.4pt, scale: 0.5)
  txt(318, 26, [$rho_1$], size: 13pt, anchor: "center")
  ln((175, 40), (175, 84), stroke: st(blk, 1.2pt))
  ln((445, 40), (445, 74), stroke: st(blk, 1.2pt))
  // rho2 左侧
  arr((118, 620), (118, 436), col: blk, t: 1.4pt, scale: 0.5)
  arr((118, 436), (118, 620), col: blk, t: 1.4pt, scale: 0.5)
  ln((118, 436), (188, 436), stroke: st(blk, 1.2pt))
  txt(85, 528, [$rho_2$], size: 13pt, anchor: "center")
  // rho3 右侧
  ln((700, 286), (790, 286), stroke: st(blk, 1.4pt))
  arr((742, 620), (742, 286), col: blk, t: 1.4pt, scale: 0.5)
  arr((742, 286), (742, 620), col: blk, t: 1.4pt, scale: 0.5)
  txt(760, 482, [$rho_3$], size: 13pt, anchor: "west")
  txt(760, 610, [$d_3$], size: 13pt, anchor: "west")
  ln((655, 590), (742, 590), stroke: st(gry, 1.4pt))
  // 底部坐标轴与 O
  txt(160, 606, [$O$], size: 14pt, anchor: "center")
  arr((318, 628), (378, 628), col: blk, t: 1.5pt, scale: 0.45)
  txt(352, 598, [$x$], size: 13pt)
  txt(238, 497, [$y$], size: 13pt)
})
