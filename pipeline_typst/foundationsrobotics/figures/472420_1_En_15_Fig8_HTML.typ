// 图 15.8  简单神经元的梯度反向传播（链式法则）
// 原图 1038×539
#import "_kit.typ": *
#fig(1038, 539, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let gray = rgb("#8a8a8a")
  let lw = st(blk, 2pt)
  let dotb = (dash: "dotted",)
  // 输入节点
  let in1 = (45, 60)
  let in2 = (45, 135)
  let inm = (45, 295)
  circle(in1.at(0), in1.at(1), 38, fill: white, stroke: st(gray, 1.8pt))
  txt(in1.at(0), in1.at(1), [$x_(i,1)$], size: 26pt, fill: gray)
  circle(in2.at(0), in2.at(1), 38, fill: white, stroke: st(gray, 1.8pt))
  txt(in2.at(0), in2.at(1), [$x_(i,2)$], size: 26pt, fill: gray)
  circle(inm.at(0), inm.at(1), 38, fill: white, stroke: st(gray, 1.8pt))
  txt(inm.at(0), inm.at(1), [$x_(i,m)$], size: 26pt, fill: gray)
  for k in range(0, 3) { circle(45, 192 + k * 11, 2.2, fill: blk, stroke: none) }
  // 求和框
  rect(356, 190, 420, 250, fill: white, stroke: lw)
  txt(388, 220, [$sum$], size: 44pt)
  // 激活框
  rect(482, 200, 548, 262, fill: white, stroke: lw)
  txt(515, 231, [$sigma$], size: 34pt)
  // 输出节点
  circle(742, 242, 34, fill: white, stroke: lw)
  // 偏置框
  rect(140, 370, 212, 436, fill: white, stroke: lw)
  txt(156, 404, [$bold(b)$], size: 32pt)
  // 权重连线与标签
  ln((104, 88), (356, 210), stroke: lw)
  ln((104, 150), (356, 218), stroke: lw)
  ln((104, 285), (356, 230), stroke: lw)
  ln((232, 392), (356, 244), stroke: lw)
  // 指向输入节点的反向箭头
  let back(a, b) = arr(a, b, col: blk, t: 2pt, scale: 0.62)
  back((288, 138), (122, 82))
  back((258, 210), (122, 152))
  back((258, 288), (122, 282))
  back((278, 386), (218, 392))
  txt(180, 168, [$w_1$], size: 30pt)
  txt(142, 222, [$w_2$], size: 30pt)
  txt(150, 302, [$w_m$], size: 30pt)
  // 前向与反向箭头
  arr((420, 220), (482, 230), col: blk, t: 2pt, scale: 0.62)
  txt(472, 198, [$(a)$], size: 27pt, fill: gray)
  arr((548, 234), (708, 238), col: blk, t: 2pt, scale: 0.62)
  txt(648, 196, [$(f_theta (x_i))$], size: 27pt, fill: gray)
  // 右侧损失
  txt(890, 186, [$(y_i, f_theta (x_i))$], size: 27pt, fill: gray)
  txt(940, 236, [$L(theta, (x_i, y_i))$], size: 27pt)
  // 局部导数标签
  txt(472, 286, [$dot(L)/dot(a)$], size: 30pt)
  txt(655, 286, [$dot(L)/dot(f)$], size: 30pt)
  // 顶部偏导公式（∂L/∂w1）
  rect(150, 14, 224, 92, fill: white, stroke: lw)
  txt(187, 53, [$dot(L)/dot(w_1)$], size: 30pt)
  txt(252, 54, [$=$], size: 30pt)
  rect(278, 14, 352, 92, fill: white, stroke: st(blk, 2pt, dash: "dotted"))
  txt(315, 53, [$dot(L)/dot(a)$], size: 30pt)
  txt(400, 46, [$dot(a)/dot(w_1)$], size: 30pt)
  // 底部偏导公式（∂L/∂b）
  rect(150, 452, 224, 530, fill: white, stroke: lw)
  txt(187, 491, [$dot(L)/dot(b)$], size: 30pt)
  txt(252, 492, [$=$], size: 30pt)
  rect(278, 458, 352, 530, fill: white, stroke: st(blk, 2pt, dash: "dotted"))
  txt(315, 494, [$dot(L)/dot(a)$], size: 30pt)
  txt(400, 486, [$dot(a)/dot(b)$], size: 30pt)
  // 中间偏导公式（∂L/∂f）
  txt(382, 430, [$=$], size: 30pt)
  rect(418, 380, 490, 456, fill: white, stroke: st(blk, 2pt, dash: "dotted"))
  txt(454, 418, [$dot(L)/dot(f)$], size: 30pt)
  txt(535, 412, [$dot(f)/dot(a)$], size: 30pt)
  // 点线引导
  ln((352, 76), (388, 190), stroke: st(blk, 2pt, dash: "dotted"))
  ln((352, 478), (388, 250), stroke: st(blk, 2pt, dash: "dotted"))
  ln((418, 300), (430, 380), stroke: st(blk, 2pt, dash: "dotted"))
  ln((610, 288), (505, 380), stroke: st(blk, 2pt, dash: "dotted"))
})
