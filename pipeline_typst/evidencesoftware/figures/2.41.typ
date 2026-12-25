// 图 2.41 —— 逐步与序列结尾策略下，开始到结束时的得分变化（6 面板）
// 原图：figures/2.41.png（756×1086）
// 说明：红/青两色对应不同的对比条件（强-弱/弱-强 或 正-负/负-正），
// 左列为“逐步”，右列为“序列结尾”。
#import "hug13_kit.typ": *

#fig(756, 1086, wcm: 10.5, (u, P) => {
  let redc = red
  let cyanc = cyan

  // 单面板：ox 为面板左边界；ybot 为横轴像素 y；ymin/ymax 为纵轴范围
  let panel(ox, ybot, ymin, ymax, title, l1, l2, rpts, cpts, cmid: none) = {
    let xa = ox + 38
    let xb = ox + 278
    let xm = ox + 150
    let Y(v) = ybot - (v - ymin) / (ymax - ymin) * (ybot - (ybot - 290))
    // 纵轴与横轴
    line(u, ((ox, ybot - 290), (ox, ybot)), color: ink, w: 1.4pt)
    line(u, ((ox, ybot), (ox + 320, ybot)), color: ink, w: 1.4pt)
    // 标题
    txt(u, ox + 165, ybot - 272, title, size: 11pt)
    // 纵轴刻度
    let n = if ymax - ymin <= 12 { 4 } else { 6 }
    for i in range(n + 1) {
      let v = ymin + (ymax - ymin) * i / n
      if calc.rem(i, 1) == 0 and (i == 0 or i == n or true) {
        line(u, ((ox, Y(v)), (ox + 8, Y(v))), color: ink, w: 1.2pt)
        txt(u, ox - 8, Y(v), str(v), size: 8.5pt, anchor: "east")
      }
    }
    // 横轴端点
    txt(u, xa, ybot + 30, [开始], size: 10.17pt)
    txt(u, xb, ybot + 30, [结束], size: 10.17pt)
    // 绘图函数
    let draw-pts(pts, col) = {
      let d = ()
      for p in pts {
        d.push((ox + 38 + p.at(0) * 240, Y(p.at(1))))
      }
      line(u, d, color: col, w: 1.7pt)
      for p in d {
        mark(u, "plus", p.at(0), p.at(1), s: 7, color: col, w: 1.9pt)
      }
    }
    draw-pts(rpts, redc)
    if cmid != none {
      // 中间点无标记的青色折线
      let d = ((ox + 38, Y(cpts.at(0).at(1))), (ox + 38 + cmid * 240, Y(cpts.at(1).at(1))), (ox + 278, Y(cpts.at(2).at(1))))
      line(u, d, color: cyanc, w: 1.7pt)
      mark(u, "plus", d.at(0).at(0), d.at(0).at(1), s: 7, color: cyanc, w: 1.9pt)
      mark(u, "plus", d.at(2).at(0), d.at(2).at(1), s: 7, color: cyanc, w: 1.9pt)
    } else {
      draw-pts(cpts, cyanc)
    }
    // 图例（方块 + 文本）
    let ly = ybot - 60
    swatch(u, ox + 105, ly, 22, fill: redc, color: ink, w: 1.6pt)
    swatch(u, ox + 105, ly + 32, 22, fill: cyanc, color: ink, w: 1.6pt)
    txt(u, ox + 205, ly + 12, l1, size: 9.33pt, anchor: "west")
    txt(u, ox + 205, ly + 44, l2, size: 9.33pt, anchor: "west")
  }

  // 第 1 行：得分 60—90
  panel(72, 308, 60, 90, [逐步], [强-弱], [弱-强],
    ((0, 63.0), (0.55, 78.0), (1, 81.0)),
    ((0, 68.5), (0.55, 72.5), (1, 83.5)))
  panel(402, 308, 60, 90, [序列结尾], [强-弱], [弱-强],
    ((0, 66.5), (1, 79.0)), ((0, 67.5), (1, 83.3)))

  // 第 2 行：得分 30—70
  panel(74, 632, 30, 70, [逐步], [弱-强], [强-弱],
    ((0, 68.0), (0.55, 55.5), (1, 36.2)),
    ((0, 68.5), (0.55, 42.0), (1, 36.2)))
  panel(402, 632, 30, 70, [序列结尾], [弱-强], [强-弱],
    ((0, 67.5), (1, 51.0)), ((0, 65.0), (1, 41.0)))

  // 第 3 行：得分 40—85
  panel(76, 1020, 40, 85, [逐步], [正-负], [负-正],
    ((0, 69.5), (0.55, 82.0), (1, 64.0)),
    ((0, 68.0), (0.55, 50.0), (2, 75.5)), cmid: 0.55)
  panel(402, 1020, 40, 85, [序列结尾], [正-负], [负-正],
    ((0, 71.5), (1, 59.0)), ((0, 70.0), (1, 69.5)))

  // 左侧纵轴标签“得分”
  txt(u, 30, 540, [得分], size: 11pt, rot: -90deg)
})
