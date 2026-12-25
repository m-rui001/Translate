// ============================================================
//  ch3_fig3_8 —— 图 3.8 瘢痕位置与体积分布及冠脉供血区表格
//  原图尺寸 1613×414 px。左：散点图（x = 主要 AHA 节段编号 1–17，
//  y = 瘢痕体积 0–40 ml，黄色 0 / 蓝色 1 两组）；右：表（动脉供血区
//  LAD / RCA / LCX 与 AHA 节段、病例数、再进入比例）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1613
#let H = 414
#let u = 15.5cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let c0 = rgb("#f2d24a")   // 组 0：黄
#let c1 = rgb("#3a3ac8")   // 组 1：蓝

// 散点数据：每项 (节段, 体积, 组别)
#let pts = (
  (1, 2, 0), (1, 18, 1),
  (2, 0, 0), (2, 4, 0), (2, 9, 0), (2, 11, 1), (2, 13, 1), (2, 15, 1), (2, 16, 1), (2, 17, 1), (2, 21, 1),
  (3, 0.5, 0), (3, 3, 0), (3, 8, 0), (3, 8.5, 1),
  (4, 3, 0), (4, 4, 0), (4, 4.5, 1), (4, 8, 1), (4, 11, 1),
  (5, 3.5, 0), (5, 5.5, 0), (5, 6.5, 0), (5, 7, 1), (5, 9, 1), (5, 12, 1), (5, 13, 1), (5, 14, 1), (5, 15, 1),
  (6, 7, 0), (6, 9, 0), (6, 12, 0), (6, 14, 0), (6, 24, 1), (6, 25, 1), (6, 30, 1), (6, 34, 1), (6, 36, 1), (6, 43, 1),
  (7, 6, 0), (7, 8, 0), (7, 10, 0), (7, 14, 0), (7, 16, 1), (7, 19, 1), (7, 21, 1), (7, 22, 1), (7, 23, 1), (7, 26, 1), (7, 30, 1), (7, 33, 1), (7, 40, 1),
  (8, 0, 0), (8, 1, 0), (8, 3, 0), (8, 5, 0), (8, 7, 0), (8, 10, 1), (8, 16, 1), (8, 17, 1),
  (11, 1, 0), (11, 5, 0), (11, 6, 0), (11, 5, 1), (11, 7, 1),
)
// 节段 12 的点
#let pts12 = ((12, 5, 0), (12, 8, 0), (12, 10, 0), (12, 12, 1), (12, 14, 1), (12, 16, 1), (12, 20, 1), (12, 26, 1), (12, 30, 1), (12, 34, 1), (12, 41, 1))
#let pts17 = ((17, 0.5, 0),)

// 坐标映射：绘图区像素框
#let box = (x0: 96, y0: 20, x1: 746, y1: 348)
#let xmap(seg) = box.x0 + (seg - 0.5) / 17 * (box.x1 - box.x0)
#let ymap(v) = box.y1 - v / 45 * (box.y1 - box.y0)

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  // ---------------- 左：散点图 ----------------
  p-frame(u, box.x0, box.y0, box.x1, box.y1, boxed: true, lw: 0.9pt)
  // 刻度
  let xts = ()
  let xls = ()
  for k in range(1, 18) {
    xts.push(xmap(k))
    xls.push(str(k))
  }
  p-xticks(u, xts, xls, box.y1, fs: 6.4pt, len: 5, lw: 0.9pt, label-dy: 5)
  let yts = ()
  let yls = ()
  for k in range(0, 5) {
    yts.push(ymap(k * 10))
    yls.push(str(k * 10))
  }
  p-yticks(u, yts, yls, box.x0, fs: 6.6pt, len: 5, lw: 0.9pt, label-dx: 5)
  // 轴标题
  p-text(u, (box.x0 + box.x1) / 2, box.y1 + 54, [瘢痕位置（主要 AHA 节段编号）], size: 8.0pt)
  p-text(u, 36, (box.y0 + box.y1) / 2, [瘢痕体积 (ml)], size: 8.8pt, angle: -90deg)

  // 散点
  for (seg, vol, g) in pts {
    let r = if g == 0 { 4.2 } else { 4.8 }
    draw.circle(p-pt(xmap(seg), ymap(vol), u), radius: r * u, fill: if g == 0 { c0 } else { c1 }, stroke: none)
  }
  for (seg, vol, g) in pts12 + pts17 {
    let r = if g == 0 { 4.2 } else { 4.8 }
    draw.circle(p-pt(xmap(seg), ymap(vol), u), radius: r * u, fill: if g == 0 { c0 } else { c1 }, stroke: none)
  }

  // 图例（右上角）
  draw.rect(p-pt(668, 26, u), p-pt(736, 92, u), fill: white, stroke: 0.8pt + rgb("#666666"), radius: 3pt)
  draw.circle(p-pt(686, 46, u), radius: 5 * u, fill: c0, stroke: none)
  p-text(u, 704, 46, [0], size: 8.0pt, anchor: "west")
  draw.circle(p-pt(686, 76, u), radius: 5 * u, fill: c1, stroke: none)
  p-text(u, 704, 76, [1], size: 8.0pt, anchor: "west")

  // ---------------- 右：冠脉供血区表 ----------------
  let tx = (798, 1030, 1226, 1426)     // 四列坐标（左列左对齐，其余居中）
  let ty = 46
  let fs = 5.8pt
  // 表头（三行）
  p-text(u, tx.at(0), ty + 16, [动脉供血区], size: fs, anchor: "west")
  p-text(u, tx.at(1), ty, [左前], size: fs)
  p-text(u, tx.at(1), ty + 16, [降支动脉], size: fs)
  p-text(u, tx.at(1), ty + 32, [(LAD)], size: fs)
  p-text(u, tx.at(2), ty, [右], size: fs)
  p-text(u, tx.at(2), ty + 16, [冠状动脉], size: fs)
  p-text(u, tx.at(2), ty + 32, [(RCA)], size: fs)
  p-text(u, tx.at(3), ty, [左], size: fs)
  p-text(u, tx.at(3), ty + 16, [回旋支动脉], size: fs)
  p-text(u, tx.at(3), ty + 32, [(LCX)], size: fs)
  // 表头横线
  draw.line(p-pt(796, ty + 54, u), p-pt(1600, ty + 54, u), stroke: 1.0pt + rgb("#222222"))
  // 表体行：每行 (左列内容, 列1, 列2, 列3)
  let rows = (
    (([AHA 节段],), [1,2,7,8,14,13,17], [3,4,9,10,15], [5,6,11,12,16]),
    (([病例数],), [45], [50], [34]),
    (([病例数], [伴折返]), [22], [11], [20]),
    (([病例百分比], [伴折返 (%)]), [48.9], [22.0], [58.9]),
  )
  for (i, r) in rows.enumerate() {
    let yy = ty + 84 + i * 56
    let left = r.at(0)
    if left.len() == 2 {
      p-text(u, tx.at(0), yy - 8, left.at(0), size: fs, anchor: "west")
      p-text(u, tx.at(0), yy + 8, left.at(1), size: fs, anchor: "west")
    } else {
      p-text(u, tx.at(0), yy, left.at(0), size: fs, anchor: "west")
    }
    p-text(u, tx.at(1), yy, r.at(1), size: fs)
    p-text(u, tx.at(2), yy, r.at(2), size: fs)
    p-text(u, tx.at(3), yy, r.at(3), size: fs)
  }
})
