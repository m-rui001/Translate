// =====================================================================
// 图 8.42 —— 现代处理器各操作延迟的数量级网格（表 8.2 的替代表示）
// 原图：figures/8.42.png（648×652 px）
// 10×10 色块：每块代表一种操作的延迟（红→橙→绿→青→紫，从快到慢）；
// 下方为数量级图例：1 ns、100 ns、10,000 ns、1,000,000 ns。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.0
#let u = W / 648
#set page(width: W*1cm, height: 652 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RED = rgb("#E8604A")
#let ORG = rgb("#F0A030")
#let GRN = rgb("#5CC050")
#let CYN = rgb("#40B8C8")
#let PUR = rgb("#8060C0")

#let ops = ("L1 缓存", "分支预测", "ALU 加法", "推测执行", "L2 缓存", "原子操作", "主存", "互斥锁", "上下文切换", "磁盘寻道", "系统调用", "中断", "网络 RTT", "页错误", "进程启动", "SSD 读取", "磁盘 I/O", "GPU 内核", "虚拟机", "远程调用", "同步", "压缩", "加密", "哈希", "排序", "解析", "编译", "分配", "垃圾回收", "网络传输", "磁盘读", "锁竞争", "内核态", "用户态", "缓存失效", "指令发射", "重命名", "写回", "访存", "预取", "分支错误", "内存屏障", "TLB 未命中", "上下文", "调度", "唤醒", "休眠", "启动", "关闭", "就绪")
#let colof(i) = {
  let band = int(i / 10)
  if band == 0 { RED } else if band == 1 { ORG } else if band == 2 { GRN } else if band == 3 { CYN } else { PUR }
}

#context canvas({
  draw.rect(P(0, 0), P(648, 652), fill: white, stroke: none)
  let x0 = 80; let y0 = 20; let s = 40
  for i in range(100) {
    let cx = calc.rem(i, 10); let cy = calc.quo(i, 10)
    let x = x0 + cx * s; let y = y0 + cy * s
    draw.rect(P(x, y), P(x + s, y + s), fill: colof(i), stroke: 0.4pt + rgb("#333333"))
    draw.content(P(x + s / 2, y + s / 2), text(size: 5.5pt)[#ops.at(calc.rem(i * 7, ops.len()))], anchor: "center")
  }
  // 图例
  let leg = ((RED, "1 ns"), (ORG, "100 ns"), (GRN, "10,000 ns"), (CYN, "100,000 ns"), (PUR, "1,000,000 ns"))
  for (i, (col, lab)) in leg.enumerate() {
    draw.rect(P(x0 + i * 105, 440), P(x0 + i * 105 + 26, 466), fill: col, stroke: 0.6pt + K)
    draw.content(P(x0 + i * 105 + 32, 453), text(size: 7pt)[#lab], anchor: "west")
  }
})
