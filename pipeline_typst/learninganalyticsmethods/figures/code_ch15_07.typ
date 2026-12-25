// 原图：code/ch15_07.png（847×380px）；igraph 网络打印输出，重排为等宽文本（加宽页面避免折行）。
#set page(width: 360pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 7.2pt)
#show raw: set text(size: 7.2pt, font: "DejaVu Sans Mono")
#raw(block: true, "print(DLT1)
IGRAPH 97c4a14 DN-- 445 2529 --
+ attr: name (v/c), Facilitator (v/n), role1 (v/c), experience (v/n),
| experience2 (v/c), grades (v/c), location (v/c), region (v/c),
| country (v/c), group (v/c), gender (v/c), expert (v/c), connect
| (v/c), Timestamp (e/c), Discussion Title (e/c), Discussion Category
| (e/c), Parent Category (e/c), Category Text (e/c), Discussion
| Identifier (e/c), Comment ID (e/n), Discussion ID (e/n)
+ edges from 97c4a14 (vertex names):
[1] 360->444 356->444 356->444 344->444 392->444 219->444 318->444 4  ->444
[9] 355->356 355->444 4  ->444 310->444 248->444 150->444 19 ->310 216->19
[17] 19 ->444 19 ->4   217->310 385->444 217->444 393->444 217->19   256->219
+ ... omitted several edges")
