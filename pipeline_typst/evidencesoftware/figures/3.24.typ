// 图 3.24 —— 承诺预告期与实际-承诺差（对数横轴）
// 原图：figures/3.24.png（748×748）
#import "hug13_kit.typ": *

#fig(748, 748, wcm: 10.5, (u, P) => {
  let X(v) = 130 + calc.log(v, base: 10) * 185
  let Y(v) = 640 - v * 26.5
  // 青色散点
  for i in range(70) {
    let xv = calc.pow(10, 0.02 + 1.35 * (i / 69))
    let yy = 0.3 + 4.0 * calc.abs(calc.sin(i * 2.1)) + calc.pow(calc.abs(calc.sin(i * 0.37)), 3) * 18
    if yy > 0.1 and yy < 23.2 {
      mark(u, "plus", X(xv), Y(yy), s: 7, color: cyan, w: 1.8pt)
    }
  }
  // 红色与黄色平滑曲线
  let redd = ((1,2.6),(2,3.0),(3,3.4),(4,4.2),(5,4.3),(7,4.7),(10,4.8),(15,4.1),(23,3.2))
  let yell = ((1,1.7),(2,2.8),(3,3.6),(4,2.9),(5,3.1),(7,1.9),(8,2.0),(10,3.8),(13,4.3),(15,4.6),(18,4.0),(23,3.0))
  line(u, redd.map(p => (X(p.at(0)), Y(p.at(1)))), color: red, w: 2.0pt)
  line(u, yell.map(p => (X(p.at(0)), Y(p.at(1)))), color: rgb("#e8e000"), w: 2.0pt)
  line(u, ((130, 40), (130, 640)), color: ink, w: 1.8pt)
  line(u, ((130, 640), (730, 640)), color: ink, w: 1.8pt)
  for v in (1, 2, 5, 10, 20) {
    line(u, ((X(v), 640), (X(v), 650)), color: ink, w: 1.3pt)
    txt(u, X(v), 682, str(v), size: 9.75pt)
  }
  for v in (0, 5, 10, 15, 20) {
    line(u, ((130, Y(v)), (142, Y(v))), color: ink, w: 1.3pt)
    txt(u, 118, Y(v), str(v), size: 9.75pt, anchor: "east")
  }
  txt(u, 430, 725, [承诺预告期（月）], size: 11pt)
  txt(u, 48, 335, [实际与承诺差（月）], size: 8.5pt, rot: -90deg)
})
