#import "template.typ": *
#show: book
#page(numbering: none, header: none, footer: none)[
  #align(center + horizon)[封面测试]
]
#counter(page).update(1)
#set page(numbering: "i")
#outline(title: [目录], depth: 2)
#pagebreak()
#list-of-figures()
#pagebreak()
#list-of-tables()
#set page(numbering: "1")
#counter(page).update(1)
#chapter-heading(1, [测试章节标题])
#sec-heading(2, [第一节 测试])
这是第一段正文，用来检查首行缩进与行距是否符合统一版式契约。这里再补充一些文字，让段落足够长以换行，从而观察第二行是否回到左边界。
#sec-heading(3, [第一小节])
#fig("1.1", [这是图注测试（照片来源：测试）。], "figures/fig_2.1.jpg", width-ratio: 72%)
#fig("1.2", [这是第二幅图注。], "figures/fig_6.5.jpg", width-ratio: 60%)
#tabblock("1.1", [表格测试], table(columns: 2, table.header([#thead[A]], [#thead[B]]), [a], [b]))
#chapter-heading(2, [第二章 测试])
#sec-heading(2, [第一节])
#fig("2.1", [图 2.1 测试。], "figures/fig_12.1.jpg", width-ratio: 78%)
#refitem[Abay, E. 2005. ‘The expansion of Early Transcaucasian Culture’. Altorientalische Forschung 32/1, 115–131.]
