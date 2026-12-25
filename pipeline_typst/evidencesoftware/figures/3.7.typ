// 图 3.7 —— 系统成本/维护投资盈亏平衡分析与收益/投比曲线（页摘）
// 原图：figures/3.7.png（2051×1674）
// 说明：左侧为原文公式推导摘录，右下为 Google/大型机在不同 d/m 下的收益投比曲线。
#import "hug13_kit.typ": *

#fig(2051, 1674, wcm: 15.0, (u, P) => {
  let fs = 6.8pt
  let lx = 10
  // 左侧公式与说明文字（按原图行距布局）
  txt(u, lx, 32, [$"cost" = d + sum_(k=1)^t m / (1+r)^k = d + m [ (1 - (1+r)^(-(t+1)))/(1 - (1+r)^(-1)) - 1 ] approx d + m times t [1 - 0.5 times (t+1) r]$], size: fs, anchor: "west")
  txt(u, lx, 122, [该近似在 $r times t$ 较小时适用。], size: fs, anchor: "west")
  txt(u, lx, 178, [若对所有实现工作投资（即开发成本为 $(1+i)d$），], size: fs, anchor: "west")
  txt(u, lx, 220, [预期每个维护期的维护成本降低 $(1-b)$，], size: fs, anchor: "west")
  txt(u, lx, 296, [$"cost"_("invest") = (1+i)d + m times (1+i)(1-b) times t [1 - 0.5 times (t+1) r]$], size: fs, anchor: "west")
  txt(u, lx, 372, [要使该投资值得：$"Total_cost"_("invest") <= "Total_cost"$，由此得：], size: fs, anchor: "west")
  txt(u, lx, 420, [$(1+i)d + m times (1+i)(1-b) times T < d + m times T$，其中：$T = t[1 - 0.5 times (t+1) r]$，这], size: fs, anchor: "west")
  txt(u, lx, 468, [化简后得到收益/投资比 $b/i$ 的下界：], size: fs, anchor: "west")
  txt(u, lx, 566, [$d / (m T) < b / i + b$], size: fs, anchor: "west")
  txt(u, lx, 648, [实际上许多系统的寿命很短。在考虑系统存活率后，], size: fs, anchor: "west")
  txt(u, lx, 690, [（即未来可能不再有系统需要维护），投资与维护比 $b/i$ 至少应为], size: fs, anchor: "west")
  txt(u, lx, 732, [多少才能使投资收支平衡？], size: fs, anchor: "west")
  txt(u, lx, 790, [若 $s$ 为系统在一个维护期后存活的概率，则系统总成本为：], size: fs, anchor: "west")
  txt(u, lx, 868, [$"cost" = d + sum_(k=1)^t (m times s^k)/(1+r)^k = d + m (S(1 - S^t))/(1-S)$，其中：$S = s/(1+r)$。], size: fs, anchor: "west")
  txt(u, lx, 948, [最小要求现在变为：], size: fs, anchor: "west")
  txt(u, lx, 1040, [$d/(m S(1-S^t)) < b/i + b$], size: fs, anchor: "west")
  txt(u, lx, 1130, [开发/维护的收支平衡比取决于日常维护成本，], size: fs, anchor: "west")
  txt(u, lx, 1172, [并乘以取决于系统存活率的因子（而非近似总], size: fs, anchor: "west")
  txt(u, lx, 1214, [维护成本）。], size: fs, anchor: "west")
  txt(u, lx, 1280, [对系统寿命数据拟合回归模型（见 4.5.2 节）发现（按年度], size: fs, anchor: "west")
  txt(u, lx, 1322, [维护期）：$s_("mainframe") = 0.87$，$s_("Google") = 0.79$。有关可能的开发/], size: fs, anchor: "west")
  txt(u, lx, 1364, [维护比的信息仅适用于大型机软件（见图 4.47），且], size: fs, anchor: "west")
  txt(u, lx, 1406, [年均可取值为：$d/m = 4.9$。], size: fs, anchor: "west")

  // 右下小图：收益投比 vs 回收期
  let X(v) = 1465 + (v - 2) / 8 * 560
  let Y(v) = 1500 - (v - 5) / 15 * 700
  line(u, ((1455, 790), (1455, 1500)), color: ink, w: 1.5pt)
  line(u, ((1455, 1500), (2035, 1500)), color: ink, w: 1.5pt)
  for v in (2, 4, 6, 8, 10) {
    line(u, ((X(v), 1500), (X(v), 1488)), color: ink, w: 1.2pt)
    txt(u, X(v), 1535, str(v), size: 7pt)
  }
  for v in (5, 10, 15, 20) {
    line(u, ((1455, Y(v)), (1468, Y(v))), color: ink, w: 1.2pt)
    txt(u, 1442, Y(v), str(v), size: 7pt, anchor: "east")
  }
  txt(u, 1730, 1615, [回收期（年）], size: 8pt)
  txt(u, 1375, 1130, [收益投比], size: 8pt, rot: -90deg)
  // 三组红（Google）/青（大型机）曲线，d/m = 5, 10, 20
  let grp(redv, cyanv, lab, ly) = {
    // 用 y = 5 + A/x 形式的单调递减曲线
    let rpts = ()
    let cpts = ()
    for i in range(81) {
      let t = 1.5 + i / 80 * 8.5
      let y1 = 4.5 + redv / t
      let y2 = 4.2 + cyanv / t
      rpts.push((X(t), Y(y1)))
      cpts.push((X(t), Y(y2)))
    }
    line(u, rpts, color: red, w: 1.8pt)
    line(u, cpts, color: cyan, w: 1.8pt)
    txt(u, 1640, ly, lab, size: 7pt, color: rgb("#a06040"))
  }
  grp(36, 28, [d/m=20], 1050)
  grp(18, 13, [d/m=10], 1215)
  grp(9, 6.5, [d/m=5], 1360)
  // 图例
  swatch(u, 1850, 780, 24, fill: red, color: ink, w: 1.8pt)
  txt(u, 1900, 800, [Google], size: 7pt, anchor: "west")
  swatch(u, 1850, 830, 24, fill: cyan, color: ink, w: 1.8pt)
  txt(u, 1900, 850, [大型机], size: 7pt, anchor: "west")
})
