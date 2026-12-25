// 图 3.41 —— 软件销售模型（页摘：左文右多曲线小图）
// 原图：figures/3.41.png（1499×1674）
// 说明：左为原文公式与说明（含不同月份销售曲线），右下小图为累计客户数随月份变化。
#import "hug13_kit.typ": *

#fig(1499, 1674, wcm: 13.0, (u, P) => {
  let fs = 7.5pt
  let lx = 6
  txt(u, lx, 22, [$p / (1 + (q - p) / p dot e^(-(p+q) t))$], size: 10.5pt, anchor: "west")
  txt(u, lx, 100, [将单用户模型乘以 $m$（总人数）即可得到], size: fs, anchor: "west")
  txt(u, lx, 162, [销售量从初始高点开始下降；出现], size: fs, anchor: "west")
  txt(u, lx, 202, [$m (1/2 - p/q)$ 的时刻为 $(1/(p+q)) log (q/p)$，], size: fs, anchor: "west")
  txt(u, lx, 242, [即 $E(T) = (1/(p+q)) log (q/p)$。], size: fs, anchor: "west")
  txt(u, lx, 322, [该方程是连续的，但实际销售数据是离散的], size: fs, anchor: "west")
  txt(u, lx, 362, [在原始建模中，模型被改写为用], size: fs, anchor: "west")
  txt(u, lx, 402, [线性回归获得 $p$ 的估计值，], size: fs, anchor: "west")
  txt(u, lx, 442, [结果。各种技术的基准测试$\,^(1461)$], size: fs, anchor: "west")
  txt(u, lx, 482, [对离散数据的估计产生最小的], size: fs, anchor: "west")
  txt(u, lx, 562, [尽可能早地在销售过程中获得销售量], size: fs, anchor: "west")
  txt(u, lx, 602, [需要覆盖非平凡范围的数据], size: fs, anchor: "west")
  txt(u, lx, 642, [图 3.41$\,^(630)$ 给出了 GitHub 用户数], size: fs, anchor: "west")
  txt(u, lx, 682, [分别拟合前 24、36、48 和 58 个月的数据], size: fs, anchor: "west")
  txt(u, lx, 762, [许多可能影响销售的因素], size: fs, anchor: "west")
  txt(u, lx, 802, [已被提出。1336 Intel 曾使用], size: fs, anchor: "west")
  txt(u, lx, 842, [设计中标情况的预测。$\,^1336$], size: fs, anchor: "west")
  txt(u, lx, 922, [针对连续重叠的产品代际], size: fs, anchor: "west")
  txt(u, lx, 962, [世代。$\,^1389$], size: fs, anchor: "west")
  txt(u, lx, 1022, [$[f(t)m_1(1-F_2(t - tau))]$], size: 10pt, anchor: "west")
  txt(u, lx, 1082, [第 $i$ 代产品，$m_i$ 为总人数], size: fs, anchor: "west")
  txt(u, lx, 1122, [可购买第二代；$p_i$ 和 $q_i$], size: fs, anchor: "west")
  txt(u, lx, 1162, [分别是各代的参数。], size: fs, anchor: "west")
  txt(u, lx, 1242, [除驱动产品销售的因素外，还有其他因素], size: fs, anchor: "west")
  txt(u, lx, 1282, [以及价格导致的市场规模波动], size: fs, anchor: "west")
  txt(u, 20, 1360, [$\cdots$], size: 11pt, anchor: "west")

  // ============ 右下小图：累计客户数 vs 月份 ============
  let X(v) = 870 + v / 65 * 570
  let Y(v) = 1380 - v / 5.0 * 950
  line(u, ((855, 400), (855, 1380)), color: ink, w: 1.5pt)
  line(u, ((855, 1380), (1440, 1380)), color: ink, w: 1.5pt)
  for v in (0, 10, 20, 30, 40, 50, 60) {
    line(u, ((X(v), 1380), (X(v), 1390)), color: ink, w: 1.2pt)
    txt(u, X(v), 1420, str(v), size: 8.5pt)
  }
  for v in (0.0, 0.02, 0.05, 0.10, 0.20, 0.50, 1.00, 2.00, 5.00) {
    line(u, ((855, Y(v)), (867, Y(v))), color: ink, w: 1.2pt)
    txt(u, 842, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 1140, 1510, [月份], size: 9.5pt)
  txt(u, 775, 900, [客户数（百万）], size: 9.5pt, rot: -90deg)
  // 四组拟合曲线（紫=58，绿=48，青=36，红=24 个月）与灰色实际点
  let curves = (
    (rgb("#8000e0"), ((0,0.015),(5,0.05),(10,0.11),(20,0.25),(30,0.42),(40,0.65),(50,0.98),(58,1.5))),
    (rgb("#00c000"), ((0,0.01),(5,0.04),(10,0.085),(20,0.19),(30,0.33),(40,0.52),(50,0.82),(58,1.2))),
    (cyan, ((0,0.008),(5,0.035),(10,0.07),(20,0.15),(30,0.25),(40,0.38),(50,0.6),(58,0.9))),
    (red, ((0,0.005),(5,0.02),(10,0.04),(15,0.075),(20,0.12),(25,0.155),(30,0.18),(40,0.19),(50,0.20),(60,0.205))),
  )
  for c in curves {
    line(u, c.at(1).map(p => (X(p.at(0)), Y(p.at(1)))), color: c.at(0), w: 2.0pt)
  }
  // 灰色实际观测点
  for i in range(26) {
    let t = i * 2.2
    let y = 0.012 + 0.20 * calc.pow(t / 58, 1.5) + 0.02 * calc.sin(i * 2.1)
    mark(u, "plus", X(t), Y(y), s: 5.5, color: rgb("#b0b0b0"), w: 1.6pt)
  }
  // 图例
  let lg = (("58 个月", rgb("#8000e0")), ("48 个月", rgb("#00c000")), ("36 个月", cyan), ("24 个月", red))
  for i in range(4) {
    let yy = 430 + i * 42
    swatch(u, 980, yy, 24, fill: lg.at(i).at(1), color: ink, w: 1.7pt)
    txt(u, 1040, yy + 15, lg.at(i).at(0), size: 9pt, anchor: "west")
  }
})
