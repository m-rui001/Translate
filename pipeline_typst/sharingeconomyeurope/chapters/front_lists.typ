#import "../template.typ": *

#pagebreak(weak: true)

== 图表目录

#let lentry(label, title, lbl) = {
  ([#label　#title], [#pg(lbl)])
}

#v(0.3em)
#align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 11.5pt, weight: "bold")[插图])
#v(0.4em)

#block(width: 100%, {
  set par(first-line-indent: 0pt, leading: 0.76em, justify: false, spacing: 0.4em)
  set text(size: 9.5pt)
  grid(columns: (1fr, auto), column-gutter: 0.7em, row-gutter: 0.42em,
    align: (left + top, right + top),
    ..lentry("图 16.1", "按职业划分的共享经济网站或应用程序使用者：2018 年与 2019 年比较", "fig16-1").flatten(),
    ..lentry("图 17.1", "阿尔巴尼亚主要共享经济部门 SWOT 分析", "fig17-1").flatten(),
    ..lentry("图 17.2", "协作经济有效性的四螺旋框架", "fig17-2").flatten(),
  )
})

#v(1.0em)
#align(center, text(font: ("Noto Sans SC", "Times New Roman"), size: 11.5pt, weight: "bold")[表格])
#v(0.4em)

#block(width: 100%, {
  set par(first-line-indent: 0pt, leading: 0.76em, justify: false, spacing: 0.4em)
  set text(size: 9.5pt)
  grid(columns: (1fr, auto), column-gutter: 0.7em, row-gutter: 0.42em,
    align: (left + top, right + top),
    ..lentry("表 2.1", "分析所纳入的文献清单", "tab2-1").flatten(),
    ..lentry("表 3.1", "共享经济公共政策中的相关议题", "tab3-1").flatten(),
    ..lentry("表 5.1", "欧盟 28 国按运输方式划分的分担率表现（%）", "tab5-1").flatten(),
    ..lentry("表 5.2", "2017 年欧盟 28 国按国家划分的陆路客运分担率", "tab5-2").flatten(),
    ..lentry("表 6.1", "点对点住宿给房客与房东带来的益处", "tab6-1").flatten(),
    ..lentry("表 7.1", "食品共享平台的三种主要“模型”", "tab7-1").flatten(),
    ..lentry("表 7.2", "城市食品共享的模式（附说明与示例）", "tab7-2").flatten(),
    ..lentry("表 9.1", "教育平台", "tab9-1").flatten(),
    ..lentry("表 9.2", "欧洲开放教育与共享资源示例", "tab9-2").flatten(),
    ..lentry("表 9.3", "欧洲开放与包容性共享倡议示例", "tab9-3").flatten(),
    ..lentry("表 9.4", "欧洲数据共享倡议示例", "tab9-4").flatten(),
    ..lentry("表 16.1", "2018 年与 2019 年共享经济网站或应用程序的使用情况", "tab16-1").flatten(),
    ..lentry("表 17.1", "阿尔巴尼亚按行业划分的共享经济示例", "tab17-1").flatten(),
  )
})
