// 图 3.5 —— 投资回报率不确定性度量（左文右图）
// 原图：figures/3.5.png（2043×882）
// 说明：右侧为各行业的 ROI 水平条形图（红/青双色），左侧为原文公式与说明。
#import "hug13_kit.typ": *

#fig(2043, 882, wcm: 15.5, (u, P) => {
  // ============ 左侧混排英文与公式 ============
  let lx = 12
  let fs = 5.2pt
  txt(u, lx, 22, [投资回报率（ROI）定义为：], size: fs, anchor: "west")
  txt(u, lx, 118, [$(B_("est") - C_("est")) / C_("est")$，其中：$B_("est")$ 为估计收益，$C_("est")$ 为估计成本。], size: fs, anchor: "west")
  txt(u, lx, 200, [而成本与收益的估计值很可能包含一定量的不确定性，], size: fs, anchor: "west")
  txt(u, lx, 240, [ROI 的最小值与最大值由下式给出：], size: fs, anchor: "west")
  txt(u, lx, 330, [$delta R = (B_("est") - delta B) / (C_("est") + delta C) - 1$   和   $R_("est") + delta R = (B_("est") + delta B) / (C_("est") - delta C) - 1$], size: fs, anchor: "west")
  txt(u, lx, 440, [其中 $delta$ 为相应变量的不确定性。], size: fs, anchor: "west")
  txt(u, lx, 505, [实际上，ROI 的不确定性不太可能取极端值，其期望值], size: fs, anchor: "west")
  txt(u, lx, 548, [由$""^(228)$：], size: fs, anchor: "west")
  txt(u, lx, 632, [$approx B_("est") / C_("est") sqrt((delta B / B_("est"))^2 + (delta C / C_("est"))^2)$], size: fs, anchor: "west")
  txt(u, lx, 782, [图 3.6 给出了视频游戏的开发成本（成本超过], size: fs, anchor: "west")
  txt(u, lx, 822, [十亿美元）。需要大量前期投入、为不确定回报而创造], size: fs, anchor: "west")
  txt(u, lx, 860, [产品的高市场风险，被获得高回报的可能性所抵消。], size: fs, anchor: "west")

  // ============ 右侧水平条形图 ============
  let bx = 1250
  let xmax = 2010
  let X(v) = bx + v / 40 * (xmax - bx)
  let rows = (
    ("证券经纪商与交易商", 39.0), ("软饮料", 37.6), ("预包装软件", 36.5), ("制药", 32.2),
    ("香水、化妆品、盥洗用品", 27.8), ("广告代理商", 26.4), ("蒸馏酒", 26.2), ("半导体", 25.0),
    ("医疗仪器", 21.4), ("男童服装", 21.2), ("轮胎", 20.8), ("家用电器", 20.0),
    ("麦芽饮料", 18.5), ("儿童日托服务", 17.6), ("家用家具", 17.2), ("药店", 16.8),
    ("杂货店", 16.4), ("钢铁铸造", 16.0), ("饼干与饼干", 15.6), ("移动房屋", 15.2),
    ("葡萄酒与白兰地", 14.8), ("煤炭产品", 14.4), ("发动机与涡轮机", 14.0), ("图书出版", 13.4),
    ("实验室设备", 12.9), ("油气机械", 12.4), ("软饮料瓶装", 12.0), ("软布", 11.4),
    ("酒店", 10.0), ("目录与邮购公司", 6.2), ("航空公司", 6.0),
  )
  let y0 = 14
  let rh = 26.4
  for i in range(rows.len()) {
    let yy = y0 + i * rh
    let w = rows.at(i).at(1) * 0.72
    txt(u, bx - 8, yy + rh * 0.55, rows.at(i).at(0), size: 5.2pt, anchor: "east")
    // 上红下青双色条
    rect(u, bx, yy + 1, X(w / 0.72), yy + rh * 0.5, fill: rgb("#ff3030"), color: ink, w: 0.9pt)
    rect(u, bx, yy + rh * 0.5, X(w / 0.72), yy + rh - 1, fill: rgb("#20e0e0"), color: ink, w: 0.9pt)
  }
  // 坐标轴
  let ybot = y0 + rows.len() * rh
  line(u, ((bx, ybot), (xmax, ybot)), color: ink, w: 1.3pt)
  for v in (0, 10, 20, 30, 40) {
    line(u, ((X(v), ybot), (X(v), ybot + 7)), color: ink, w: 1.2pt)
    txt(u, X(v), ybot + 28, str(v), size: 6pt)
  }
  txt(u, (bx + xmax) / 2, ybot + 55, [ROIC], size: 6pt)
})
