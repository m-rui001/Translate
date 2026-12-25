// ============================================================
// 图 16.13：负荷持续曲线与电价持续曲线（含 100 GW 光伏与储能影响）
// 原图 873×483 px；上下两幅：GW 与 $/MWh，横轴 0–8760 小时
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.85cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 1010
#let H = 483

#canvas(length: 16cm / W, {
  rect(0, 0, W, H, fill: white)
  let nv = rgb("#1f3864")
  let pur = rgb("#5b2d8e")
  let lb = rgb("#8fd3f4")
  let x0 = 60.0
  let x1 = 752.0
  let X(h) = x0 + h * (x1 - x0) / 8760.0

  // ---------- 上图：负荷持续曲线 ----------
  let yt0 = 270.0   // -40 GW
  let yt1 = 14.0    // 100 GW
  let ky = (yt0 - yt1) / 140.0
  let Y(v) = yt0 - (v + 40) * ky
  for v in (-40, -20, 0, 20, 40, 60, 80, 100) {
    let y = Y(v)
    seg(x0, y, x1, y, col: rgb("#e3e3e3"), w: 0.5pt)
    txt(x0 - 8, y, if v == 0 { "-" } else { str(v) }, size: 7.5pt, fill: ink, anchor: "east")
  }
  rtxt(22, 80, "吉瓦", size: 8.5pt, fill: ink)
  seg(x0, Y(-40), x1, Y(-40), col: rgb("#bfbfbf"), w: 0.7pt)
  for h in (0, 1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 8760) {
    txt(X(h), Y(-40) + 12, str(h), size: 7.2pt, fill: ink)
  }
  txt(x1 + 54, Y(-40) + 12, "小时", size: 7.2pt, fill: ink)
  // 负荷曲线
  let load = ((0, 88), (100, 74), (500, 68), (1000, 64), (2000, 58), (3000, 54), (4000, 51), (5000, 48), (6000, 45), (7000, 42), (8000, 38), (8760, 35))
  pline(load.map(p => (X(p.at(0)), Y(p.at(1)))), col: nv, w: 2.4pt)
  let res_full = ((0, 78), (300, 72), (1000, 65), (2000, 56), (3000, 46), (4000, 42), (5000, 38), (6000, 31), (7000, 21), (8000, 13), (8760, 6))
  pline(res_full.map(p => (X(p.at(0)), Y(p.at(1)))), col: pur, w: 2.4pt)
  let res_100 = ((0, 80), (300, 73), (1000, 66), (2000, 57), (3000, 47), (4000, 48), (5000, 38), (6000, 32), (7000, 23), (8000, 16), (8500, 8), (8760, -35))
  pline(res_100.map(p => (X(p.at(0)), Y(p.at(1)))), col: lb, w: 2.4pt)
  // 右侧标注
  txt(766, Y(66), "负荷持续曲线", size: 6.8pt, fill: nv, weight: "bold", anchor: "west")
  txt(766, Y(38), "剩余负荷（100吉瓦）", size: 6.8pt, fill: pur, weight: "bold", anchor: "west")
  txt(766, Y(20), "光伏+储能", size: 6.8pt, fill: pur, weight: "bold", anchor: "west")
  txt(766, Y(-8), "剩余负荷（含100吉瓦光伏）", size: 6.8pt, fill: lb, weight: "bold", anchor: "west")
  // 箭头：曲线上移（储能）与下移（光伏）
  arrow(X(4500), Y(42), X(4500), Y(52), col: rgb("#9dc3e6"), w: 5pt, markscale: 0.6)
  arrow(X(7300), Y(18), X(7300), Y(28), col: rgb("#9dc3e6"), w: 5pt, markscale: 0.6)

  // ---------- 下图：电价持续曲线 ----------
  let yb0 = 438.0
  let yb1 = 292.0
  let kp = (yb0 - yb1) / 90.0
  let YP(v) = yb0 - v * kp
  for v in (0, 20, 40, 60, 80) {
    let y = YP(v)
    seg(x0, y, x1, y, col: rgb("#e3e3e3"), w: 0.5pt)
    txt(x0 - 8, y, if v == 0 { "-" } else { str(v) }, size: 7.5pt, fill: ink, anchor: "east")
  }
  rtxt(22, 362, "美元/兆瓦时", size: 8.5pt, fill: ink)
  seg(x0, yb0, x1, yb0, col: rgb("#bfbfbf"), w: 0.7pt)
  for h in (1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 8760) {
    txt(X(h), yb0 + 12, str(h), size: 7.2pt, fill: ink)
  }
  txt(x1 + 54, yb0 + 12, "小时", size: 7.2pt, fill: ink)
  // 阶梯电价曲线：用水平段+竖直段绘制
  let step(pts, col) = {
    let p = ()
    for i in range(pts.len() - 1) {
      let (ha, va) = pts.at(i)
      let (hb, vb) = pts.at(i + 1)
      p.push((X(ha), YP(va)))
      p.push((X(hb), YP(va)))
      p.push((X(hb), YP(vb)))
    }
    pline(p, col: col, w: 2.2pt)
  }
  step(((0, 82), (300, 74), (300, 66), (750, 66), (750, 52), (1100, 52), (1100, 50), (1500, 50), (1500, 47), (2100, 47), (2100, 44), (2700, 44), (2700, 42), (3500, 42), (3500, 40), (4700, 40), (4700, 34), (5700, 34), (5700, 30), (6400, 30), (6400, 28), (8300, 28), (8300, 26), (8760, 26)), nv)
  step(((0, 80), (300, 74), (300, 64), (750, 64), (750, 51), (1100, 51), (1100, 49), (1600, 49), (1600, 46), (2400, 46), (2400, 43), (3000, 43), (3000, 41), (4000, 41), (4000, 38), (5700, 38), (5700, 29), (6200, 29), (6200, 26), (6600, 26), (6600, 24), (7800, 24), (7800, 22), (8600, 22), (8600, 12), (8760, 12)), pur)
  step(((0, 80), (300, 74), (300, 64), (750, 64), (750, 51), (1100, 51), (1100, 49), (1600, 49), (1600, 46), (2400, 46), (2400, 43), (3000, 43), (3000, 41), (4000, 41), (4000, 38), (5700, 38), (5700, 29), (6200, 29), (6200, 26), (6400, 26), (6400, 13), (8000, 13), (8000, 0), (8760, 0)), lb)
  txt(766, YP(56), "价格持续曲线", size: 6.8pt, fill: nv, weight: "bold", anchor: "west")
  txt(766, YP(36), "含100吉瓦光伏", size: 6.8pt, fill: pur, weight: "bold", anchor: "west")
  txt(766, YP(24), "含储能", size: 6.8pt, fill: pur, weight: "bold", anchor: "west")
  txt(766, YP(12), "含100吉瓦光伏+储能", size: 6.8pt, fill: lb, weight: "bold", anchor: "west")
})
