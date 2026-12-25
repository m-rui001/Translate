// =====================================================================
// 图 5.35 —— (上) 图 5.34：流体元在热力学状态空间中沿路径演化的示意
//            + 图注 + (下) 质量通量 / 热通量 / dσ/dt 随时间的三联概念图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_35.png（664×1344 px）
//
// 说明：
//   * 上半部为三维状态空间示意图：三条带箭头坐标轴（x₁、x₂、x₃）交于原点
//     (54,497)，黄色状态面以 x₂ 轴为左边界；灰色流体元（t=t₀、t=t_f）与蓝色
//     流体元（t=t₁）；灰色虚线路径依次穿过 t_f → t₁ → 红点 → t₀；右侧大圆
//     放大插图（圆心 (500,139)，半径 124）展示流体元表面通量（g、j_A,α、q̇_A、
//     w_t、τ_A、ṁ_A、f_V、r_V）；红框给出状态速度定义 ẋ := dx/dt。
//   * 图注 6 行，右端在页面右缘被原图裁切。
//   * 下半部按三种时间/状态区间（浅灰、深灰、黄、红、绿五段色带）绘制三联图：
//     上图为质量通量（橙色峰 + 黑色曲线，含 DSR 反应器），中图为热通量（粗灰线），
//     下图为 dσ/dt（蓝线，含 PFR 与 CSTR 反应器图标及进出箭头）。
//   * 流体元形状、搅拌桨等细节用矢量示意近似；全部坐标自原图逐点实测。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 664×1344，宽 16 cm，保持原图宽高比
#let W = 16
#let u = W / 664
// 裁掉顶部前图 Fig 5.34 及英文图注（原图 y < 809）
#set page(width: W * 1cm, height: 535 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）；已裁掉 y<809 的前图 5.34 与英文图注
#let P(x, y) = (x * u, -(y - 809) * u)

// 颜色（取自原图）
#let c-ink = rgb("#221F20")
#let c-yellow = rgb("#FDBD29")
#let c-gray = rgb("#BBBDC0")
#let c-dgray = rgb("#939597")
#let c-red = rgb("#ED1C24")
#let c-green = rgb("#89C763")
#let c-blue = rgb("#0EAEE5")
#let c-cyc = rgb("#46B1B8") // 放大圆轮廓的青蓝色
#let c-heat = rgb("#6D6E70")
#let c-org = rgb("#F2B33D")

// 开口箭头（尖在 (x1,y1)，两翼到 (bx1,by1)/(bx2,by2)）
#let oa(x0, y0, x1, y1, bx1, by1, bx2, by2, st) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: st)
  draw.line(P(x1, y1), P(bx1, by1), stroke: st)
  draw.line(P(x1, y1), P(bx2, by2), stroke: st)
}
// 实心小箭头（用于通量/流元标注）：自 (x0,y0) 指向 (x1,y1)
// 箭头头部长度 hl、半宽 hw（像素）
#let sa(x0, y0, x1, y1, st, hl: 14, hw: 7) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: st)
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  draw.line(P(x1, y1), P(x1 - hl * ux + hw * uy, y1 - hl * uy - hw * ux), stroke: st)
  draw.line(P(x1, y1), P(x1 - hl * ux - hw * uy, y1 - hl * uy + hw * ux), stroke: st)
}

