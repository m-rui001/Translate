// ============================================================
// 图 12.1：Admiralty Inlet 与 Sequim Bay 潮流流速日变化（m/s）
// 原图 878×487 px；两条平滑周期曲线
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.87cm, margin: 0pt)
#set text(font: font, size: 8.5pt)
#let W = 878
#let H = 487

#canvas(length: 16cm / 878, {
  rect(0, 0, W, H, fill: white)
  // 坐标：x 0→76px，24→860px；y 0→404px，2.5→60px
  let x0 = 76.0
  let x1 = 860.0
  let y0 = 404.0
  let y1 = 60.0
  let kx = (x1 - x0) / 24.0
  let ky = (y0 - y1) / 2.5
  seg(x0, y0, x1, y0, col: rgb("#8c8c8c"), w: 1pt)
  seg(x0, 30, x0, y0, col: rgb("#8c8c8c"), w: 1pt)
  // y 轴 0、1、2
  for i in range(0, 3) {
    let y = y0 - i * ky
    txt(x0 - 10, y, str(i), size: 10pt, fill: ink, anchor: "east")
  }
  rtxt(24, 230, "流速（米/秒）", size: 12pt, fill: ink)
  // x 轴 0、5、10、15、20
  for i in range(0, 5) {
    let x = x0 + i * 5 * kx
    txt(x, y0 + 22, str(i * 5), size: 10pt, fill: ink)
  }
  txt(455, 470, "小时", size: 12pt, fill: ink)

  // 平滑 helper：线性插值加密（让折线尽量平滑）
  let smooth(pts, n: 6) = {
    let out = ()
    for i in range(pts.len() - 1) {
      let (xa, ya) = pts.at(i)
      let (xb, yb) = pts.at(i + 1)
      for k in range(0, n) {
        let t = k / n
        out.push((xa + (xb - xa) * t, ya + (yb - ya) * t))
      }
    }
    out.push(pts.at(pts.len() - 1))
    out
  }
  let red = rgb("#a51d24")
  let blk = rgb("#111111")
  let adm = ((0, 1.3), (1, 1.28), (2, 0.9), (3, 0.08), (4, 0.55), (5, 1.75), (6, 2.25), (7, 2.45), (8, 2.2), (9, 1.6), (10, 0.95), (11, 0.1), (12, 0.65), (13, 1.45), (14, 1.82), (15, 1.65), (16, 1.1), (17, 0.35), (18, 0.08), (19, 0.55), (20, 0.62), (21, 0.35), (22, 0.08), (23, 0.6), (24, 1.08))
  let seq = ((0, 0.55), (1, 0.4), (2, 0.15), (3, 0.08), (4, 0.55), (5, 1.0), (6, 1.1), (7, 0.95), (8, 0.65), (9, 0.3), (10, 0.12), (11, 0.2), (12, 0.45), (13, 0.58), (14, 0.55), (15, 0.45), (16, 0.25), (17, 0.16), (18, 0.06), (19, 0.25), (20, 0.45), (21, 0.58), (22, 0.62), (23, 0.63), (24, 0.62))
  let p1 = smooth(adm.map(p => (x0 + p.at(0) * kx, y0 - p.at(1) * ky)), n: 8)
  let p2 = smooth(seq.map(p => (x0 + p.at(0) * kx, y0 - p.at(1) * ky)), n: 8)
  pline(p1, col: red, w: 4.2pt)
  pline(p2, col: blk, w: 4.2pt)

  // 图例
  txt(606, 62, "位置", size: 12.5pt, fill: ink, anchor: "west")
  seg(604, 100, 634, 100, col: red, w: 4.2pt)
  txt(644, 100, "阿德默勒尔蒂湾", size: 9.5pt, fill: ink, anchor: "west")
  seg(604, 128, 634, 128, col: blk, w: 4.2pt)
  txt(644, 128, "塞奎姆湾", size: 9.5pt, fill: ink, anchor: "west")
})
