// 图 8.10 国家变量的二维嵌入
// 手写 CeTZ 矢量图；画布 679×654。
#import "/fig_kit.typ": *

#fig(679, 654, (u, p) => {
  let f = n => fpt(n, u)
  let box(p, x0, y0, x1, y1, txts, fill: white, stroke: 1.2pt + blk, sz: 18) = {
    boxr(p, x0, y0, x1, y1, fill: fill, stroke: stroke)
    for (k, s) in txts.enumerate() {
      txt(p, (x0 + x1) / 2, (y0 + y1) / 2 + (k - (txts.len() - 1) / 2) * 22, s, size: f(sz))
    }
  }
  let arr(p, a, b, color: blk, lw: 1.4pt) = {
    draw.line(p(a.at(0), a.at(1)), p(b.at(0), b.at(1)), stroke: (paint: color, thickness: lw), mark: (end: "stealth", fill: color, scale: 0.65))
  }
  boxr(p, 77, 42, 675, 577, stroke: 0.7pt + blk)
  txt(p, 376, 18, [国家的二维嵌入], size: f(28), anchor: "center", fill: blk, weight: "bold")
  txt(p, 376, 625, [维度 1], size: f(26), anchor: "center")
  txt(p, 33, 309.5, [维度 2], size: f(26), rot: -90deg)
  seg(p, (77, 577), (77, 585), lw: 0.7pt)
  txt(p, 77, 597, [-0.6], size: f(22))
  seg(p, (170, 577), (170, 585), lw: 0.7pt)
  txt(p, 170, 597, [-0.4], size: f(22))
  seg(p, (260, 577), (260, 585), lw: 0.7pt)
  txt(p, 260, 597, [-0.2], size: f(22))
  seg(p, (355, 577), (355, 585), lw: 0.7pt)
  txt(p, 355, 597, [0.0], size: f(22))
  seg(p, (450, 577), (450, 585), lw: 0.7pt)
  txt(p, 450, 597, [0.2], size: f(22))
  seg(p, (540, 577), (540, 585), lw: 0.7pt)
  txt(p, 540, 597, [0.4], size: f(22))
  seg(p, (69, 100), (77, 100), lw: 0.7pt)
  txt(p, 53, 100, [0.4], size: f(22), rot: -90deg)
  seg(p, (69, 175), (77, 175), lw: 0.7pt)
  txt(p, 53, 175, [0.2], size: f(22), rot: -90deg)
  seg(p, (69, 255), (77, 255), lw: 0.7pt)
  txt(p, 53, 255, [0.0], size: f(22), rot: -90deg)
  seg(p, (69, 330), (77, 330), lw: 0.7pt)
  txt(p, 53, 330, [-0.2], size: f(22), rot: -90deg)
  seg(p, (69, 405), (77, 405), lw: 0.7pt)
  txt(p, 53, 405, [-0.4], size: f(22), rot: -90deg)
  seg(p, (69, 480), (77, 480), lw: 0.7pt)
  txt(p, 53, 480, [-0.6], size: f(22), rot: -90deg)
  txt(p, 610, 82, [NL], size: f(28), fill: rgb(30, 60, 180), weight: "bold")
  txt(p, 500, 180, [BE], size: f(28), fill: rgb(240, 170, 30), weight: "bold")
  txt(p, 335, 235, [AUT], size: f(28), fill: rgb(214, 39, 40), weight: "bold")
  txt(p, 420, 255, [CH], size: f(28), fill: rgb(120, 190, 60), weight: "bold")
  txt(p, 480, 300, [POR], size: f(28), fill: rgb(160, 60, 180), weight: "bold")
  txt(p, 440, 335, [FRA], size: f(28), fill: rgb(80, 200, 190), weight: "bold")
  txt(p, 80, 440, [ITA], size: f(28), fill: rgb(80, 140, 220), weight: "bold")
  txt(p, 150, 495, [ESP], size: f(28), fill: rgb(120, 200, 80), weight: "bold")
  boxr(p, 575, 340, 675, 577, stroke: 1.0pt + blk, fill: white)
  let names = ("AUT","BE","CH","ESP","FRA","ITA","NL","POR")
  let cols = (rgb(214, 39, 40), rgb(240, 170, 30), rgb(120, 190, 60), rgb(120, 200, 80), rgb(80, 200, 190), rgb(80, 140, 220), rgb(30, 60, 180), rgb(160, 60, 180))
  for (i, nm) in names.enumerate() {
    seg(p, (588, 360 + i * 27), (612, 360 + i * 27), lw: 1.4pt, color: cols.at(i))
    txt(p, 620, 360 + i * 27, nm, size: f(20), anchor: "west")
  }

})