#context canvas({
  // 白色满幅底板，固定画布范围（裁剪后页面 y 809–1344）
  draw.rect(P(0, 809), P(664, 1344), fill: white, stroke: none)

  // ===================================================================
  // 三、下图：三联通量概念图（y 845–1328）
  // ===================================================================
  // 五个色带（x 区间实测；y 845–1328）
  draw.rect(P(60, 845), P(161, 1328), fill: c-gray, stroke: none)
  draw.rect(P(164, 845), P(196, 1328), fill: c-dgray, stroke: none)
  draw.rect(P(199, 845), P(266, 1328), fill: c-yellow, stroke: none)
  draw.rect(P(269, 845), P(359, 1328), fill: c-red, stroke: none)
  draw.rect(P(362, 845), P(560, 1328), fill: c-green, stroke: none)
  // 色带分界细线与上下左右边界
  let bd = stroke(paint: c-ink, thickness: 0.8pt)
  for xb in (162.5, 197.5, 267.5, 360.5) {
    draw.line(P(xb, 845), P(xb, 1328), stroke: bd)
  }
  draw.line(P(58, 845), P(561, 845), stroke: bd)
  draw.line(P(58, 1328), P(561, 1328), stroke: bd)
  draw.line(P(561, 845), P(561, 1328), stroke: bd)

  // 纵轴（左侧竖线 + 三个向上箭头，箭头位于各面板顶端）
  let axs = stroke(paint: c-ink, thickness: 2.4pt)
  draw.line(P(58, 822), P(58, 1328), stroke: stroke(paint: c-ink, thickness: 1.8pt))
  for (ty, wy) in ((822, 836), (1002, 1014), (1167, 1182)) {
    draw.line(P(58, ty), P(44, wy), stroke: axs)
    draw.line(P(58, ty), P(72, wy), stroke: axs)
  }
  // 三条水平时间轴（带箭头）与 t 标签
  for yy in (973.5, 1144.5, 1272.5) {
    oa(58, yy, 630, yy, 607, yy - 9, 607, yy + 9, axs)
    draw.content(P(619, yy + 22), anchor: "center", text(size: 8.35pt, style: "italic", fill: c-ink)[t])
  }
  // 纵轴标题（旋转）
  draw.content(P(25, 912), anchor: "center", box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 8.35pt, fill: c-ink)[质量通量])))
  draw.content(P(25, 1086), anchor: "center", box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 8.35pt, fill: c-ink)[热通量])))
  draw.content(P(26, 1222), anchor: "center", box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 8.03pt)[$frac(d sigma, d t)$])))
  draw.content(P(40.5, 1273), anchor: "center", text(size: 7.71pt, fill: c-ink)[0])

  // ---- 面板 1：质量通量 ----
  // 橙色峰（浅灰区，起于轴上 (71,972)，峰在 (110,881)）
  let org = (
    (71, 972), (74, 962), (80, 944), (86, 918), (92, 900), (98, 889), (104, 883),
    (110, 881), (116, 887), (122, 899), (128, 915), (134, 930), (140, 940),
    (146, 948), (152, 954), (158, 959), (164, 963), (168, 965),
  )
  draw.line(..org.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-org, thickness: 2.6pt))
  // 黑色曲线（黄-红-绿区，起于轴上 (199,967)，峰在 (220,889)，平台约 y=946）
  let blk = (
    (199, 967), (201, 951), (205, 930), (209, 911), (214, 895), (219, 889),
    (224, 889), (229, 893), (234, 899), (239, 906), (244, 915), (249, 924),
    (254, 932), (259, 938), (265, 942), (272, 945), (285, 946), (320, 946),
    (360, 946), (400, 946), (440, 946), (480, 946), (520, 946), (562, 947),
  )
  draw.line(..blk.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-ink, thickness: 2.2pt))

  // DSR 反应器（白色胶囊 + 顶部 5 支向下进料箭头 + 左右进出箭头）
  draw.rect(P(309, 894), P(442, 935), radius: 20 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.content(P(376, 915), anchor: "center", text(size: 8.35pt, fill: c-ink)[DSR])
  let ar = stroke(paint: c-ink, thickness: 1.5pt)
  // 左右水平箭头（均向右）
  sa(267, 914, 305, 914, ar)
  sa(445, 914, 480, 914, ar)
  // 顶部 5 支向下进料箭头（V 形箭头首尾相接成锯齿）
  for xx in (323, 349, 375, 401, 427) {
    draw.line(P(xx, 855), P(xx, 889), stroke: ar)
    draw.line(P(xx, 889), P(xx - 12, 878), stroke: ar)
    draw.line(P(xx, 889), P(xx + 12, 878), stroke: ar)
  }

  // ---- 面板 2：热通量（粗灰线） ----
  let gry = (
    (62, 1064), (87, 1066), (112, 1064), (137, 1065), (162, 1066), (187, 1069),
    (212, 1072), (237, 1076), (262, 1082), (287, 1088), (312, 1096), (337, 1105),
    (362, 1115), (387, 1093), (412, 1070), (437, 1062), (462, 1062), (487, 1062),
    (512, 1062), (537, 1062), (562, 1062),
  )
  draw.line(..gry.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-heat, thickness: 3.2pt))

  // ---- 面板 3：dσ/dt（粗蓝线）与 PFR / CSTR 图标 ----
  let bcl = (
    (62, 1274), (75, 1277), (87, 1280), (112, 1291), (137, 1300), (162, 1306),
    (187, 1309), (212, 1310), (237, 1309), (262, 1305), (287, 1299), (312, 1292),
    (337, 1282), (362, 1268), (387, 1254), (412, 1238), (437, 1233), (462, 1235),
    (487, 1239), (512, 1245), (537, 1253), (562, 1265),
  )
  draw.line(..bcl.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-blue, thickness: 3.0pt))
  // PFR 胶囊（位于零轴上方）
  draw.rect(P(133, 1211), P(267, 1253), radius: 21 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.content(P(200, 1232), anchor: "center", text(size: 8.35pt, fill: c-ink)[PFR])
  sa(95, 1232, 129, 1232, ar)
  sa(271, 1232, 305, 1232, ar)
  // CSTR：平顶、圆底槽体 + 顶插搅拌轴与弧形桨叶
  draw.line(
    P(445, 1161), P(524, 1161), P(524, 1200), P(520, 1212), P(512, 1222),
    P(500, 1228), P(469, 1228), P(457, 1222), P(449, 1212), P(445, 1200),
    close: true, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt),
  )
  draw.content(P(486, 1213), anchor: "center", text(size: 8.35pt, fill: c-ink)[CSTR])
  // 搅拌轴与弧形桨叶
  draw.line(P(485, 1152), P(485, 1198), stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.line(
    P(464, 1182), P(464, 1188), P(468, 1193), P(476, 1197), P(485, 1198),
    P(494, 1197), P(502, 1193), P(506, 1188), P(506, 1182),
    stroke: stroke(paint: c-ink, thickness: 1.8pt),
  )
  // 左右进出箭头（均向右）
  sa(412, 1184, 443, 1184, ar)
  sa(526, 1184, 561, 1184, ar)
})