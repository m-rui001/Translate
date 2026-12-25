#import "@preview/cetz:0.5.3": draw
// 图 11.4　波利尼西亚学会成立通告（原图 839×1467，矢量重绘）
// 语义：原图为横排双页文件旋转 90° 拍摄（竖向画幅，文字自下而上阅读）。
//       左页为学会名称、成立宗旨与 1–9 条章程；右页续 10–17 条、秘书署名与日期，
//       并有手写会员名单与地址。这里按可读方向排版后整体旋转 -90° 放回原画幅。
#import "_kit_pp.typ": *

#fig(839, 1467, wcm: 11.0, h => {
  let (rect, ellipse, pl, ln, txt, P) = (h.rect, h.ellipse, h.pl, h.ln, h.txt, h.P)
  let inkc = rgb("#242426")
  let serif = "Times New Roman"

  // 横向阅读版面（宽 19.6cm × 高 11cm），最后整体缩放到 14.67×8.24cm 并旋转 -90°
  let sheet = block(width: 19.6cm, height: 11cm, {
    // 左页
    place(top + left, dx: 0.55cm, dy: 0.5cm, block(width: 9.2cm, {
      set par(leading: 0.48em, spacing: 0pt)
      text(size: 6.4pt, font: serif, fill: inkc)[
        #text(size: 15pt, font: "Times New Roman", weight: "bold")[波利尼西亚学会。]
        #v(3pt)
        拟仿照著名的亚洲学会之宗旨与方式，成立以上述名称为名的学会。
        #v(2pt)
        “波利尼西亚”一词采广义，涵盖澳大利亚、新西兰、查塔姆群岛、波利尼西亚本部、美拉尼西亚、密克罗尼西亚、马来群岛及巴布亚及其原住民族。
        #v(2pt)
        拟议中的学会宗旨与方案如下，日后可作修改：——
        #v(2pt)
        1. 设立会员之间以及与专业和其他科学团体之间的通信期刊或通信委员会，刊载与学会宗旨相关的原创论文等。
        #v(1.5pt)
        2. 系统而细致地记录大洋洲各族群的语言、风俗习惯、传统、地形等的手段或工具。
        #v(1.5pt)
        3. 建立与本项工作有关的图书、小册子与期刊图书馆。
        #v(1.5pt)
        4. 建立各类武器与器具的博物馆，用以说明论文与通信。
        #v(1.5pt)
        5. 举行学会会议，宣读论文。
        #v(1.5pt)
        6. 每年或在期刊上刊载会员名单、地址及年度工作。
        #v(1.5pt)
        7. 入会费及年费各 10 先令，预付；或一次缴 5 英镑为终身会员——后者为终身委员会成员。
        #v(1.5pt)
        8. 任命不少于七名成员的常设委员会或理事会，管理事务并协助编辑与秘书。
        #v(1.5pt)
        9. 学会名称为“波利尼西亚学会”；总部设于新西兰惠灵顿；机关刊物为《波利尼西亚学会会刊》。
      ]
    }))
    // 右页
    place(top + left, dx: 10.1cm, dy: 0.5cm, block(width: 9.2cm, {
      set par(leading: 0.48em, spacing: 0pt)
      text(size: 6.4pt, font: serif, fill: inkc)[
        #v(6pt)
        10. 设会长一人、副会长两人及不少于十人的理事会，每年改选。
        #v(1.5pt)
        11. 所有会员年费 10 先令，须预付；委员会成员均获赠会刊等。
        #v(1.5pt)
        12. 学会至少每季度出版会刊；会刊年费 10 先令。若委员会认为必要，可向会刊撰稿人发行会刊以支付印刷费；会刊及学会开支由会刊销售支付。
        #v(1.5pt)
        13. 创办会刊列为学会方案的一部分，但不限于本学会会员。
        #v(1.5pt)
        14. 图书馆藏书由会员提供或视委员会酌定购买。
        #v(1.5pt)
        15. 委员会有权选举秘书与编辑，负责学会工作，并随时作出适当安排、设立委员会。
        #v(1.5pt)
        16. 所有会员年费 10 先令，会刊年费 10 先令；如未缴费，可暂停寄送会刊。
        #v(1.5pt)
        17. 章程与会刊须提交首次会员大会批准；委员会负责管理事务；年度大会按既定方式召开。
        #v(6pt)
        拟定的学会章程如下：
        #v(2pt)
        1. 本学会为非政治性学会。\
        2. 学会名称为波利尼西亚学会。\
        3. 宗旨：收集并记录波利尼西亚各族群的风俗习惯、语言等。\
        4. 总部设于新西兰惠灵顿。\
        5. 会费：年费 10 先令；终身会员 5 英镑。\
        6. 会刊：季刊，年费 10 先令。\
        7. 委员会有权拟定章程与细则。
        #v(8pt)
        S. 珀西·史密斯
        #v(3pt)
        新西兰惠灵顿蒂纳科里路 41 号，\
        1901 年 6 月 19 日
      ]
    }))
    // 右页下方及右侧的手写会员名单（草书小字）与金额数字
    let names = (
      ("Ref. Slade", 10.3cm, 7.6cm, 7.6pt, -8deg),
      ("C. A. Bennett", 10.35cm, 8.0cm, 7.6pt, -6deg),
      ("W. A. Chapple", 10.3cm, 8.4cm, 7.6pt, -5deg),
      ("G. A. Wright", 10.35cm, 8.8cm, 7.6pt, -4deg),
      ("W. R. A. Liggins", 10.3cm, 9.2cm, 7.6pt, -4deg),
      ("J. W. Joynt", 10.35cm, 9.6cm, 7.6pt, -3deg),
      ("R. B. Ross", 10.4cm, 10.0cm, 7.6pt, -3deg),
      ("J. P. Gribble", 10.35cm, 10.4cm, 7.6pt, -2deg),
    )
    for (nm, x, y, sz, ang) in names {
      place(top + left, dx: x, dy: y, text(size: sz, font: "Segoe Script", fill: rgb("#3a3a40"), rotate(ang, reflow: true, nm)))
    }
    let marks = ("1 0 0", "2 0 0", "1 0 0", "1 0 0", "1 0 0", "1 0 0", "1 0 0", "1 0 0")
    for (i, m) in marks.enumerate() {
      place(top + left, dx: 13.6cm, dy: (7.6 + i * 0.4) * 1cm, text(size: 6.6pt, font: serif, fill: rgb("#3a3a40"), rotate(-3deg, reflow: true, m)))
    }
    // 手写批注（右侧空白处的会员名单列）
    place(top + left, dx: 14.6cm, dy: 1.0cm, text(size: 9pt, font: "Segoe Script", fill: rgb("#55555a"), rotate(-84deg, reflow: true)[1 3 0 2 0 0]))
    place(top + left, dx: 17.6cm, dy: 2.2cm, text(size: 8pt, font: "Segoe Script", fill: rgb("#55555a"), rotate(-84deg, reflow: true)[2 0 0]))
  })

  rect(0, 0, 839, 1467, fill: rgb("#f1f1f0"))
  draw.content(P(839 / 2, 1467 / 2), anchor: "center", rotate(-90deg, reflow: true, scale(95%, reflow: true, sheet)))
})
