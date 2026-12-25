// 图 15.27 PCR 循环（模板变性、引物退火、延伸）
#import "_kit.typ": *

#fig(1192, 1036, (u, P) => {
  let fs(n) = fpt(n, u) * 0.8745
  txt(P(600, 42), "PCR循环", size: fs(52), weight: "bold")
  // ---- 1. 初始模板 DNA（两条蓝线） ----
  txt(P(1040, 112), "模板DNA", size: fs(36), weight: "bold", fill: rgb(0, 0, 220))
  let blue = rgb(0, 20, 220)
  let mag = rgb(220, 20, 200)
  let red = rgb(230, 20, 20)
  let green = rgb(0, 160, 40)
  let teal = rgb(20, 120, 150)
  // 初始模板
  seg(P(0, 148), P(1192, 148), lw: 2.5pt, color: blue)
  seg(P(0, 180), P(1192, 180), lw: 2.5pt, color: blue)
  // 第一段说明
  txt(P(30, 205), "“相对引物”，", size: fs(30), weight: "bold", fill: red, anchor: "left")
  txt(P(500, 205), "Taq", size: fs(30), weight: "bold", anchor: "left")
  txt(P(30, 238), "DNA聚合酶，", size: fs(30), weight: "bold", anchor: "left")
  txt(P(420, 238), "dNTPs", size: fs(30), weight: "bold", fill: green, anchor: "left")
  // 弯曲箭头
  bez((P(510, 190), P(548, 190), P(560, 220), P(568, 258)), lw: 2.5pt, color: black)
  arrow(P(560, 235), P(568, 260), lw: 2.5pt, color: black, head: 12)
  // 说明文字
  txt(P(600, 200), "加热至 100°C 使其变性，然后冷却", size: fs(30), weight: "bold", anchor: "left")
  txt(P(600, 236), "至45°C以", size: fs(30), weight: "bold", anchor: "left")
  txt(P(760, 236), "退火", size: fs(30), weight: "bold", anchor: "left", font: ("Times New Roman", "Noto Serif SC"))
  txt(P(870, 236), "引物", size: fs(30), weight: "bold", anchor: "left")
  // ---- 2. 变性/退火后（两段蓝线分开，引物结合） ----
  // 上链（伸向右端的红色引物）
  txt(P(900, 292), "5′", size: fs(27), weight: "bold")
  seg(P(870, 300), P(950, 300), lw: 2.5pt, color: blue)
  // 红色引物 + 短线表示新链
  seg(P(810, 278), P(950, 278), lw: 3pt, color: red)
  for i in range(10) {
    let x = 820 + i * 13
    seg(P(x, 278), P(x, 292), lw: 1pt, color: black)
  }
  // 下链
  seg(P(0, 330), P(950, 330), lw: 2.5pt, color: blue)
  txt(P(235, 318), "5′", size: fs(27), weight: "bold")
  seg(P(245, 340), P(335, 340), lw: 2.5pt, color: blue)
  for i in range(7) {
    let x = 250 + i * 13
    seg(P(x, 340), P(x, 355), lw: 1pt, color: black)
  }
  // ---- 延伸说明 ----
  arrow(P(568, 378), P(568, 450), lw: 3pt, color: black, head: 14)
  txt(P(600, 398), "加热至 68–72°C（Taq 酶最佳温度）", size: fs(30), weight: "bold", anchor: "left")
  txt(P(600, 434), "to", size: fs(30), weight: "bold", anchor: "left")
  txt(P(650, 434), "开始DNA合成", size: fs(30), weight: "bold", anchor: "left", font: ("Times New Roman", "Noto Serif SC"))
  // ---- 3. 第一轮延伸后 ----
  seg(P(0, 488), P(1192, 488), lw: 2.5pt, color: blue)
  seg(P(0, 520), P(1192, 520), lw: 2.5pt, color: mag)
  // 上链引物 + 新合成（蓝→红？此处上链红引物已延伸成蓝）
  txt(P(900, 470), "5′", size: fs(27), weight: "bold")
  seg(P(810, 478), P(950, 478), lw: 3pt, color: red)
  for i in range(10) { seg(P(820 + i * 13, 478), P(820 + i * 13, 490), lw: 1pt, color: black) }
  // 下链引物
  txt(P(235, 496), "5′", size: fs(27), weight: "bold")
  seg(P(245, 508), P(335, 508), lw: 2.5pt, color: blue)
  for i in range(7) { seg(P(250 + i * 13, 508), P(250 + i * 13, 522), lw: 1pt, color: black) }
  txt(P(240, 545), "5′", size: fs(27), weight: "bold")
  seg(P(250, 558), P(340, 558), lw: 2.5pt, color: teal)
  for i in range(7) { seg(P(255 + i * 13, 558), P(255 + i * 13, 570), lw: 1pt, color: black) }
  // ---- 第一轮结束说明 ----
  txt(P(30, 590), "第 1 个 PCR 循环结束", size: fs(38), weight: "bold", anchor: "left")
  arrow(P(568, 588), P(568, 650), lw: 3pt, color: black, head: 14)
  txt(P(605, 610), "重复温度变化循环", size: fs(30), weight: "bold", anchor: "left", font: ("Times New Roman", "Noto Serif SC"))
  // ---- 4. 第二轮后（多条链） ----
  let rows = (
    (665, "放大倍数", 0, 950, red),
    (705, "放大倍数", 0, 950, red),
    (745, "blue", 250, 950, green),
    (785, "放大倍数", 0, 950, red),
    (825, "blue", 250, 950, green),
    (870, "blue", 250, 950, green),
    (915, "放大倍数", 0, 950, red),
  )
  // 简化：按原图逐行画
  // 行1 磁链 + 红引物（5'右）
  seg(P(0, 665), P(890, 665), lw: 2.5pt, color: mag)
  txt(P(900, 655), "5′", size: fs(27), weight: "bold")
  seg(P(835, 665), P(950, 665), lw: 3pt, color: red)
  // 行2 蓝链 + 红引物 + 绿色延伸（向右，星号）
  txt(P(235, 690), "5′", size: fs(27), weight: "bold")
  seg(P(250, 705), P(950, 705), lw: 2.5pt, color: blue)
  seg(P(835, 705), P(950, 705), lw: 3pt, color: red)
  txt(P(965, 705), "*", size: fs(40), weight: "bold", fill: green)
  seg(P(0, 735), P(950, 735), lw: 2.5pt, color: mag)
  // 行3 蓝链（左）+ 磁链延伸
  txt(P(235, 760), "5′", size: fs(27), weight: "bold")
  seg(P(250, 775), P(400, 775), lw: 2.5pt, color: teal)
  seg(P(400, 775), P(950, 775), lw: 2.5pt, color: mag)
  seg(P(0, 815), P(950, 815), lw: 2.5pt, color: blue)
  // 行4 绿色新链（星号）+ 红色引物
  txt(P(235, 830), "*", size: fs(40), weight: "bold", fill: green)
  txt(P(900, 835), "5′", size: fs(27), weight: "bold")
  seg(P(250, 850), P(835, 850), lw: 2.5pt, color: green)
  seg(P(835, 850), P(950, 850), lw: 3pt, color: red)
  seg(P(250, 885), P(950, 885), lw: 2.5pt, color: mag)
  // 底部文字
  txt(P(30, 930), "第2个PCR循环结束", size: fs(38), weight: "bold", anchor: "left")
  txt(P(95, 985), "*", size: fs(44), weight: "bold", fill: green, anchor: "left")
  txt(P(140, 990), "这些链在每个后续循环中都加倍。", size: fs(32), weight: "bold", anchor: "left")
})
