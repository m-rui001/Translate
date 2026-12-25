// 图 11.8  机器人控制器的软件体系结构（数据栈、解释器与消息队列）
// 原图 887×713
#import "_kit.typ": *
#fig(887, 713, wcm: 13, h => {
  let (P, rect, txt, ln, pl, arr) = (h.P, h.rect, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let bw = st(blk, 2pt)
  let box(x0, y0, x1, y1, rows) = {
    rect(x0, y0, x1, y1, fill: white, stroke: bw)
    let cy = (y0 + y1) / 2
    let n = rows.len()
    for (i, r) in rows.enumerate() {
      txt((x0 + x1) / 2, cy + (i - (n - 1) / 2) * 42, r, size: 21pt)
    }
  }
  // 各功能框
  box(52, 0, 278, 106, ("Swarm Data",))
  box(52, 166, 276, 278, ("Neighbor", "数据"))
  box(52, 330, 275, 438, ("Virtual", "Stigmergy"))
  box(0, 496, 222, 608, ("输入", "Message", "FIFO"))
  box(277, 496, 553, 606, ("Heap",))
  box(418, 80, 610, 192, ("Activation", "Record", "Stack"))
  box(637, 80, 830, 194, ("Swarm", "Stack"))
  box(418, 276, 830, 397, ("Interpreter",))
  box(663, 494, 887, 608, ("输出", "Message", "FIFO"))
  // 传感器数据总线
  ln((0, 660), (415, 660), stroke: st(blk, 3pt))
  txt(215, 694, "传感器数据", size: 21pt)
  // 执行器数据总线
  ln((475, 660), (887, 660), stroke: st(blk, 3pt))
  txt(672, 694, "执行器数据", size: 21pt)
  // 左侧上行总线（传感器 -> 三个数据栈）
  let up-bus(x, x_to, y) = {
    ln((x, 496), (x, y), stroke: bw)
    arr((x, y), (x_to, y), col: blk, t: 2pt, scale: 0.6)
  }
  ln((30, 650), (30, 50), stroke: bw)
  arr((30, 50), (52, 50), col: blk, t: 2pt, scale: 0.6)
  arr((30, 56), (52, 56), col: blk, t: 2pt, scale: 0.6)
  arr((30, 222), (52, 222), col: blk, t: 2pt, scale: 0.6)
  arr((30, 384), (52, 384), col: blk, t: 2pt, scale: 0.6)
  arr((30, 216), (52, 216), col: blk, t: 2pt, scale: 0.6)
  ln((30, 386), (30, 496), stroke: bw)
  // 传感器 -> 输入 FIFO
  arr((110, 650), (110, 608), col: blk, t: 2pt, scale: 0.6)
  // 传感器 -> Heap
  arr((355, 650), (355, 606), col: blk, t: 2pt, scale: 0.6)
  // 堆与解释器
  arr((478, 496), (478, 397), col: blk, t: 2pt, scale: 0.6, both: true)
  // 堆与虚拟信息素
  arr((355, 496), (355, 438), col: blk, t: 2pt, scale: 0.6, both: true)
  // 解释器与两个栈
  arr((514, 276), (514, 192), col: blk, t: 2pt, scale: 0.6, both: true)
  arr((735, 276), (735, 194), col: blk, t: 2pt, scale: 0.6, both: true)
  // Swarm Data <-> Interpreter 折线
  pl(((278, 84), (388, 84), (388, 314), (418, 314)), stroke: bw)
  arr((418, 314), (388, 314), col: blk, t: 2pt, scale: 0.6)
  arr((388, 314), (418, 314), col: blk, t: 2pt, scale: 0.6)
  arr((388, 84), (278, 84), col: blk, t: 2pt, scale: 0.6)
  // Neighbor Data <-> Interpreter 折线
  pl(((276, 222), (355, 222), (355, 340), (418, 340)), stroke: bw)
  arr((355, 222), (276, 222), col: blk, t: 2pt, scale: 0.6)
  arr((355, 340), (418, 340), col: blk, t: 2pt, scale: 0.6)
  // Virtual Stigmergy <-> Interpreter 折线
  pl(((275, 372), (398, 372), (398, 356), (418, 356)), stroke: bw)
  arr((275, 384), (398, 384), col: blk, t: 2pt, scale: 0.6)
  arr((398, 372), (275, 372), col: blk, t: 2pt, scale: 0.6)
  arr((398, 356), (418, 356), col: blk, t: 2pt, scale: 0.6)
  // 解释器对虚拟信息素/邻居栈的写入箭头
  arr((418, 300), (275, 300), col: blk, t: 2pt, scale: 0.6)
  // 解释器 -> 输出 FIFO 与执行器总线
  arr((775, 397), (775, 494), col: blk, t: 2pt, scale: 0.6)
  arr((785, 608), (785, 650), col: blk, t: 2pt, scale: 0.6)
  // 解释器直接向执行器总线输出
  ln((608, 397), (608, 650), stroke: bw)
  arr((608, 640), (608, 660), col: blk, t: 2pt, scale: 0.6)
  // 堆向执行器总线输出
  ln((515, 606), (515, 650), stroke: bw)
  arr((515, 650), (515, 660), col: blk, t: 2pt, scale: 0.6)
  // 解释器 -> Heap 的虚线（读/写堆）
  ln((418, 420), (470, 420), stroke: st(blk, 1.6pt, dash: "dashed"))
  arr((470, 420), (418, 420), col: blk, t: 1.6pt, scale: 0.5)
  // 输出 FIFO -> 顶部回环总线 -> Swarm Data
  pl(((887, 540), (860, 540), (860, 38), (278, 38)), stroke: bw)
  arr((278, 38), (280, 38), col: blk, t: 2pt, scale: 0.6)
  arr((860, 38), (278, 38), col: blk, t: 2pt, scale: 0.6)
})
