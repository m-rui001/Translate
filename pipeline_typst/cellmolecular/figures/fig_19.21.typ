// 图 19.21 p53 与 Chk2 使细胞周期阻滞在检验点
#import "_kit.typ": *

#fig(1280, 931, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7414
  let grn = rgb(30, 140, 40)
  let blue = rgb(20, 60, 200)
  let red = rgb(220, 20, 20)
  txtl(P(640, 18), (
    "P53 和 Chk2 通过",
    "细胞周期的检查点",
  ), size: fs(52), lh: 1.05, weight: "bold")
  // 第 1 步
  txtl(P(210, 150), ("非活性 ATM", "激酶"), size: fs(40), lh: 1.02, weight: "bold")
  arrow(P(330, 180), P(540, 180), lw: 4pt, color: black, head: 16)
  txt(P(425, 152), "1", size: fs(40), weight: "bold", fill: blue)
  txt(P(420, 218), "压力（缺氧、DNA 损伤……）", size: fs(38), weight: "bold", anchor: "left")
  txt(P(575, 180), "活性 ATM 激酶", size: fs(40), weight: "bold", fill: grn, anchor: "left")
  // 第 2 步向下
  arrow(P(740, 228), P(740, 272), lw: 4pt, color: black, head: 16)
  txt(P(756, 250), "2", size: fs(40), weight: "bold", fill: blue)
  // 左：inactive complex → active p53（放中间），右侧 inactive Mdm2
  txt(P(40, 290), "失活的 p53-Mdm2", size: fs(32), weight: "bold", anchor: "left")
  arrow(P(290, 300), P(410, 300), lw: 4pt, color: black, head: 16)
  txtl(P(610, 280), ("活性基因调控", "p53"), size: fs(32), lh: 1.05, weight: "bold", fill: grn)
  arrow(P(770, 320), P(880, 320), lw: 4pt, color: black, head: 16)
  txt(P(905, 335), "不活动的 Mdm2", size: fs(32), weight: "bold", anchor: "left")
  // inactive Chk2 → P-Chk2
  txt(P(40, 395), "不活跃的Chk2", size: fs(32), weight: "bold", anchor: "left")
  arrow(P(265, 400), P(450, 400), lw: 4pt, color: black, head: 16)
  txt(P(475, 400), "P-Chk2（活性激酶）", size: fs(32), weight: "bold", fill: red, anchor: "left")
  // 3: cyclins（左）
  txt(P(190, 480), "细胞周期蛋白", size: fs(38), weight: "bold")
  txt(P(330, 480), "3", size: fs(40), weight: "bold", fill: blue)
  arrow(P(240, 510), P(240, 570), lw: 4pt, color: black, head: 16)
  txtl(P(175, 600), ("细胞周期蛋白失活", "并且不可用", "用于 cdk 结合"), size: fs(38), lh: 1.05, weight: "bold")
  // 4: p53 up-regulates genes（右）
  arrow(P(850, 350), P(850, 450), lw: 4pt, color: black, head: 16)
  txt(P(700, 490), "上调许多基因", size: fs(38), weight: "bold")
  seg(P(560, 520), P(1180, 520), lw: 3pt, color: black)
  for k in range(14) {
    let x = 570 + k * 44
    seg(P(x, 520), P(x, 538), lw: 3pt, color: black)
  }
  txt(P(880, 460), "4", size: fs(40), weight: "bold", fill: blue)
  arrow(P(850, 548), P(850, 580), lw: 4pt, color: black, head: 16)
  txtl(P(660, 590), ("基因的激活", "细胞修复、p21..."), size: fs(34), lh: 1.05, weight: "bold")
  // p21 → cdk-p21
  txt(P(1140, 600), "p21", size: fs(40), weight: "bold", fill: grn)
  arrow(P(1120, 625), P(900, 675), lw: 4pt, color: black, head: 16)
  txt(P(760, 705), "cdk-p21（非活动 cdk）", size: fs(34), weight: "bold")
  txt(P(895, 615), "5", size: fs(40), weight: "bold", fill: blue)
  // 结论
  txt(P(640, 790), "没有活性的细胞周期蛋白-cdk 形成，", size: fs(44), weight: "bold")
  txt(P(640, 850), "细胞循环停止", size: fs(44), weight: "bold")
})
