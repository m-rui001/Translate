// =====================================================================
// 图 5.71 —— 含倾析器的反应-分离循环工艺流程图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_71.png（600×697 px）
//
// 流程说明：
//   * 左上：GC Analyzer（气相色谱分析仪）取样管自倾析器上部引出；
//   * 上方：Purge gas（吹扫气）与 Off-gas（尾气）两条竖直向上的物流箭头；
//   * 右上：产品罐 B6（卧式罐，黄色为有机相）→ 原材料 箭头；
//   * 中部：卧式分离罐 B5（含挡板）→ 尾气 Off-gas；B5 底部经阀门进入倾析器；
//   * 中下：倾析器（黄色有机相 / 蓝色水相，分三层，带内隔板、外夹套），
//           PI 压力指示控制器接在其左侧，TIC 温度控制器接在右侧；
//   * 底部：T1、WT2、B3 三台泵（圆形符号），分别接收倾析器底部与侧线物流，
//           WT2 由 TIC 的虚线信号控制，B3 由塔顶压力/控制线（x=581）引入。
// 绘制约定：所有坐标均为原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图比例 600 : 697，宽 13.5 cm
#let u = 13.5 / 600
#set page(width: 13.5cm, height: 697 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 配色（取自原图）
#let c-ink = rgb("#141414")
#let c-yel = rgb("#FDBD29") // 有机相（黄色）
#let c-blu = rgb("#0EAEE5") // 水相（蓝色）
#let lw = 1.05pt
#let pipe = stroke(paint: c-ink, thickness: lw)

// ---------------------------------------------------------------------
// 基础图元
// ---------------------------------------------------------------------
#let line(a, b) = draw.line(P(..a), P(..b), stroke: pipe)
#let poly(..pts) = draw.line(..pts.map(p => P(..p)), stroke: pipe)
#let filled-pts(pts, fill) = draw.line(..pts.map(p => P(..p)), close: true, fill: fill, stroke: none)

// 带箭头线段：箭头位于终点 b（开口 V 形，臂长 8 px）
#let arrow(a, b, len: 8) = {
  line(a, b)
  let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let d = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / d, dy / d)
  let (px, py) = (-uy, ux)
  let w1 = (b.at(0) - ux * len + px * len * 0.45, b.at(1) - uy * len + py * len * 0.45)
  let w2 = (b.at(0) - ux * len - px * len * 0.45, b.at(1) - uy * len - py * len * 0.45)
  draw.line(P(..w1), P(..b), P(..w2), stroke: pipe)
}

// 文字标注（可旋转）
#let label(x, y, body, size: 8.5pt, rot: 0deg, weight: "regular") = {
  let t = box(text(size: size, weight: weight, fill: c-ink, body))
  if rot == 0deg {
    draw.content(P(x, y), t, anchor: "center")
  } else {
    draw.content(P(x, y), rotate(rot, origin: center, reflow: true, t), anchor: "center")
  }
}

// 竖直物流箭头框（五边形箭头 + 底部 V 形缺口）
#let banner(x0, x1, y-top, y-bot, apex-y, notch-y, body, size: 8.5pt, horizontal: false) = {
  let cx = (x0 + x1) / 2
  draw.line(
    P(x0, y-top), P(cx, apex-y), P(x1, y-top), P(x1, y-bot),
    P(cx, notch-y), P(x0, y-bot), close: true,
    stroke: pipe,
  )
  label(cx, (y-top + y-bot) / 2 + 2, body, size: size, rot: if horizontal { 0deg } else { -90deg })
}

// 泵：圆 + 内部折线（T1/WT2 型）；variant: "之字形" 为折线， "驼峰" 为双拱形
#let pump(cx, cy, r: 25, variant: "之字形") = {
  draw.circle(P(cx, cy), radius: r * u * 1cm, fill: white, stroke: pipe)
  if variant == "之字形" {
    // 原图为 Σ 形折线：上横线 → 左下斜线 → 右下斜线（下部出页面被裁切）
    draw.line(
      P(cx - r * 0.78, cy - 14),
      P(cx + r * 0.78, cy - 14),
      P(cx - r * 0.42, cy + 6),
      P(cx + r * 0.78, cy + 20),
      stroke: stroke(paint: c-ink, thickness: 0.95pt),
    )
  } else {
    // 双拱形（B3）：两个上凸的半圆 + 底线
    for dx in (-9, 9) {
      draw.arc(
        P(cx + dx + 8, cy + 8),
        start: 0deg,
        stop: 180deg,
        radius: (8 * u, 8 * u),
        stroke: stroke(paint: c-ink, thickness: 0.95pt),
      )
    }
    draw.line(P(cx - 18, cy + 8), P(cx + 18, cy + 8), stroke: stroke(paint: c-ink, thickness: 0.95pt))
  }
}

