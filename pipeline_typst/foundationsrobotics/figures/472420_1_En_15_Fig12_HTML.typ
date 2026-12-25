// 图 15.12  循环神经网络层：(a) 实现视角 (b) 按时间展开视角
// 原图 1358×344
#import "_kit.typ": *
#fig(1358, 344, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let lw = st(blk, 2pt)
  let dash = (dash: "dashed",)
  // 分隔竖虚线
  ln((540, 4), (540, 340), stroke: st(blk, 2pt, dash: "dashed"))
  // 状态框（虚线圆角矩形 + 3 个圆 + 省略点）
  let state-box(x0, y0, x1, y1) = {
    rect(x0, y0, x1, y1, fill: white, stroke: st(blk, 2pt, dash: "dashed"), radius: 22pt)
    let cy = (y0 + y1) / 2
    let n = (x1 - x0) / 3.2
    circle(x0 + 44, cy, 34, fill: white, stroke: st(blk, 2pt))
    circle(x0 + 110, cy, 34, fill: white, stroke: st(blk, 2pt))
    for k in range(0, 3) { circle(x0 + 140 + k * 7, cy, 2, fill: blk, stroke: none) }
    circle(x1 - 42, cy, 34, fill: white, stroke: st(blk, 2pt))
  }
  // ============ (a) 实现视角 ============
  txt(300, 22, "实现视图", size: 25pt)
  txt(112, 188, "隐藏状态", size: 25pt)
  state-box(4, 198, 222, 302)
  state-box(302, 198, 508, 302)
  // 隐藏状态 <-> 当前状态
  arr((298, 230), (226, 230), col: blk, t: 2pt, scale: 0.55)
  arr((226, 262), (298, 262), col: blk, t: 2pt, scale: 0.55)
  txt(256, 210, [$I$], size: 28pt)
  txt(262, 292, [$bold(W)_h, bold(b)_h$], size: 28pt)
  // 输入
  arr((398, 330), (398, 304), col: blk, t: 2pt, scale: 0.6)
  txt(398, 338, [$bold(x)^((t))$], size: 28pt)
  txt(420, 296, [$bold(W), bold(b)$], size: 28pt, anchor: "west")
  // 输出（从当前状态向上，再弯向隐藏状态）
  arr((398, 200), (398, 148), col: blk, t: 2pt, scale: 0.6)
  txt(400, 120, [$f_theta^((t)) (bold(x)^((t)))$], size: 28pt)
  pl(((398, 158), (398, 152), (236, 152), (236, 196)), stroke: lw)
  arr((258, 198), (236, 198), col: blk, t: 2pt, scale: 0.55)
  ln((236, 152), (236, 196), stroke: lw)
  ln((236, 196), (236, 198), stroke: lw)
  // ============ (b) 按时间展开 ============
  txt(712, 22, "时间维视图", size: 25pt)
  let cols = (594, 878, 1154)
  for (i, x0) in cols.enumerate() {
    state-box(x0, 196, x0 + 190, 300)
    // 底部输入
    arr((x0 + 100, 330), (x0 + 100, 302), col: blk, t: 2pt, scale: 0.55)
    txt(x0 + 100, 338, [$bold(x)^((#i))$], size: 28pt)
    txt(x0 + 112, 292, [$bold(W), bold(b)$], size: 28pt, anchor: "west")
    // 顶部输出
    arr((x0 + 100, 196), (x0 + 100, 146), col: blk, t: 2pt, scale: 0.55)
    txt(x0 + 104, 118, [$f_theta^((#i)) (bold(x)^((#i)))$], size: 28pt)
  }
  // 相邻时间步之间的箭头
  arr((784, 248), (876, 248), col: blk, t: 2pt, scale: 0.55)
  txt(830, 284, [$bold(W)_h, bold(b)_h$], size: 24pt)
  arr((1068, 248), (1152, 248), col: blk, t: 2pt, scale: 0.55)
  txt(1110, 284, [$bold(W)_h, bold(b)_h$], size: 24pt)
})
