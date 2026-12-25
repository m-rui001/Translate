// 图 8-2　节律刺激下的时频响应、ERP 波形、β ERD 与 fMRI 切片（CeTZ 重绘）
// A：390/585/780 ms 三种周期刺激的时频功率变化等值线图（灰度示意）与刺激时序条；
// B：三种周期的平均 ERP 样波形（含峰位箭头与 4% 标尺）；
// C：β ERD 曲线（t1/t2/t3 定义）与三种周期的潜伏期箱线图；
// D：3 行 × 8 列冠状位 MRI 切片上的激活区标注（灰度矢量示意近似）。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 14cm, height: 771 / 669 * 14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 669
#let H = 771
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let g(v) = luma(calc.clamp(v, 0, 255) / 255 * 100%)

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ═══════════ 面板 A：时频等值线图 ═══════════
  content(P(2, 4), anchor: "north-west", text(size: 9pt)[A])
  let rowsA = ((y: 44, title: "a.", ms: "390ms", lab: "−2 … 2"), (y: 156, title: "b.", ms: "585ms", lab: "−3 … 3"), (y: 268, title: "c.", ms: "780ms", lab: "−3 … 3"))
  for (ri, rw) in rowsA.enumerate() {
    let y0 = rw.y
    let ph = 82
    // 行标题与刺激条
    content(P(4, y0 - 14), anchor: "west", text(size: 7.6pt)[#rw.title])
    content(P(30, y0 - 14), anchor: "west", text(size: 7pt)[刺激：])
    rect(P(48, y0 - 22), P(250, y0 - 8), fill: white, stroke: 0.6pt + g(120))
    // 刺激脉冲（约每 0.4 s 一个小三角/竖条）
    for k in range(5) {
      let xx = 70 + k * 44
      line(P(xx - 3, y0 - 8), P(xx, y0 - 19), P(xx + 3, y0 - 8), close: true, fill: g(100), stroke: none)
      if k == 0 { line(P(xx, y0 - 8), P(xx, y0 - 3), stroke: 0.8pt + black) }
    }
    content(P(255, y0 - 14), anchor: "west", text(size: 5.8pt)[#rw.ms])
    // 第 4 个脉冲为灰色高亮（deviation）
    rect(P(198, y0 - 21), P(208, y0 - 8), fill: g(140), stroke: none)

    // 绘图区
    rect(P(48, y0), P(250, y0 + ph), fill: g(238), stroke: 0.8pt + black)
    // 等值线灰色斑块（按行不同偏移）
    let blobs = (
      ((80, 26, 26, 14, 105), (150, 30, 22, 12, 90), (205, 34, 16, 12, 120), (110, 62, 20, 10, 140), (185, 66, 16, 9, 150)),
      ((95, 40, 24, 16, 85), (175, 44, 26, 16, 75), (232, 34, 14, 14, 110), (130, 66, 16, 9, 150), (205, 64, 18, 10, 140)),
      ((75, 44, 24, 18, 95), (160, 38, 22, 14, 110), (215, 52, 22, 20, 68), (125, 68, 18, 10, 150), (188, 24, 14, 10, 140)),
    )
    for (bx, by, brx, bry, shade) in blobs.at(ri) {
      circle(P(bx, y0 + by), radius: (brx * u, bry * u), fill: g(shade), stroke: 0.5pt + g(110))
      circle(P(bx, y0 + by), radius: (brx * 0.55 * u, bry * 0.55 * u), fill: g(shade - 25), stroke: 0.4pt + g(120))
    }
    // 频率纵轴 10/20/30/40
    for (k, lab) in ((0, "10"), (1, "20"), (2, "30"), (3, "40")) {
      let yy = y0 + ph - (ph * (k + 1) / 5)
      line(P(44, yy), P(48, yy), stroke: 0.6pt + black)
      content(P(42, yy), anchor: "east", text(size: 6.4pt)[#lab])
    }
    // 时间横轴 −600…800
    for (k, lab) in ((-600, "−600"), (-400, "−400"), (-200, "−200"), (0, "0"), (200, "200"), (400, "400"), (600, "600"), (800, "800")) {
      let xx = 48 + (250 - 48) * (k + 600) / 1400
      line(P(xx, y0 + ph), P(xx, y0 + ph + 3), stroke: 0.6pt + black)
      content(P(xx, y0 + ph + 5), anchor: "north", text(size: 6.2pt)[#lab])
    }
    // 色标
    let cbx = 255
    let cby0 = y0 + 8
    let cby1 = y0 + ph - 8
    for i in range(16) {
      let t = i / 15
      let yy0 = cby0 + (cby1 - cby0) * i / 16
      let yy1 = cby0 + (cby1 - cby0) * (i + 1) / 16
      rect(P(cbx, yy0), P(cbx + 10, yy1), fill: g(30 + 210 * t), stroke: none)
    }
    rect(P(cbx, cby0), P(cbx + 10, cby1), fill: none, stroke: 0.6pt + black)
    content(P(cbx + 13, cby0), anchor: "west", text(size: 5.4pt)[#rw.lab])
  }
  content(P(14, 180), anchor: "center", angle: -90deg, text(size: 7.6pt)[频率（Hz）])
  content(P(280, 160), anchor: "center", angle: -90deg, text(size: 7.2pt)[信号变化（%）])

  // ═══════════ 面板 B ═══════════
  content(P(318, 4), anchor: "north-west", text(size: 9pt)[B])
  let wrows = ((307, 52), (307, 102), (307, 152))
  let wamps = (16, 15, 14)
  for (ri, (bx, by)) in wrows.enumerate() {
    // 灰色阴影背景（半幅带）
    rect(P(bx, by - 12), P(648, by + 30), fill: g(215), stroke: none)
    // 波形：三周期正弦叠加（近似原图波形）
    let pts = range(121).map(i => {
      let t = i / 120
      let x = bx + (648 - bx) * t
      let ph = t * 4 * calc.pi + ri * 1.2
      let yy = by + 10 - 14 * calc.sin(ph) + 5 * calc.sin(2 * ph + 0.7)
      (x, yy)
    })
    line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + black, line-join: "round")
    // 向下箭头标记峰/谷
    for k in range(3) {
      let xx = bx + 20 + k * 110
      line(P(xx, by - 26), P(xx, by - 14), stroke: 0.8pt + black)
      line(P(xx, by - 14), P(xx - 3, by - 19), stroke: 0.8pt + black)
      line(P(xx, by - 14), P(xx + 3, by - 19), stroke: 0.8pt + black)
    }
  }
  content(P(475, 30), anchor: "center", text(size: 6.6pt)[390ms])
  content(P(475, 80), anchor: "center", text(size: 6.6pt)[585ms])
  content(P(475, 130), anchor: "center", text(size: 6.6pt)[780ms])
  // 4% 标尺
  line(P(600, 150), P(600, 180), stroke: 1pt + black)
  line(P(595, 150), P(605, 150), stroke: 1pt + black)
  line(P(595, 180), P(605, 180), stroke: 1pt + black)
  content(P(610, 165), anchor: "west", text(size: 7pt)[4%])
  for (k, lab) in ((-600, "−600"), (-400, "−400"), (-200, "−200"), (0, "0"), (200, "200"), (400, "400"), (600, "600"), (800, "800")) {
    let xx = 307 + (648 - 307) * (k + 600) / 1400
    line(P(xx, 180), P(xx, 184), stroke: 0.6pt + black)
    content(P(xx, 186), anchor: "north", text(size: 6pt)[#lab])
  }

  // ═══════════ 面板 C ═══════════
  content(P(318, 200), anchor: "north-west", text(size: 9pt)[C])
  // β ERD 曲线
  let cx0 = 350
  let cx1 = 470
  let cy0 = 224
  let cy1 = 266
  line(P(cx0, cy0), P(cx0, cy1), stroke: 0.7pt + black)
  line(P(cx0, cy1), P(cx1, cy1), stroke: 0.7pt + black)
  let curve = ((350, 224), (362, 232), (376, 248), (390, 258), (405, 262), (420, 254), (438, 236), (455, 226), (470, 224))
  line(..curve.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + black, line-join: "round")
  for (xx, lab) in ((362, "t₁"), (405, "t₂"), (432, "t₃")) {
    content(P(xx, cy1 + 8), anchor: "north", text(size: 6.4pt)[#lab])
    circle(P(xx, 250), radius: 1.3 * u, fill: black, stroke: none)
  }
  content(P(470, cy1 + 8), anchor: "north", text(size: 6.4pt)[0])
  content(P(498, cy1 + 8), anchor: "north", text(size: 6.4pt)[585ms])
  content(P(334, 240), anchor: "center", angle: 90deg, text(size: 6.4pt)[Beta ERD])
  // 右侧文字说明
  for (k, s) in ("0：刺激起始", "t₁：下降段中点", "t₂：ERD 最大值", "t₃：上升段中点").enumerate() {
    content(P(510, 228 + k * 11), anchor: "west", text(size: 6.4pt)[#s])
  }
  // 箱线图
  let bx0 = 350
  let bx1 = 650
  let by0 = 292
  let by1 = 366
  line(P(bx0, by0), P(bx0, by1), stroke: 0.7pt + black)
  line(P(bx0, by1), P(bx1, by1), stroke: 0.7pt + black)
  for (k, lab) in ((0, "0"), (1, "100"), (2, "200"), (3, "300"), (4, "400"), (5, "500")) {
    let xx = bx0 + (bx1 - bx0) * k / 5
    line(P(xx, by1), P(xx, by1 + 4), stroke: 0.6pt + black)
    content(P(xx, by1 + 6), anchor: "north", text(size: 6.4pt)[#lab])
  }
  content(P(500, 382), anchor: "center", text(size: 7.2pt)[潜伏期（ms）])
  content(P(310, 330), anchor: "center", angle: -90deg, text(size: 7pt)[刺激周期])
  for (k, lab) in ((0, "390ms"), (1, "585ms"), (2, "780ms")) {
    let yy = by0 + 12 + k * 24
    content(P(342, yy), anchor: "east", text(size: 6.4pt)[#lab])
    // 两个箱体（t1 与 t2）
    for j in range(2) {
      let xa = 118 + j * 62 + k * 6
      let xb = 150 + j * 62 + k * 6
      let xm = 134 + j * 62 + k * 6
      let pxa = bx0 + (bx1 - bx0) * xa / 500
      let pxb = bx0 + (bx1 - bx0) * xb / 500
      let pxm = bx0 + (bx1 - bx0) * xm / 500
      let yoff = (j - 0.5) * 8
      rect(P(pxa, yy + yoff - 3), P(pxb, yy + yoff + 3), fill: white, stroke: 0.7pt + black)
      line(P(pxm, yy + yoff - 5), P(pxm, yy + yoff + 5), stroke: 0.8pt + black)
    }
    let pxa = bx0 + (bx1 - bx0) * (300 + k * 12) / 500
    let pxb = bx0 + (bx1 - bx0) * (385 + k * 14) / 500
    rect(P(pxa, yy - 3), P(pxb, yy + 3), fill: white, stroke: 0.7pt + black)
    line(P((pxa + pxb) / 2, yy - 5), P((pxa + pxb) / 2, yy + 5), stroke: 0.8pt + black)
  }
  // 图例 t1/t2/t3
  for (k, lab) in ((0, "t₁"), (1, "t₂"), (2, "t₃")) {
    line(P(620, 290 + k * 10), P(634, 290 + k * 10), stroke: 0.8pt + black)
    circle(P(627, 290 + k * 10), radius: 1.5 * u, fill: black, stroke: none)
    content(P(638, 290 + k * 10), anchor: "west", text(size: 6.4pt)[#lab])
  }

  // ═══════════ 面板 D：冠状位 MRI 切片 ═══════════
  content(P(2, 390), anchor: "north-west", text(size: 9pt)[D])
  let rowsD = ((title: "a. 390ms", y: 432, labels: ((1, "LR-IFG"), (3, "SMA"), (4, "LR-听觉皮层"), (5, "LR-PreCG"), (6, "R-STG/PostCG"), (7, "R-小脑"))),
               (title: "b. 585ms", y: 558, labels: ((0, "R-IFG"), (1, "R-MidFG"), (3, "R-PreCG"), (4, "R-PostCG"), (5, "R-STG/PostCG"), (6, "R-ITG"), (7, "L-Precuneus"))),
               (title: "c. 780ms", y: 684, labels: ((2, "R-PreCG"), (3, "R-MidTG"))))
  let sx0 = 18
  let scol = 81
  let slice-w = 66
  let slice-h = 58
  for (ri, rw) in rowsD.enumerate() {
    let y0 = rw.y
    content(P(6, y0 - 26), anchor: "west", text(size: 7.4pt)[#rw.title])
    // 标注与箭头
    for (ci, lab) in rw.labels {
      let lx = sx0 + ci * scol + slice-w / 2
      content(P(lx, y0 - 14), anchor: "center", text(size: 5.8pt)[#lab])
      line(P(lx, y0 - 10), P(lx, y0 + 4), stroke: 0.5pt + black)
    }
    // 8 个切片
    for ci in range(8) {
      let cx = sx0 + ci * scol + slice-w / 2
      let cy = y0 + slice-h / 2 + 4
      // 黑色背景块
      rect(P(cx - slice-w / 2, y0 + 4), P(cx + slice-w / 2, y0 + 4 + slice-h), fill: g(25), stroke: none)
      // 头皮/颅骨外环（灰度椭圆）
      circle(P(cx, cy), radius: ((slice-w / 2 - 3) * u, (slice-h / 2 - 2) * u), fill: g(70), stroke: 0.6pt + g(40))
      circle(P(cx, cy - 1), radius: ((slice-w / 2 - 8) * u, (slice-h / 2 - 5) * u), fill: g(150), stroke: none)
      // 脑实质（左右半球以深色纵裂分开）
      circle(P(cx, cy - 1), radius: ((slice-w / 2 - 11) * u, (slice-h / 2 - 8) * u), fill: g(175), stroke: none)
      line(P(cx, cy - slice-h / 2 + 9), P(cx, cy + slice-h / 2 - 9), stroke: 1.1pt + g(55))
      // 脑沟纹（确定性正弦曲线）
      for k in range(4) {
        let yy = cy - 12 + k * 7
        line(P(cx - 16, yy + calc.sin(k + ci) * 1.5), P(cx - 4, yy - 1), P(cx + 4, yy + 1), P(cx + 16, yy - 0.5),
          stroke: 0.6pt + g(110), line-join: "round")
      }
      // 中央暗区（脑室）与亮激活斑（随行列变化）
      circle(P(cx + (calc.sin(ci * 1.7 + ri) * 8), cy + 4), radius: (4 * u, 5 * u), fill: g(105), stroke: none)
      let act = calc.sin(ci * 2.1 + ri * 1.3)
      if calc.abs(act) > 0.35 {
        circle(P(cx + act * 12, cy - 8 + calc.cos(ci) * 5), radius: (3.5 * u, 3 * u), fill: g(240), stroke: none)
      }
    }
  }
  // 底部 y 坐标标签
  let ys = ("y=−33", "y=−21", "y=−9", "y=+3", "y=+15", "y=+27", "y=+39", "y=+51")
  for (ci, lab) in ys.enumerate() {
    content(P(sx0 + ci * scol + slice-w / 2, 750), anchor: "north", text(size: 6.2pt)[#lab])
  }
  content(P(150, 762), anchor: "center", text(size: 6.0pt)[第一主成分的归一化强度])
  content(P(150, 771), anchor: "center", text(size: 6.0pt)[（β 活动）])
  // 灰度色标 0.0–1.0
  let cdx0 = 430
  let cdx1 = 540
  for i in range(20) {
    let t = i / 19
    rect(P(cdx0 + (cdx1 - cdx0) * i / 20, 756), P(cdx0 + (cdx1 - cdx0) * (i + 1) / 20, 770), fill: g(30 + 210 * t), stroke: none)
  }
  rect(P(cdx0, 756), P(cdx1, 770), fill: none, stroke: 0.6pt + black)
  content(P(cdx0, 771), anchor: "north", text(size: 6.0pt)[0.0])
  content(P(cdx1, 771), anchor: "north", text(size: 6.0pt)[1.0])
})
