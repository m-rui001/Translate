// 原图：code/ch15_03.png（706×230px）；代码与 igraph 打印输出重排为等宽文本。
#set page(width: 254.16pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 7.8pt)
#show raw: set text(size: 7.8pt, font: "DejaVu Sans Mono")
#raw(block: true, "Net <- graph_from_data_frame(SNA_example1)
print(Net)
IGRAPH f3fa5a7 DN-- 6 9 --
+ attr: name (v/c)
+ edges from f3fa5a7 (vertex names):
[1] B->A C->B D->C E->D F->E B->D C->A A->C D->A")
