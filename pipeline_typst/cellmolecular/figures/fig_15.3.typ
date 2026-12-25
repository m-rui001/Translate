// 图 15.3 cDNA 第一链合成（逆转录酶 + oligo d(T) 引物）
#import "_kit.typ": *

#fig(1243, 591, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6119
  let pur = rgb(120, 40, 180)
  txtl(P(600, 18), ("cDNA合成；", "第一链"), size: fs(54), lh: 1.1, weight: "bold")
  // 上：mRNA 链
  txt(P(55, 235), "5′", size: fs(34), weight: "bold")
  txt(P(100, 220), "mRNA", size: fs(40), weight: "bold", anchor: "left")
  seg(P(70, 250), P(860, 250), lw: 3pt, color: black)
  // poly(A) 尾部
  txt(P(870, 240), "AAAAAAAAAAAAAAA–3′", size: fs(34), weight: "bold", anchor: "left")
  // 碱基配对短线
  for i in range(15) {
    let x = 880 + i * 26
    seg(P(x, 265), P(x, 300), lw: 2pt, color: black)
  }
  // oligo d(T) 引物（紫色）
  txt(P(870, 320), "3–TTTTTTTTTTTTTTT–5′", size: fs(34), weight: "bold", fill: pur, anchor: "left")
  txt(P(980, 370), "寡聚d(T)", size: fs(40), weight: "bold", fill: pur)
  // 逆转录酶 + dNTPs 说明
  txtl(P(220, 360), ("逆转录酶，", "deoxy-NTPs"), size: fs(44), lh: 1.15, weight: "bold")
  // 粗箭头
  seg(P(780, 350), P(780, 490), lw: 5pt, color: black)
  poly((P(780, 520), P(758, 480), P(802, 480)), close: true, fill: black, color: black, lw: 0.5pt)
  // 下：mRNA + cDNA 双链
  txt(P(55, 530), "5′", size: fs(34), weight: "bold")
  txt(P(95, 515), "mRNA", size: fs(40), weight: "bold", anchor: "left")
  seg(P(70, 545), P(860, 545), lw: 3pt, color: black)
  txt(P(870, 535), "AAAAAAAAAAAAAAA–3′", size: fs(34), weight: "bold", anchor: "left")
  // 碱基配对短线
  for i in range(15) {
    let x = 880 + i * 26
    seg(P(x, 560), P(x, 595), lw: 2pt, color: black)
  }
  // 下方 cDNA 链（紫色）
  txt(P(30, 600), "3′", size: fs(34), weight: "bold")
  seg(P(65, 625), P(1190, 625), lw: 3pt, color: pur)
  txt(P(870, 620), "TTTTTTTTTTTTTTT–5′", size: fs(34), weight: "bold", fill: pur, anchor: "left")
  txt(P(450, 650), "cDNA", size: fs(40), weight: "bold", fill: pur)
  txt(P(980, 665), "寡聚d(T)", size: fs(40), weight: "bold", fill: pur)
})
