// 图 15.5 限制性内切酶与粘性末端
#import "_kit.typ": *

#fig(1010, 420, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5234
  let dk = rgb(10, 20, 120)
  txt(P(505, 28), "限制性核酸内切酶", size: fs(52), weight: "bold")
  txt(P(505, 88), "在细菌中进化而来，用于抵御侵入的噬菌体", size: fs(38), weight: "bold")
  // 上：完整 dsDNA 蓝线
  txt(P(65, 180), "dsDNA", size: fs(34), weight: "bold", anchor: "left")
  seg(P(130, 165), P(905, 165), lw: 4pt, color: dk)
  seg(P(130, 210), P(905, 210), lw: 4pt, color: dk)
  // 特异序列框（中心虚线竖线）
  for i in range(6) {
    let x = 440 + i * 30
    let q = ()
    for k in range(3) {
      let y0 = 167 + k * 15
      seg(P(x, y0), P(x, y0 + 9), lw: 2.5pt, color: black)
    }
  }
  txt(P(620, 180), "特异性4-8个碱基序列", size: fs(34), weight: "bold", anchor: "left")
  // 向下箭头与说明
  arrow(P(478, 230), P(478, 300), lw: 4pt, color: black, head: 14)
  txtl(P(590, 240), ("限制性核酸内切酶", "消化"), size: fs(36), lh: 1.05, weight: "bold")
  // 下：切开后的粘性末端
  seg(P(55, 305), P(480, 305), lw: 4pt, color: dk)
  seg(P(535, 305), P(950, 305), lw: 4pt, color: dk)
  seg(P(55, 352), P(420, 352), lw: 4pt, color: dk)
  seg(P(485, 352), P(950, 352), lw: 4pt, color: dk)
  // 交错配对短线
  for i in range(5) {
    let x = 372 + i * 25
    seg(P(x, 305), P(x, 328), lw: 2.5pt, color: dk)
  }
  for i in range(4) {
    let x = 382 + i * 25
    seg(P(x, 352), P(x, 328), lw: 2.5pt, color: dk)
  }
  for i in range(4) {
    let x = 498 + i * 25
    seg(P(x, 305), P(x, 328), lw: 2.5pt, color: dk)
  }
  for i in range(5) {
    let x = 508 + i * 25
    seg(P(x, 352), P(x, 328), lw: 2.5pt, color: dk)
  }
  txt(P(505, 400), "互补（“粘性”）末端", size: fs(42), weight: "bold")
})
