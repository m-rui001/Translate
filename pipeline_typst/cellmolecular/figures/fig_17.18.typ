// 图 17.18 分泌蛋白的无细胞翻译实验（Blobel 信号肽实验）
#import "_kit.typ": *

#fig(1286, 895, (u, P) => {
  let fs(n) = fpt(n, u)
  let red = rgb(235, 20, 20)
  txtl(P(643, 18), (
    "分泌性蛋白质的无细胞翻译",
    "分泌性蛋白质合成存在差异的证据",
    "蛋白质合成",
  ), size: fs(42), lh: 1.08, weight: "bold")
  // 培养皿（左上）：细胞层
  oval(P(190, 120), 110, 45, fill: white, color: black, lw: 1.5pt)
  rect(P(180, 88), P(200, 100), fill: white, color: black, lw: 1pt)
  // 皿内细胞（小灰色圆）
  for k in range(45) {
    let x = 100 + calc.rem(k * 23.3, 180.0)
    let y = 105 + calc.rem(k * 17.7, 45.0)
    circ(P(x, y), 7, fill: rgb(210, 210, 210), stroke: (paint: rgb(90, 90, 90), thickness: 0.8pt))
  }
  txtl(P(190, 185), (
    "小鼠骨髓瘤",
    "（癌）细胞产生",
    "仅IgG轻链",
    "多肽",
  ), size: fs(28), lh: 1.06, weight: "bold")
  // 箭头 → 培养液
  arrow(P(360, 118), P(560, 118), lw: 2pt, color: black, head: 12)
  txt(P(430, 95), "³H-氨基酸，", size: fs(28), weight: "bold", fill: red)
  txt(P(465, 145), "时间", size: fs(28), weight: "bold")
  // 离心管（热培养基）
  let tube(x, y, h) = {
    rect(P(x - 28, y), P(x + 28, y + 30), fill: white, color: black, lw: 1.5pt)
    let q = ()
    for k in range(0, 19) {
      let a = k * 10deg
      q.push(P(x + 28 * calc.cos(a), y + h - 28 + 28 * calc.sin(a)))
    }
    q.push(P(x + 28, y + 30)); q.push(P(x - 28, y + 30))
    draw.line(..q, close: true, fill: rgb(200, 200, 200), color: black, lw: 1.5pt)
    rect(P(x - 28, y + 30), P(x + 28, y + h - 28), fill: rgb(200, 200, 200), color: rgb(200, 200, 200), lw: 0.1pt)
    seg(P(x - 28, y + 30), P(x - 28, y + h - 28), lw: 1.5pt, color: black)
    seg(P(x + 28, y + 30), P(x + 28, y + h - 28), lw: 1.5pt, color: black)
  }
  tube(640, 100, 170)
  txtl(P(565, 290), ("“热”培养物", "培养基"), size: fs(29), lh: 1.06, weight: "bold", fill: red)
  // 箭头 → 纯化的放射性 IgG
  arrow(P(700, 120), P(810, 120), lw: 2pt, color: black, head: 12)
  txtl(P(755, 85), ("蛋白质", "纯化"), size: fs(27), lh: 1.02, weight: "bold")
  tube(900, 90, 130)
  txtl(P(930, 260), ("放射性IgG", "轻链", "多肽"), size: fs(29), lh: 1.06, weight: "bold", fill: red)
  // 大弧线从右管到凝胶（横向长曲线）
  bez((P(945, 95), P(1040, 80), P(1080, 140), P(1080, 230)), lw: 2.5pt, color: black)
  bez((P(1080, 230), P(1080, 300), P(900, 310), P(690, 320)), lw: 2.5pt, color: black)
  arrow(P(700, 320), P(680, 320), lw: 2.5pt, color: black, head: 12)
  // ---- 左下：RNA 提取 ----
  // 柱/注射器状管
  rect(P(130, 350), P(195, 470), fill: rgb(210, 210, 210), color: black, lw: 1.5pt)
  rect(P(145, 330), P(180, 350), fill: white, color: black, lw: 1.5pt)
  poly((P(130, 450), P(150, 495), P(180, 495), P(195, 450)), close: true, fill: rgb(200, 200, 200), color: black, lw: 1.5pt)
  txtl(P(300, 395), ("RNA", "提取"), size: fs(28), lh: 1.05, weight: "bold")
  seg(P(240, 390), P(210, 400), lw: 2pt, color: black)
  arrow(P(300, 350), P(300, 480), lw: 2.5pt, color: black, head: 12)
  // 下方试管（无细胞翻译）
  tube(320, 495, 140)
  txt(P(355, 520), "³H-氨基酸，", size: fs(27), weight: "bold", fill: red, rot: 20deg)
  txtl(P(420, 535), ("无细胞", "翻译"), size: fs(28), lh: 1.05, weight: "bold", rot: 20deg)
  // 斜向粗箭头到产物管
  arrow(P(370, 520), P(520, 600), lw: 2.5pt, color: black, head: 12)
  tube(550, 590, 140)
  txtl(P(480, 720), ("放射性IgG", "轻链，其他", "蛋白质"), size: fs(28), lh: 1.05, weight: "bold", fill: red)
  // 分子量标记管
  tube(420, 360, 120)
  txtl(P(470, 350), ("分子", "大小（MW）", "标记"), size: fs(27), lh: 1.04, weight: "bold")
  // ---- 凝胶 ----
  rect(P(585, 430), P(790, 670), fill: rgb(240, 240, 240), color: black, lw: 1.5pt)
  // 加样孔
  for x in (630, 700, 760) {
    rect(P(x - 18, 432), P(x + 18, 448), fill: rgb(230, 230, 230), color: black, lw: 1pt)
  }
  txt(P(480, 490), "电泳，染色", size: fs(28), weight: "bold")
  txt(P(480, 520), "凝胶：", size: fs(28), weight: "bold")
  // 分子量 marker 条带（蓝/黑）
  let marks = ((490, 35, 2), (510, 30, 2), (528, 28, 2), (546, 32, 2), (563, 28, 2), (583, 26, 2), (602, 24, 2))
  for (y, w, n) in marks {
    for j in range(n) {
      rect(P(605, y + j * 5), P(605 + w + j * 4, y + j * 5 + 4), fill: rgb(20, 20, 120), color: rgb(20, 20, 120), lw: 0.1pt)
    }
  }
  // 样品道条带（630, 700, 760）
  for (x, y, w) in ((630, 545, 22), (700, 480, 20), (760, 490, 22)) {
    rect(P(x - w / 2, y), P(x + w / 2, y + 6), fill: rgb(20, 20, 120), color: rgb(20, 20, 120), lw: 0.1pt)
  }
  txtl(P(612, 650), ("大小（MW）", "分离"), size: fs(26), lh: 1.05, weight: "bold")
  // 从产物管到凝胶箭头
  bez((P(575, 590), P(545, 510), P(555, 445), P(585, 445)), lw: 2.5pt, color: black)
  arrow(P(580, 442), P(592, 445), lw: 2.5pt, color: black, head: 10)
  // 从 marker 管到凝胶
  arrow(P(500, 450), P(580, 460), lw: 2.5pt, color: black, head: 10)
  // 暴露/显影虚线箭头
  let dl = ()
  for k in range(16) {
    let x = 790 + k * 11
    seg(P(x, 545), P(x + 6, 545), lw: 3pt, color: black)
  }
  arrow(P(950, 545), P(1085, 545), lw: 2.5pt, color: black, head: 12)
  txt(P(840, 515), "暴露，", size: fs(28), weight: "bold")
  txt(P(930, 575), "显影", size: fs(28), weight: "bold")
  // 右侧自显影
  txt(P(1130, 385), "放射自显影", size: fs(28), weight: "bold")
  rect(P(1095, 405), P(1225, 650), fill: rgb(170, 170, 170), color: rgb(80, 80, 80), lw: 1.5pt)
  rect(P(1180, 480), P(1200, 490), fill: black, color: black, lw: 0.1pt)
  rect(P(1160, 530), P(1185, 542), fill: black, color: black, lw: 0.1pt)
  // 底部：纯化产物管
  tube(900, 640, 140)
  bez((P(565, 690), P(650, 710), P(780, 715), P(860, 680)), lw: 2.5pt, color: black)
  arrow(P(870, 675), P(885, 660), lw: 2.5pt, color: black, head: 12)
  txtl(P(720, 745), ("蛋白质", "纯化"), size: fs(28), lh: 1.05, weight: "bold")
  txtl(P(990, 690), ("放射性", "IgG轻链", "链"), size: fs(28), lh: 1.05, weight: "bold", fill: red)
})
