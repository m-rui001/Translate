// 图 18.11 轴丝微管双联体的分离与重组装
#import "_kit.typ": *

#fig(1295, 704, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6072
  txt(P(645, 42), "Separation and Reconstitution of Axoneme", size: fs(52), weight: "bold")
  txt(P(645, 100), "微管二联体", size: fs(52), weight: "bold")
  // 左上：完整轴丝
  let cross(cx, cy, r) = {
    circ(P(cx, cy), r, fill: white, stroke: (paint: black, thickness: 2.5pt))
    for k in range(9) {
      let a = (k * 40) * 1deg
      let x = cx + r * 0.65 * calc.cos(a)
      let y = cy + r * 0.65 * calc.sin(a)
      circ(P(x, y), r * 0.16, fill: white, stroke: (paint: black, thickness: 2pt))
    }
    circ(P(cx - r * 0.18, cy), r * 0.12, fill: white, stroke: (paint: black, thickness: 2pt))
    circ(P(cx + r * 0.18, cy), r * 0.12, fill: white, stroke: (paint: black, thickness: 2pt))
  }
  cross(170, 230, 42)
  // 轴丝束（向右水平线）
  for k in range(16) {
    let y = 190 + k * 5.5
    seg(P(212, y), P(520, y), lw: 1.8pt, color: black)
  }
  txt(P(670, 220), "分离的轴丝", size: fs(44), weight: "bold")
  // 分叉粗箭头
  seg(P(325, 290), P(325, 330), lw: 7pt, color: black)
  poly((P(195, 380), P(320, 320), P(330, 345)), close: true, fill: black, color: black, lw: 1pt)
  poly((P(460, 380), P(330, 320), P(320, 345)), close: true, fill: black, color: black, lw: 1pt)
  txt(P(330, 370), "去污剂", size: fs(42), weight: "bold")
  // 分离的微管双联体（左侧单独的微管）
  let tube(x0, y0, x1, y1, w) = {
    // 两条平行线 + 端部
    seg(P(x0, y0), P(x1, y1), lw: 2pt, color: black)
    seg(P(x0 - 6, y0 + 12), P(x1 - 6, y1 + 12), lw: 2pt, color: black)
    oval(P(x0, y0 + 6), 6, 6, fill: white, color: black, lw: 1.5pt)
    oval(P(x1, y1 + 6), 6, 6, fill: white, color: black, lw: 1.5pt)
  }
  tube(70, 350, 195, 460, 14)
  tube(65, 435, 250, 505, 14)
  // 双联体（两根管子并排 + 锯齿状连接）
  let doublet(x0, y0, x1, y1) = {
    seg(P(x0, y0), P(x1, y1), lw: 2.5pt, color: black)
    seg(P(x0, y0 + 12), P(x1, y1 + 12), lw: 2.5pt, color: black)
    seg(P(x0 + 2, y0 + 22), P(x1 - 2, y1 + 22), lw: 2.5pt, color: black)
    seg(P(x0 + 2, y0 + 34), P(x1 - 2, y1 + 34), lw: 2.5pt, color: black)
    // 端面圆
    oval(P(x0, y0 + 6), 6, 6, fill: white, color: black, lw: 1.5pt)
    oval(P(x0 + 2, y0 + 28), 6, 6, fill: white, color: black, lw: 1.5pt)
    oval(P(x1, y1 + 6), 6, 6, fill: white, color: black, lw: 1.5pt)
    oval(P(x1 - 2, y1 + 28), 6, 6, fill: white, color: black, lw: 1.5pt)
    // 连接锯齿
    for k in range(1, 9) {
      let t = k / 9
      let x = x0 + (x1 - x0) * t
      let y = y0 + (y1 - y0) * t
      poly((P(x, y + 12), P(x + 8, y + 17), P(x, y + 22)), lw: 1.8pt, color: black)
    }
  }
  doublet(420, 350, 540, 400)
  doublet(450, 450, 550, 500)
  // 微管聚集说明
  txtl(P(890, 380), ("微管聚集体", "去污剂去除后"), size: fs(38), lh: 1.08, weight: "bold")
  // 透析弯箭头
  txt(P(620, 515), "透析", size: fs(42), weight: "bold", rot: -15deg)
  let q = ()
  for k in range(14) {
    let t = k / 14
    let x = 440 + 330 * t
    let y = 520 + 90 * t * t
    q.push(P(x, y))
  }
  poly(q, lw: 6pt, color: black)
  arrow(P(755, 600), P(785, 620), lw: 6pt, color: black, head: 22)
  // 聚集成束的双联体（右下倾斜堆叠）
  for row in range(7) {
    let x0 = 760 + row * 10
    let y0 = 470 + row * 28
    let x1 = 930 + row * 10
    let y1 = 540 + row * 28
    seg(P(x0, y0), P(x1, y1), lw: 2.5pt, color: black)
    seg(P(x0 - 14, y0 + 12), P(x1 - 14, y1 + 12), lw: 2.5pt, color: black)
    oval(P(x0, y0), 6, 6, fill: white, color: black, lw: 1.5pt)
    oval(P(x0 - 14, y0 + 12), 6, 6, fill: white, color: black, lw: 1.5pt)
    // 锯齿连接
    for k in range(1, 9) {
      let t = k / 9
      let x = x0 + (x1 - x0) * t
      let y = y0 + (y1 - y0) * t
      poly((P(x, y), P(x + 8, y + 5), P(x, y + 10)), lw: 1.8pt, color: black)
    }
  }
})