// @@ 主体 @@
#canvas({
  // 白色底，固定画布边界
  draw.rect((0pt, 0pt), (13.5cm, -697 * u * 1cm), fill: white, stroke: none)

  // ===================================================================
  // 一、顶部三个竖直物流标识（GC Analyzer 方框 + Purge gas / Off-gas 箭头）
  // ===================================================================
  draw.rect(P(13, 23), P(42, 185), fill: white, stroke: pipe)
  label(27.5, 104, [GC 分析仪], size: 13.5pt, rot: -90deg)
  banner(80, 119, 32, 195, 8, 176, [吹扫气体], size: 15pt)
  banner(157, 196, 31, 195, 8, 176, [废气], size: 15pt)
  // 右上：原材料 箭头框
  banner(513, 552, 36, 199, 12, 178, [原材料], size: 11pt, horizontal: true)

  // ===================================================================
  // 二、上部取样/排放管线
  // ===================================================================
  // GC Analyzer 取样：自倾析器内部 (287,456) 向左至 x=27，再向上进入分析仪
  poly((287, 456), (27, 456))
  arrow((27, 456), (27, 189))
  // Purge gas 主线：自页面底部 x=99.5 一直向上
  arrow((99.5, 696), (99.5, 189))
  // Off-gas：自 B5 顶部左侧引出
  poly((220, 291), (177, 291))
  arrow((177, 291), (177, 189))
  // 原材料：自 B6 右侧 (498,290) 水平接出，再竖直向上进入箭头框
  poly((498, 290), (533, 290))
  arrow((533, 290), (533, 200))

  // ===================================================================
  // 三、卧式分离罐 B5（含左挡板、液滴捕集标记）
  //     罐体为胶囊形：x 203..337，y 267..315，左右半圆封头半径 24
  // ===================================================================
  {
    // 罐体：上/下直边 + 左右半圆封头
    line((227, 267), (313, 267))
    line((227, 315), (313, 315))
    // 左封头：起点在顶部 (227,267)，扫过左侧至底部
    draw.arc(P(227, 267), start: 90deg, stop: 270deg, radius: (7 * u, 24 * u), stroke: pipe)
    // 右封头：起点在底部 (313,315)，扫过右侧至顶部
    draw.arc(P(313, 315), start: -90deg, stop: 90deg, radius: (7 * u, 24 * u), stroke: pipe)
    // 内部挡板与液滴标记（三条短竖线）
    line((249, 267), (249, 315))
    for x in (238, 241, 244) {
      draw.line(P(x, 288), P(x, 302), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }
    // 标签
    label(205, 303, [B5], size: 11pt, rot: -90deg)
  }

  // B5 底部出口：经阀门进入倾析器顶部
  {
    // 阀门：上下两个对顶三角形（领结形）
    draw.line(
      P(247, 340), P(271, 340), P(259, 353), close: true,
      fill: white, stroke: pipe,
    )
    draw.line(
      P(247, 366), P(271, 366), P(259, 353), close: true,
      fill: white, stroke: pipe,
    )
    line((259, 340), (259, 324))
    draw.line(P(252, 330), P(259, 321), P(266, 330), stroke: pipe) // 向上进入 B5 的箭头
    line((259, 366), (259, 438))
    line((259, 438), (287, 438))
  }

  // ===================================================================
  // 四、产品罐 B6（卧式罐，x 398..498，y 266..315）
  //     左侧白封头（x 398..425）与右侧黄色有机相（x 425..498）
  // ===================================================================
  {
    // 黄色有机相填充（矩形 + 右封头半椭圆）
    draw.rect(P(425, 268), P(492, 314), fill: c-yel, stroke: none)
    // 右封头半椭圆填充（起点在底部 (492,314)）
    draw.arc(
      P(492, 314),
      start: -90deg,
      stop: 90deg,
      radius: (6 * u, 23 * u),
      fill: c-yel,
      stroke: none,
    )
    // 罐体轮廓：上下直边 + 左右椭圆封头
    line((407, 266), (492, 266))
    line((407, 315), (492, 315))
    draw.arc(P(407, 266), start: 90deg, stop: 270deg, radius: (8 * u, 24.5 * u), stroke: pipe)
    draw.arc(P(492, 315), start: -90deg, stop: 90deg, radius: (6 * u, 24.5 * u), stroke: pipe)
    // 相比分界线与液滴标记
    line((425, 266), (425, 315))
    for x in (431, 434, 437) {
      draw.line(P(x, 288), P(x, 303), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }
    // B5 → B6 连接管（原图在 B6 左封头处有向右箭头）
    arrow((337, 291), (407, 291), len: 9)
    // 标签
    label(389, 260, [B6], size: 11pt, rot: -90deg)
  }
  // 罐 B6 上方中文标签
  label(449, 221, [产物], size: 8.5pt)
  label(455, 237, [坦克], size: 8.5pt)

  // ===================================================================
  // 五、倾析器（Decanter）：外夹套 + 三层两相分区
  //     主箱体 (249,423)-(363,543)；外夹套 y=417 / y=550 / x=370
  // ===================================================================
  {
    // 黄色 / 蓝色相区填充
    draw.rect(P(287, 423), P(325, 464), fill: c-yel, stroke: none) // 上层有机相
    draw.rect(P(325, 423), P(363, 464), fill: c-blu, stroke: none) // 上层水相
    draw.rect(P(306, 464), P(363, 503), fill: c-blu, stroke: none) // 中层水相（澄清区）
    draw.rect(P(287, 503), P(325, 543), fill: c-yel, stroke: none) // 下层有机相
    draw.rect(P(325, 503), P(363, 543), fill: c-blu, stroke: none) // 下层水相

    // 箱体与夹套轮廓
    line((249, 423), (363, 423)) // 内顶
    line((249, 423), (249, 543)) // 左壁
    line((249, 543), (363, 543)) // 内底
    line((363, 423), (363, 543)) // 内右壁
    poly((270, 417), (370, 417), (370, 550), (275, 550)) // 外夹套顶/右/底
    line((364, 417), (364, 550)) // 右侧双层壁

    // 内部分隔线
    line((254, 464), (363, 464)) // 上/中分界
    line((254, 503), (363, 503)) // 中/下分界
    line((306, 483), (363, 483)) // 中层内部挡板线
    line((287, 423), (287, 464)) // 上层黄/白分界
    line((325, 423), (325, 464)) // 上层黄/蓝分界
    line((306.5, 464), (306.5, 503)) // 中层白/蓝分界
    line((287, 503), (287, 543)) // 下层黄/白分界
    line((325, 503), (325, 543)) // 下层黄/蓝分界

    // 下层两相内的液滴标记（三条短竖线）
    for x in (292, 295, 298) {
      draw.line(P(x, 517), P(x, 535), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }
    for x in (330, 333, 336) {
      draw.line(P(x, 517), P(x, 535), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }

    // 顶部进料管：B5 阀门下行，穿入倾析器并右转至 x=287
    line((259, 423), (259, 438))
    line((259, 438), (287, 438))

    // 左侧采出（至 Purge gas / GC 管路）：自内壁 x=249 向左
    arrow((249, 469), (103, 469))

    // 标签
    label(399, 417, [倾析器], size: 10pt)
    // 罐内中部小号标注（原图字迹很小，为“v. 警告, 报警”）
    label(310, 231, [v. 警告, 报警], size: 4.6pt)
  }

  // ===================================================================
  // 六、控制仪表：PI（压力指示）与 TIC（温度指示）
  // ===================================================================
  {
    // PI：方框 + 内切圆 + 竖直直径 + 竖排文字
    draw.rect(P(166, 480), P(210, 526), fill: white, stroke: pipe)
    draw.circle(P(188, 503), radius: 21 * u * 1cm, stroke: pipe)
    line((188, 482), (188, 524))
    label(199, 503, [PI], size: 9.5pt)
    line((210, 503), (249, 503)) // 接倾析器左壁
    label(223, 500, [B4], size: 10.5pt, rot: -90deg)

    // TIC：方框 + 内切圆 + 竖排文字
    draw.rect(P(393, 486), P(438, 532), fill: white, stroke: pipe)
    draw.circle(P(415.5, 509), radius: 22 * u * 1cm, stroke: pipe)
    line((415.5, 487), (415.5, 531))
    label(424, 509, [TIC], size: 7.5pt)
    line((363, 509), (393, 509)) // 接倾析器右壁
    line((438, 509), (482, 509)) // 右侧输出至虚线

    // 压力/液位控制线：倾析器外壁 y=483 → x=581 → 下行进入 B3 泵顶
    poly((370, 483), (581, 483))
    arrow((581, 483), (581, 662))

    // TIC 信号虚线：x=484 自 y=512 下行至 WT2 泵顶
    for i in range(10) {
      let y = 514 + i * 14
      draw.line(
        P(484, y),
        P(484, calc.min(y + 8, 652)),
        stroke: stroke(paint: c-ink, thickness: 0.95pt),
      )
    }
    arrow((484, 648), (484, 661), len: 6)
  }

  // ===================================================================
  // 七、倾析器底部出料管与三台泵
  // ===================================================================
  {
    // 底部两路出料：外夹套底 (x=431) 与 内底右端 (x=444)
    line((431, 550), (431, 671))
    line((370, 538), (444, 538))
    line((444, 538), (444, 671))
    // 水平汇入段
    line((383, 671), (431, 671))
    arrow((431, 671), (423, 671), len: 6) // 向左进入 T1
    line((444, 671), (496, 671))

    // T1 泵
    pump(396, 684, r: 25, variant: "之字形")
    // T1 顶部进料：x=220 上行线 → 右转 y=635 → x=395 下行进泵
    poly((220, 529), (220, 635), (395, 635), (395, 660))
    arrow((220, 529), (247, 529)) // 支路向右进入倾析器左下壁
    arrow((395, 640), (395, 660), len: 6)

    // WT2 泵（圆心比 T1 略低，与原图一致）
    pump(490, 690, r: 27, variant: "之字形")
    // B3 泵（双拱形内部符号，圆心在页面下缘之外，仅顶部露出，原图无可见标签）
    pump(581, 702, r: 28, variant: "驼峰")

    // 泵标签
    label(261, 685, [T1], size: 11pt, rot: -90deg)
    label(512, 640, [WT2], size: 11pt, rot: -90deg)
  }
})
