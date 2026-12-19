#import "../template.typ": *

= 第 11 章　图像数据


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/chap13-colorLabelscellbodies.png", height: 8cm))
]


图像是丰富的数据来源。在本章中，我们将看到如何从图像中提取定量信息，以及如何利用统计方法来概括和理解这些数据。本章的目标是说明：上手处理图像数据并不难——只要你能驾驭基本的 R 环境，就可以开始处理图像了。话虽如此，本章并不是图像分析的通用入门。这个领域十分广阔，涉及信号处理、信息论、数学、工程学和计算机科学的诸多方面，已有一些优秀的著作对其作了系统性的概述。


我们将主要研究二维图像序列，尤其是细胞图像。我们将学习如何识别细胞的位置和形状，以及如何对所识别出的形状和模式的特征进行定量测量，例如大小、强度、颜色分布和相对位置。这些信息随后可用于下游分析：例如，我们可以比较不同条件下的细胞，比如在不同药物的作用下，或处于分化与生长的不同阶段；我们还可以测量图像中各对象之间的相互关系，例如它们倾向于聚集在一起还是相互排斥，或者某些特征是否往往在相邻对象之间共享，这可能预示着细胞间通讯。用遗传学的语言来说，这意味着我们可以把图像用作复杂表型，或用作多元数量性状。


本章不会涉及二维以上的图像分析：我们不考虑三维的分割与配准，也不考虑时间序列上的追踪。这些都是复杂的任务，需要专门的软件才能比我们在本章范围内所能搭建的做得更好。


高通量成像数据与基因组学中的其他高通量数据有相似之处。批次效应往往会产生影响，例如由于染色效率、照明条件或其他许多因素的变化。我们在实验设计和分析选择上需要采取适当的预防措施。原则上，图像的强度值可以用物理单位进行校准，例如对应于辐射能量或荧光团浓度；但在生物成像实践中并不总是这样做，或许也没有必要。更容易实现且明显有价值的是对图像空间维度的校准，即像素单位与实际距离之间的换算系数。


== 11.1　本章目标


在本章中，我们将：


- 学习如何在 R 中读取、写入和操作图像。
- 理解如何对图像应用滤波和变换。
- 综合运用这些技能进行分割和特征提取；我们将以细胞分割为例。
- 学习如何使用统计方法分析空间分布和空间依赖性。
- 了解空间点过程最基本的分布：齐次泊松过程。
- 判断你的数据是否符合这一基本假设，还是表现出聚集或排斥的证据。


== 11.2　读取图像


在 R 中处理图像的一个实用工具包是 Bioconductor 的 #strong[#link("https://bioconductor.org/packages/EBImage/")[EBImage];]; 包#raw("( Pau et al. 2010 )");。我们先读入一幅简单的图片来演示基本功能。


```r
library("EBImage")
imagefile = system.file("images", "mosquito.png", package = "MSMB")
mosq = readImage(imagefile)
```


#strong[#link("https://bioconductor.org/packages/EBImage/")[EBImage];]; 目前支持三种图像文件格式：#raw("jpeg");、#raw("png"); 和 #raw("tiff");。上面我们从 #strong[#link("https://bioconductor.org/packages/MSMB/")[MSMB];]; 包中加载了一幅示例图像。当你处理自己的数据时，不需要这个包，只需把文件名提供给 #raw("readImage"); 函数即可。正如你将在本章后面看到的，#raw("readImage"); 可以一次性读取多幅图像，并将它们组装成单个图像数据对象。为此，这些图像必须具有相同的尺寸和颜色模式。


#callout("warning", [问题 11.1])[
#strong[RBioFormats]; 包（可从 GitHub 获取：#link("https://github.com/aoles/RBioFormats")[https:\/\/github.com/aoles/RBioFormats];）提供了读写更多图像文件格式的功能。它支持多少种不同的文件格式？

]


#callout("note", [解答])[
参见 #strong[RBioFormats]; 包中 #raw("read.image"); 函数的手册页（注意它与 #raw("EBImage::readImage"); 不同），以及开放显微镜环境（The Open Microscopy Environment）网站上 Bio-Formats 项目的在线文档：#link("http://www.openmicroscopy.org/site/support/bio-formats5.5/supported-formats.html")[http:\/\/www.openmicroscopy.org/site/support/bio-formats5.5/supported-formats.html];。

]


== 11.3　显示图像


我们来将刚才读入的图像可视化。基本函数是 #raw("EBImage::display");。


```r
EBImage::display(mosq)
```


上面的命令会在你的网页浏览器的一个窗口中打开图像（浏览器由 #raw("getOption(\"browser\")"); 设定）。利用鼠标或键盘快捷键，你可以对图像进行放大和缩小、平移，并在多个图像帧之间循环切换。


另外，我们也可以通过调用 #raw("display"); 并指定参数 #raw("method = \"raster\"");，使用 R 内置的绘图功能来显示图像。此时图像会输出到当前设备。这样，我们就能将图像数据与其他绘图功能结合起来，例如添加文字标签。


```r
EBImage::display(mosq)
text(x = 85, y = 800, labels = "A mosquito", adj = 0, col = "orange", cex = 1.5)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-mosquito-1.jpeg", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.1　在佐治亚州迪凯特（Decatur）市郊区发现的一只死亡蚊子（图片来源：CDC / Janice Haney Carr）。]]
]


所得的图形如图 11.1 所示。与往常一样，R 设备中显示的图形可以使用 #strong[#link("https://cran.r-project.org/web/packages/base/")[base];]; R 的函数 #raw("dev.print"); 或 #raw("dev.copy"); 保存。


注意，我们也可以读取和查看彩色图像，见图 11.2。


```r
imagefile = system.file("images", "hiv.png", package = "MSMB")
hivc = readImage(imagefile)
```


```r
EBImage::display(hivc, method = "raster")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-hiv-1.jpeg", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.2　HIV-1 病毒颗粒从培养的淋巴细胞上出芽的扫描电子显微镜照片（图片来源：CDC / C. Goldsmith, P. Feorino, E.L. Palmer, W.R. McManus）。]]
]


此外，如果图像包含多个帧，可以通过指定函数参数 #raw("all = TRUE"); 将它们以网格排列的方式一次性全部显示出来（图 11.3），


```r
nuc = readImage(system.file("images", "nuclei.tif", package = "EBImage"))
EBImage::display(1 - nuc, all = TRUE)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-image-oneminus-1.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.3　来自 #strong[#link("https://bioconductor.org/packages/EBImage/")[EBImage];]; 包的四个细胞核图像的平铺显示。]]
]


或者我们也可以只查看单个帧，例如第二个帧。


```r
EBImage::display(1 - nuc, frame = 2)
```


#callout("warning", [问题 11.2])[
在图 11.3 的代码中，为什么我们要给 #raw("display"); 函数传入参数 #raw("1 - nuc");？如果直接显示 #raw("nuc"); 会是什么样子？

]


== 11.4　图像在 R 中是如何存储的？


我们先来确定这个图像对象的类，看看究竟发生了什么。


```r
class(mosq)
```


```
[1] "Image"
attr(,"package")
[1] "EBImage"
```


可以看到，这个对象的类是 #emph[Image];。这并不是 R 的基础类之一，而是由 #strong[#link("https://bioconductor.org/packages/EBImage/")[EBImage];]; 包定义的。我们可以通过帮助浏览器或输入 #raw("class ? Image"); 来进一步了解这个类。该类派生自 R 的基础类 #emph[array];，因此凡是能对 R 数组做的操作，都可以对 #emph[Image]; 对象进行；此外，它们还有一些额外的特性和行为#footnote[用 R 的术语来说，这些额外的特性称为#strong[槽（slots）];，而这些行为称为方法；方法是一种特殊的函数。];。


#callout("warning", [问题 11.3])[
如何查明一个 #emph[Image]; 对象有哪些槽，以及可以对它应用哪些方法？

]


#callout("note", [解答])[
类定义很容易获取，用 #raw("showClass(\"Image\")"); 即可访问。而要通过调用类似的 R 函数来找出所有适用于 #emph[Image]; 类的方法则相当麻烦；最好的办法是查阅该类的手册页，看看作者选择列出了哪些方法。

]


图像的维度可以用 #raw("dim"); 方法提取，就像对普通数组那样。


```r
dim(mosq)
```


```
[1] 1400  952
```


与普通数组的 #raw("hist"); 函数相比，#raw("hist"); 方法被重新定义了#footnote[用面向对象的术语来说，这叫做#emph[重载（overloaded）];。];：它使用了不同且可能更有用的默认设置（图 11.4）。


```r
hist(mosq)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-mosqhist-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.4　#raw("mosq"); 中像素强度的直方图。注意其取值范围在 0 到 1 之间。]]
]


如果我们想以 R #emph[数组];的形式直接访问数据矩阵，可以使用访问函数 #raw("imageData");。


```r
imageData(mosq)[1:3, 1:6]
```


```
          [,1]      [,2]      [,3]      [,4]      [,5]      [,6]
[1,] 0.1960784 0.1960784 0.1960784 0.1960784 0.1960784 0.1960784
[2,] 0.1960784 0.1960784 0.1960784 0.1960784 0.1960784 0.1960784
[3,] 0.1960784 0.1960784 0.2000000 0.2039216 0.2000000 0.1960784
```


只要输入对象的名称，就会打印出 #emph[Image]; 对象的一个有用摘要。


```r
mosq
```


```
Image 
  colorMode    : Grayscale 
  storage.mode : double 
  dim          : 1400 952 
  frames.total : 1 
  frames.render: 1 

imageData(object)[1:5,1:6]
          [,1]      [,2]      [,3]      [,4]      [,5]      [,6]
[1,] 0.1960784 0.1960784 0.1960784 0.1960784 0.1960784 0.1960784
[2,] 0.1960784 0.1960784 0.1960784 0.1960784 0.1960784 0.1960784
[3,] 0.1960784 0.1960784 0.2000000 0.2039216 0.2000000 0.1960784
[4,] 0.1960784 0.1960784 0.2039216 0.2078431 0.2000000 0.1960784
[5,] 0.1960784 0.2000000 0.2117647 0.2156863 0.2000000 0.1921569
```


现在我们来看看彩色图像。


```r
hivc
```


```
Image 
  colorMode    : Color 
  storage.mode : double 
  dim          : 1400 930 3 
  frames.total : 3 
  frames.render: 1 

imageData(object)[1:5,1:6,1]
     [,1] [,2] [,3] [,4] [,5] [,6]
[1,]    0    0    0    0    0    0
[2,]    0    0    0    0    0    0
[3,]    0    0    0    0    0    0
[4,]    0    0    0    0    0    0
[5,]    0    0    0    0    0    0
```


这两幅图像的区别在于它们的 #raw("colorMode"); 属性：#raw("mosq"); 的该属性为 #raw("Grayscale");，而 #raw("hivc"); 的为 #raw("Color");。这个属性有什么用呢？事实证明，在处理图像堆栈时它非常方便。如果 #raw("colorMode"); 为 #raw("Grayscale");，那么数组的第三维及更高维度会被视为独立的图像帧，例如对应于不同的 $z$ 位置、时间点、重复实验等。另一方面，如果 #raw("colorMode"); 为 #raw("Color");，则第三维被假定存放不同的颜色通道，只有第四维及更高维度（如果存在）才用于存放多个图像帧。在 #raw("hivc"); 中有三个颜色通道，分别对应我们照片的红、绿、蓝强度。不过这并非必然如此，颜色通道的数量可以是任意的。


#callout("warning", [问题 11.4])[
描述 R 是如何存储数据 #raw("nuc"); 的。

]


#callout("note", [解答])[
```r
nuc
```


```
Image 
  colorMode    : Grayscale 
  storage.mode : double 
  dim          : 510 510 4 
  frames.total : 4 
  frames.render: 4 

imageData(object)[1:5,1:6,1]
           [,1]       [,2]       [,3]       [,4]       [,5]       [,6]
[1,] 0.06274510 0.07450980 0.07058824 0.08235294 0.10588235 0.09803922
[2,] 0.06274510 0.05882353 0.07843137 0.09019608 0.09019608 0.10588235
[3,] 0.06666667 0.06666667 0.08235294 0.07843137 0.09411765 0.09411765
[4,] 0.06666667 0.06666667 0.07058824 0.08627451 0.08627451 0.09803922
[5,] 0.05882353 0.06666667 0.07058824 0.08235294 0.09411765 0.10588235
```


```r
dim(imageData(nuc))
```


```
[1] 510 510   4
```


我们看到总共有 4 个帧，对应于 4 幅独立的图像（#raw("frames.render");）。

]


== 11.5　将图像写入文件


按照上一节所见的数组表示形式直接把图像保存到磁盘，会导致文件很大——在大多数情况下，大得毫无必要。通常的做法是使用压缩算法来减少存储开销。图像压缩主要有两种类型#footnote[类似地，这对电影和音乐也同样成立。];：


- 无损压缩：可以从压缩文件中精确地重建原始图像数据。无损压缩的基本原则是：(i) 表示一个像素所用的比特数不超过实际需要（例如，#raw("mosq"); 图像的像素取值范围为 256 个灰度级，用 8 个比特即可表示，尽管 #raw("mosq"); 以 64 位数值格式存储它们#footnote[虽然这种方式在内存上有些浪费，但它与 R 其余部分的工作方式更为兼容，而且在现代计算机硬件上很少成为限制因素。];）；(2) 识别模式（比如你在上面打印的 #raw("mosq"); 和 #raw("hivc"); 像素值中看到的那种），并用简短得多的规则来代替它们。
- 有损压缩：与无损压缩相比，通过丢弃人眼几乎察觉不到的细节来获得进一步的节省。


采用无损压缩的存储格式的一个例子是 PNG#footnote[#link("https://en.wikipedia.org/wiki/Portable_Network_Graphics")[https:\/\/en.wikipedia.org/wiki/Portable\_Network\_Graphics];];，而有损压缩的一个例子则是 JPEG#footnote[#link("https://en.wikipedia.org/wiki/JPEG")[https:\/\/en.wikipedia.org/wiki/JPEG];]; 格式。虽然 JPEG 很适合保存你的假日照片，但存储科学图像时，最好采用无损格式。


我们从 PNG 格式的文件中读入了图像 #raw("hivc");，现在把它写出为 JPEG 文件。有损程度由 #emph[quality]; 参数指定，其取值在 1（最差）到 100（最佳）之间。


```r
output_file = file.path(tempdir(), "hivc.jpeg")
writeImage(hivc, output_file, quality = 85)
```


类似地，我们也可以把图像写成 #raw("TIFF"); 文件，并在多种压缩算法中进行选择（参见 #raw("writeImage"); 和 #raw("writeTiff"); 函数的手册页）。#strong[RBioFormats]; 包让你能够写入更多其他的图像文件格式。


#callout("warning", [问题 11.5])[
#raw("hivc"); 对象在 R 的内存中有多大？JPEG 文件有多大？一幅三通道、1600 万像素的图像预计会占用多少内存？

]


#callout("note", [解答])[
```r
object.size(hivc) |> format(units = "Mb")
```


```
[1] "29.8 Mb"
```


```r
(object.size(hivc) / prod(dim(hivc))) |> format() |> paste("per pixel")
```


```
[1] "8 bytes per pixel"
```


```r
file.info( output_file )$size
```


```
[1] 294904
```


```r
16 * 3 * 8
```


```
[1] 384
```

]


== 11.6　图像操作


既然我们已经知道图像在 R 中是以数字数组的形式存储的，那么操作图像的方法就显而易见了——简单的代数运算！例如，我们可以取原始图像（再次显示于图 11.5a），将其乘以 -1，把亮的区域变暗、暗的区域变亮（图 11.5b）。


```r
mosqinv = normalize(-mosq)
```


#callout("warning", [问题 11.6])[
函数 #raw("normalize"); 的作用是什么？

]


我们还可以通过乘法来调整对比度（图 11.5c），通过幂运算来调整伽马因子（图 11.5d）。


```r
mosqcont = mosq * 3
mosqexp = mosq ^ (1/3)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch11/fig-manip1-1.jpeg", width: 100%),
    image("../figures/ch11/fig-manip1-2.jpeg", width: 100%),
    image("../figures/ch11/fig-manip1-3.jpeg", width: 100%),
    image("../figures/ch11/fig-manip1-4.jpeg", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.5　原始蚊子图像（a）及三种不同的图像变换：（b）减法、（c）乘法、（d）幂变换。]]
]


此外，我们还可以用矩阵运算对图像进行裁剪、阈值化和转置（图 11.6）。


```r
mosqcrop   = mosq[100:438, 112:550]
mosqthresh = mosq > 0.5
mosqtransp = transpose(mosq)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch11/fig-manip5-1.png", width: 100%),
    image("../figures/ch11/fig-manip5-2.png", width: 100%),
    image("../figures/ch11/fig-manip5-3.png", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.6　另外三种图像变换：（a）裁剪、（b）阈值化、（c）转置。]]
]


#callout("warning", [问题 11.7])[
#raw("mosqthresh"); 是阈值化的结果，它是什么数据类型？

]


#callout("note", [解答])[
它是一个 #emph[Image]; 对象，其像素为二值，由一个 #emph[logical]; 类型的 R 数组表示。你可以在控制台中输入该对象的名称来查看它。


```r
mosqthresh
```


```
Image 
  colorMode    : Grayscale 
  storage.mode : logical 
  dim          : 1400 952 
  frames.total : 1 
  frames.render: 1 

imageData(object)[1:5,1:6]
      [,1]  [,2]  [,3]  [,4]  [,5]  [,6]
[1,] FALSE FALSE FALSE FALSE FALSE FALSE
[2,] FALSE FALSE FALSE FALSE FALSE FALSE
[3,] FALSE FALSE FALSE FALSE FALSE FALSE
[4,] FALSE FALSE FALSE FALSE FALSE FALSE
[5,] FALSE FALSE FALSE FALSE FALSE FALSE
```

]


#callout("warning", [问题 11.8])[
除了上面使用的 #raw("transpose"); 函数，我们是否也可以使用 R 的 #strong[#link("https://cran.r-project.org/web/packages/base/")[base];]; 包中的 #raw("t"); 函数？

]


#callout("note", [解答])[
在本例中，#raw("t(mosq)"); 和 #raw("transpose(mosq)"); 的取值恰好相同，但 #raw("transpose"); 更可取，因为它还能处理彩色图像和多帧图像。

]


== 11.7　空间变换


我们刚刚看到了一种空间变换——转置，但空间变换还有很多种，下面是一些例子：


```r
mosqrot   = EBImage::rotate(mosq, angle = 30)
mosqshift = EBImage::translate(mosq, v = c(100, 170))
mosqflip  = flip(mosq)
mosqflop  = flop(mosq)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch11/fig-flipflop-1.jpeg", width: 100%),
    image("../figures/ch11/fig-flipflop-2.jpeg", width: 100%),
    image("../figures/ch11/fig-flipflop-3.jpeg", width: 100%),
    image("../figures/ch11/fig-flipflop-4.jpeg", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.7　空间变换：(a) 旋转，(b) 平移，(c) 关于中央水平轴的反射（#raw("flip");），(d) 关于中央垂直轴的反射（#raw("flop");）。]]
]


在上面的代码中，函数 #raw("rotate");#footnote[这里我们以命名空间限定符 #raw("EBImage::"); 的形式调用该函数，以避免与 #strong[#link("https://cran.r-project.org/web/packages/spatstat/")[spatstat];]; 包命名空间中的同名函数混淆——稍后我们会加载该包。]; 将图像按给定角度顺时针旋转，#raw("translate"); 将图像按指定的二维向量平移（落到图像区域之外的像素会被裁掉，进入图像区域的像素被置为零）。函数 #raw("flip"); 和 #raw("flop"); 分别将图像关于中央水平轴和中央垂直轴作反射。这些运算的结果如图 11.7 所示。


== 11.8　线性滤波器


现在我们转向细胞生物学中的一个应用。我们加载 Laufer、Fischer 及其同事研究过的人类癌细胞图像 #raw("( Laufer et al. 2013 )");，如图 11.8 所示。


```r
imagefiles = system.file("images", c("image-DAPI.tif", "image-FITC.tif", "image-Cy3.tif"), package = "MSMB")
cells = readImage(imagefiles)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-LauferCells-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.8　人结肠癌细胞（HCT116）。四幅图像显示的是同一批细胞：最左边的图像对应细胞 DNA 的 DAPI 染色，第二幅对应针对 α-微管蛋白的免疫染色，第三幅对应肌动蛋白。它们以灰度图像形式显示。最右边的图像是将三幅图像作为 RGB 图像的颜色通道叠加而成（红色：肌动蛋白；绿色：α-微管蛋白；蓝色：DNA）。]]
]


#emph[Image]; 对象 #raw("cells"); 是一个大小为 340 $times$ 490 $times$ 3 的三维数组，其中最后一个维度表示有三帧独立的灰度图像。我们现在的目标是通过计算识别这些图像中的细胞，并对其进行定量刻画。这本身算不上什么宏大的目标，但请注意，Laufer 等人的数据集包含超过 690,000 幅图像，每幅图像有 2,048 $times$ 2,048 个像素。这里我们看到的只是其中的三幅，而且是从中裁剪出的一个小区域。一旦我们知道了如何实现上述目标，就可以把这种能力应用到如此大规模的图像集合上，那就不再是小目标了！


=== 11.8.1　插曲：图像的强度标度


不过，在开始真正的工作之前，我们需要先处理一个略显琐碎的数据转换问题。这当然并不罕见。让我们先查看这些图像的动态范围（即最小值和最大值）。


```r
apply(cells, 3, range)
```


```
      image-DAPI  image-FITC   image-Cy3
[1,] 0.001586938 0.002899214 0.001663233
[2,] 0.031204700 0.062485695 0.055710689
```


我们看到最大值都是远小于 1 的小数字。原因在于 #raw("readImage"); 函数识别出 #raw("TIFF"); 图像使用 16 位整数来表示每个像素，并按照 R 中数值变量的惯例，以双精度浮点数数组的形式返回数据——整数值（其理论范围为 0 到 $2^16 - 1 = 65535$）存储在浮点表示的尾数中，而指数的选取使得理论范围被映射到区间 $[ 0 \, 1 ]$。然而，用于生成这些图像的扫描仪只使用了低 11 或 12 位，这就解释了图像中最大值偏小的现象。我们可以将这些数据重新缩放，使其大致覆盖区间 $[ 0 \, 1 ]$，方法如下#footnote[函数 #raw("normalize"); 为图像的缩放提供了更灵活的接口。];。


```r
cells[,,1]   = 32 * cells[,,1]
cells[,,2:3] = 16 * cells[,,2:3]
apply(cells, 3, range)
```


```
     image-DAPI image-FITC  image-Cy3
[1,] 0.05078202 0.04638743 0.02661173
[2,] 0.99855039 0.99977111 0.89137102
```


我们可以记住，乘以 2 的倍数不会影响所存储数据的底层精度。


=== 11.8.2　通过平滑降噪


现在我们可以开始分析图像了。我们的第一个目标是对图像进行分割以识别单个细胞，因此可以先通过平滑处理去除图像中的局部伪影或噪声。一种直观的方法是在每个像素周围定义一个选定大小的窗口，并对窗口内的值取平均。将这一过程应用于所有像素之后，就得到了新的平滑图像。用数学语言可以表示为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
f^(*) ( x \, y ) = 1 / N sum_(s = - a)^a sum_(t = - a)^a f ( x + s \, y + t ) \,
$, text(size: 9pt)[(11.1)])]



其中 $f ( x \, y )$ 是位于位置 $x$ 处像素的值，$y$，$a$ 决定窗口大小，即每个方向上为 $2 a + 1$。$N = ( 2 a + 1 )^2$ 是参与平均的像素数，$f^(*)$ 是新的平滑图像。


更一般地，我们可以用加权平均来替代移动平均，即使用一个权重函数 $w$，该函数通常在窗口中点处权重最大（$s = t = 0$），然后向两侧边缘逐渐减小。


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
( w * f ) ( x \, y ) = sum_(s = - oo)^(+ oo) sum_(t = - oo)^(+ oo) w ( s \, t ) thin f ( x + s \, y + s )
$, text(size: 9pt)[(11.2)])]



为了记号上的方便，我们让求和范围从 $- oo$ 到 $oo$，尽管实际上由于 $w$ 只有有限个非零值，这些求和是有限的。事实上，我们可以把权重函数 $w$ 看作另一幅图像，而这种运算也被称为图像 $f$ 与 $w$ 的#emph[卷积];（convolution），用符号 $*$ 表示。在 #strong[#link("https://bioconductor.org/packages/EBImage/")[EBImage];]; 中，二维卷积由函数 #raw("filter2"); 实现，辅助函数 #raw("makeBrush"); 可用于生成权重函数 $w$。


```r
w = makeBrush(size = 51, shape = "gaussian", sigma = 7)
nucSmooth = filter2(getFrame(cells, 1), w)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-nucSmooth-1.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.9　#raw("nucSmooth");，即图像对象 #raw("cells"); 中 DNA 通道平滑后的版本（原始版本见图 11.8 最左侧的面板）。]]
]


#callout("warning", [问题 11.9])[
权重矩阵 #raw("w"); 是什么样的？

]


#callout("note", [解答])[
见图 11.10


```r
library("tibble")
library("ggplot2")
tibble(w = w[(nrow(w)+1)/2, ]) |>
  ggplot(aes(y = w, x = seq_along(w))) + geom_point()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-image-filter2-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.10　权重矩阵的中间一行，即 #raw("w[");26#raw(", ]");。]]
]

]


事实上，#raw("filter2"); 函数并不直接执行公式 11.2 中所示的求和运算，而是以数学上等价、计算上更高效的方式使用快速傅里叶变换。


公式 11.2 中的卷积是一种#emph[线性];运算，也就是说，对任意两幅图像 $f_1$、$f_2$ 以及任意两个数 $c_1$、$c_2$，都有 $w * ( c_1 f_1 + c_2 f_2 ) = c_1 w * f_1 + c_2 w * f_2$。线性滤波背后有着优美而强大的理论#raw("( Vetterli et al. 2014 )");。


接下来，我们使用比图 11.9 中用于演示的平滑带宽更小的带宽。对 DNA 通道使用 1 像素的 #raw("sigma");，对肌动蛋白和微管蛋白使用 3 像素。


```r
cellsSmooth = Image(dim = dim(cells))
sigma = c(1, 3, 3)
for(i in seq_along(sigma))
  cellsSmooth[,,i] = filter2( cells[,,i],
         filter = makeBrush(size = 51, shape = "gaussian",
                            sigma = sigma[i]) )
```


平滑后的图像减少了像素噪声，同时仍保留了所需的分辨率。


== 11.9　自适应阈值法


自适应阈值法的思想是，与我们在图 11.6b 中所做的直接阈值法相比，允许阈值在图像的不同区域取不同的值。这样就可以预先应对背景信号的空间依赖性，例如由照明不均匀或附近明亮物体产生的杂散信号所导致的背景变化。事实上，我们已经在图 11.3 右下角的图像中见过一个背景不均匀的例子。


我们的结肠癌图像（图 11.8）并没有这类伪影，但为了演示，我们用一个二维钟形函数 #raw("illuminationGradient"); 与图像相乘来模拟光照不均，该函数在中心处取值最大，向四周逐渐衰减（图 11.11）。


```r
py = seq(-1, +1, length.out = dim(cellsSmooth)[1])
px = seq(-1, +1, length.out = dim(cellsSmooth)[2])
illuminationGradient = Image(outer(py, px, function(x, y) exp(-(x^2 + y^2))))
nucBadlyIlluminated = cellsSmooth[,,1] * illuminationGradient
```


现在我们定义一个平滑窗口 #raw("disc");，其大小为 21 个像素，因此比我们要检测的细胞核更大，但与光照伪影的长度尺度相比又较小。我们用它来计算图像 #raw("localBackground");（见图 11.11 (c)）以及阈值化后的图像 #raw("nucBadThresh");。


```r
disc = makeBrush(21, "disc")
disc = disc / sum(disc)
localBackground = filter2(nucBadlyIlluminated, disc)
offset = 0.02
nucBadThresh = (nucBadlyIlluminated - localBackground > offset)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch11/fig-illumination-1.png", height: 6cm),
    image("../figures/ch11/fig-illumination-2.png", height: 6cm),
    image("../figures/ch11/fig-illumination-3.png", height: 6cm),
    image("../figures/ch11/fig-illumination-4.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.11　a：#raw("illuminationGradient");，一个在中心处取最大值、向四周衰减的函数，用于模拟图像中有时出现的光照不均。(b) #raw("nucBadlyIlluminated");，将 #raw("cellsSmooth"); 中的 DNA 通道与 #raw("illuminationGradient"); 相乘得到的图像。(c) #raw("localBackground");，使用带宽大于待检测目标的线性滤波器得到的结果。(d) #raw("nucBadThresh");，自适应阈值化的结果。尽管信号强度有所衰减，图像边缘处的细胞核仍被较好地识别出来。]]
]


在确认这一方法可行之后，我们对实际的（而非人为降质的）图像做同样的处理，因为后续步骤需要用到它。


```r
nucThresh = (cellsSmooth[,,1] - filter2(cellsSmooth[,,1], disc) > offset)
```


通过将每个像素的强度与由其局部邻域内的值确定的背景进行比较，我们假设目标在图像中分布相对稀疏，从而邻域内的信号分布由背景主导。对于我们图像中的细胞核，这一假设是合理的；在其他情形下，你可能需要采用不同的假设。我们这里所做的自适应阈值化使用的是线性滤波器 #raw("filter2");，因此相当于（加权的）局部平均。其他分布汇总量，例如中位数或较低的分位数，往往更可取，尽管其计算开销更大。对于局部中位数滤波，#strong[#link("https://bioconductor.org/packages/EBimage/")[EBimage];]; 提供了函数 #raw("medianFilter");。


== 11.10　二值图像的形态学操作


阈值化后的图像 #raw("nucThresh");（见图 11.12 左图）仍不令人满意。细胞核的边界略显粗糙，而且存在单像素级别的噪声。消除这些瑕疵的一种简单而有效的方法是形态学操作 #raw("( Serra 1983 )");。


给定一幅二值图像（取值例如为 0 和 1，分别表示背景像素和前景像素）以及一个二值掩膜#footnote[掩膜的一个例子是具有给定半径的圆，或者更准确地说，是与某个中心像素距离不超过一定范围的所有像素构成的集合。];（有时也称为结构元素），这些操作的工作方式如下。


- #raw("erode");：对每个前景像素，将掩膜套在其周围，如果掩膜下有任何像素属于背景，则将所有这些像素都设为背景。
- #raw("dilate");：对每个背景像素，将掩模套在其上，如果掩模下有任何像素属于前景，则将所有这些像素都设为前景。
- #raw("open");：先执行 #raw("erode");，再执行 #raw("dilate");。


我们也可以把这些操作看作滤波器，但与 11.8 节的线性滤波器不同，它们只作用于二值图像，而且不具有线性性。


让我们对图像应用形态学开运算。


```r
nucOpened = EBImage::opening(nucThresh, kern = makeBrush(5, shape = "disc"))
```


其效果很细微，你需要放大图 11.12 中的图像才能看出差异，但这一操作确实消除了二值图像中一些像素级的特征，而这些特征对我们的应用来说是不希望出现的。


== 11.11　将二值图像分割为多个对象


二值图像 #raw("nucOpened"); 表示将图像分割为前景像素和背景像素，但还没有分割成单个细胞核。我们可以更进一步，提取由相互连通的像素集合定义的各个对象。在 #strong[#link("https://bioconductor.org/packages/EBImage/")[EBImage];]; 中，有一个很方便的函数可以实现这一目的，即 #raw("bwlabel");。


```r
nucSeed = bwlabel(nucOpened)
table(nucSeed)
```


```
nucSeed
     0      1      2      3      4      5      6      7      8      9     10 
155408    511    330    120    468    222    121    125    159    116    520 
    11     12     13     14     15     16     17     18     19     20     21 
   115    184    179    116    183    187    303    226    164    309    194 
    22     23     24     25     26     27     28     29     30     31     32 
   148    345    287    203    379    371    208    222    320    443    409 
    33     34     35     36     37     38     39     40     41     42     43 
   493    256    169    225    376    214    228    341    269    119    315 
```


该函数返回一个整数值图像 #raw("nucSeed");，其中 0 表示背景，1 到 43 的数字则对识别出的不同对象进行编号。


#callout("warning", [问题 11.10])[
上表中的数字是什么？

]


#callout("note", [解答])[
它们对应于每个对象的面积（以像素为单位）。我们可以利用这一信息，去除与预期相比过大或过小的对象。

]


要可视化这类图像，函数 #raw("colorLabels"); 很方便，它将（灰度）整数图像转换为彩色图像，为每个对象使用互不相同且任意选取的颜色。


```r
EBImage::display(colorLabels(nucSeed))
```


结果如图 11.12 中间面板所示。结果已经相当令人鼓舞，不过我们仍能发现两类错误：


- 一些相邻的对象没有被正确地分开。
- 一些对象内部含有孔洞。


事实上，我们可以通过调整圆盘尺寸以及 11.9 节中的参数 #raw("offset"); 来改变这些情况出现的频率：把偏移量调高，可以降低两个相邻对象相互接触、从而被 #raw("bwlabel"); 视为同一个对象的概率；但另一方面，这也会导致更多、更大的孔洞。调低偏移量则效果相反。


分割是一个内容丰富、种类多样的研究与工程领域，在图像分析和机器学习社区中拥有大量文献、软件工具 #raw("( Schindelin et al. 2012 ; Chaumont et al. 2012 ; Carpenter et al. 2006 ; Held et al. 2010 )"); 和实践经验。针对给定任务应采用何种方法，很大程度上取决于数据和所研究的问题，并不存在普遍最优的方法。通常甚至连获取用于评估分析结果的“真值”或“金标准”都很困难——依赖对少量精选图像的人工标注并不罕见。尽管可选方案多得令人眼花缭乱，但上手并不难，我们不必害怕从一个简单的方案开始，然后逐步加以改进。改进通常可以来自那些允许纳入更多先验知识的方法，例如待识别对象的预期形状、大小以及对象之间的关系。


对于高通量图像的统计分析，我们可以满足于一个简单的方法：它不依赖太多参数或假设，得到的结果也许并非最优，但快速且足够好 #raw("( Rajaram et al. 2012 )");。本着这种精神，让我们就用现有的结果继续。我们生成一个宽松的前景掩膜，它肯定覆盖所有细胞核染色区域，尽管也覆盖了细胞核之间的一些区域。为此，我们只需再应用一次不那么严格的自适应阈值分割。


```r
nucMask = cellsSmooth[,,1] - filter2(cellsSmooth[,,1], disc) > 0
```


然后应用另一种形态学操作 #raw("fillHull");，它会填充被前景像素包围的孔洞。


```r
nucMask = fillHull(nucMask)
```


为了改进 #raw("nucSeed");，我们现在可以将其分割出的对象进行#emph[传播];（propagate），直到它们填满由 #raw("nucMask"); 定义的掩膜。在掩膜连通的地方，细胞核之间的边界可以通过 Voronoi 剖分来绘制，该功能由函数 #raw("propagate"); 实现，我们将在下一节中解释。


```r
nuclei = propagate(cellsSmooth[,,1], nucSeed, mask = nucMask)
```


结果显示在图 11.12 最右侧的面板中。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch11/fig-morphop-1.png", height: 6cm),
    image("../figures/ch11/fig-morphop-2.png", height: 6cm),
    image("../figures/ch11/fig-morphop-3.png", height: 6cm),
    image("../figures/ch11/fig-morphop-4.png", height: 6cm),
    image("../figures/ch11/fig-morphop-5.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.12　细胞核分割的各个步骤。从 (a) 到 (e)：#raw("nucThresh");、#raw("nucOpened");、#raw("nucSeed");、#raw("nucMask");、#raw("nuclei");。]]
]


== 11.12　Voronoi 镶嵌（Voronoi tessellation）


当我们有一组种子点（或区域），并希望对它们之间的空间进行划分，使得空间中的每个点都被分配给离它最近的种子时，Voronoi 镶嵌就非常有用。由于这是一个直观而强大的思想，我们将在本节中对其进行简要的延伸讨论。让我们来看一个基本的例子。我们使用图像 #raw("nuclei"); 作为种子。调用函数 #raw("propagate"); 时，还需要指定另一幅图像：目前我们只提供一个全为零的平凡图像，并将参数 #raw("lambda"); 设为一个较大的正值（稍后我们会回过头来解释这些选择）。


```r
zeros        = Image(dim = dim(nuclei))
voronoiExamp = propagate(seeds = nuclei, x = zeros, lambda = 100)
voronoiPaint = paintObjects(voronoiExamp, 1 - nucOpened)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-voronoiPaint-1.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.13　Voronoi 分割的示例，由灰色线条标示，以细胞核（黑色区域标示）作为种子。]]
]


#callout("warning", [问题 11.11])[
如何从镶嵌结果中选取分割单元？

]


#callout("note", [解答])[
上述调用 #raw("propagate"); 的结果 #raw("voronoiExamp"); 只是一幅由整数构成的图像，其数值标示了不同的分割区域。


```r
head(table(voronoiExamp))
```


```
voronoiExamp
   1    2    3    4    5    6 
5645 4735  370 5964 3333 1377 
```


```r
ind = which(voronoiExamp == 13, arr.ind = TRUE)
head(ind, 3)
```


```
     row col
[1,] 112 100
[2,] 113 100
[3,] 114 100
```

]


结果如图 11.13 所示。这看起来很有意思，但也许还不如图 11.12 中的图像 #raw("nuclei"); 那样有用。我们注意到，上面给出的 Voronoi 镶嵌的基本定义允许两种推广：


- 默认情况下，我们所划分的空间是完整的矩形图像区域——但实际上我们可以把自己限制在任意子空间内。这类似于寻找每个点到最近种子的最短距离时，不是在简单的平坦地形上，而是在一个散布着湖泊与河流（无法穿越）的地形上，因此所有路径都必须保持在陆地上。#raw("propagate"); 通过其 #raw("mask"); 参数支持这种推广。
- 默认情况下，我们把空间看作是平坦的——但实际上它可能有山丘和峡谷，使得地形中两点之间的距离不仅取决于它们的 $x$ 和 $y$ 位置，还取决于两者之间沿 $z$ 方向的上下起伏。我们可以把 $z$ 想象成“海拔高度”。你可以通过 #raw("propagate"); 的 #raw("x"); 参数来指定这样的地形。


从数学上讲，我们可以说，不再是简单的默认情形（一个平坦的矩形或图像，其上定义欧氏度量），而是在一个具有特殊形状和特殊度量的黎曼流形上进行 Voronoi 分割。让我们用 $x$ 和 $y$ 表示图像的列坐标和行坐标，用 $z$ 表示海拔高度。对于由坐标 $( x \, y \, z )$ 和 $( x + upright("d") x \, y + upright("d") y \, z + upright("d") z )$ 定义的两个相邻点，它们之间的距离 $upright("d") s$ 就不再由 2D 图像上通常的欧氏度量给出，


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("d") s^2 = upright("d") x^2 + upright("d") y^2
$, text(size: 9pt)[(11.3)])]



而是由下式给出：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("d") s^2 = frac(2, lambda + 1) [lambda (upright("d") x^2 + upright("d") y^2) + upright("d") z^2] \,
$, text(size: 9pt)[(11.4)])]



其中参数 $lambda$ 是一个实数 $gt.eq 0$。为了理解这一点，让我们来看几个重要的情形：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
lambda = 1 : & quad upright("d") s^2 = upright("d") x^2 + upright("d") y^2 + upright("d") z^2\

lambda = 0 : & quad upright("d") s^2 = 2 thin upright("d") z^2\

lambda arrow.r oo : & quad upright("d") s^2 = 2 (upright("d") x^2 + upright("d") y^2)\
$, text(size: 9pt)[(11.5)])]



当 $lambda = 1$ 时，该度量退化为各向同性的欧氏度量，也就是说，沿 $z$ 方向的移动与沿 $x$ 或 $y$ 方向的移动同样“昂贵”或“遥远”。在 $lambda = 0$ 的极端情形下，只有沿 $z$ 方向的移动才起作用，而横向移动（沿 $x$ 或 $y$ 方向）对距离没有贡献。在另一个极端情形 $lambda arrow.r oo$ 中，只有横向移动起作用，而沿 $z$ 方向的移动则是“免费”的。相距较远的点之间的距离，可以通过沿它们之间最短路径对 $upright("d") s$ 求和得到。参数 $lambda$ 为横向移动（沿 $x$ 和 $y$ 轴）与纵向移动之间的相对权重提供了一个方便的控制手段。直观地说，如果你把自己想象成这样一片地形中的徒步者，通过选择 $lambda$，你可以指定自己愿意为翻越一座山而爬上爬下多少，还是宁愿绕着它走。在本节开头调用 #raw("propagate"); 时使用 #raw("lambda = 100");，这个值实际上相当于无穷大，因此我们处于式 11.5 的第三种边界情形。


就细胞分割而言，这些思想由 Thouis Jones 等人提出#raw("( Jones et al. 2005 ; Carpenter et al. 2006 )");，他们还编写了 #raw("propagate"); 所使用的高效算法。


#callout("tip", [任务])[
尝试使用不同的 $lambda$ 值，观察其效果。

]


== 11.13　分割细胞体


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-histcellbody-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.14　#raw("cellsSmooth"); 中肌动蛋白通道取对数后的直方图。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-histcellbody-2-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.15　图 11.14 的局部放大。]]
]


为了在图像中确定细胞质区域的掩模，我们来探索另一种阈值选取方法，这次使用全局阈值，即通过对数据拟合一个混合模型来求得。直方图显示了肌动蛋白图像中像素强度的分布。我们在对数尺度上观察数据，并在图 11.15 中放大到大部分数据所在的区域。


```r
hist(log(cellsSmooth[,,3]) )
hist(log(cellsSmooth[,,3]), xlim = -c(3.6, 3.1), breaks = 300)
```


观察大量图像的这些直方图后，我们可以为分割目的建立如下模型：#emph[Image]; #raw("cells"); 细胞质通道中的信号是两个分布的混合：一个对数正态背景，以及一个前景分布——后者形状未指定、相当平坦，但与背景基本不重叠#footnote[这是第 4 章中混合模型相关思想的一个应用。];。此外，大多数像素来自背景。于是，我们可以利用半幅众数（half range mode，由 #strong[#link("https://bioconductor.org/packages/genefilter/")[genefilter];]; 包实现）以及位于众数左侧数值的均方根，来稳健地估计对数正态成分的位置和宽度参数。


```r
library("genefilter")
bgPars = function(x) {
  x    = log(x)
  loc  = half.range.mode( x )
  left = (x - loc)[ x < loc ]
  wid  = sqrt( mean(left^2) )
  c(loc = loc, wid = wid, thr = loc + 6*wid)
}
cellBg = apply(cellsSmooth, MARGIN = 3, FUN = bgPars)
cellBg
```


```
           [,1]        [,2]        [,3]
loc -2.90176965 -2.94427499 -3.52191681
wid  0.00635322  0.01121337  0.01528207
thr -2.86365033 -2.87699477 -3.43022437
```


该函数将阈值定义为位置 #raw("loc"); 加上 6 倍宽度 #raw("wid");#footnote[这里选择数字 6 是比较随意的；我们可以通过估计两个混合成分的权重，并根据混合模型的后验概率将每个像素分配到前景或背景，从而使阈值的选择更加客观。更先进的分割方法则认识到这本质上是一个分类问题，会引入额外的特征和更复杂的分类器来区分前景和背景区域（例如 #raw("( Berg et al. 2019 )");）。];。


```r
hist(log(cellsSmooth[,,3]), xlim = -c(3.6, 3.1), breaks = 300)
abline(v = cellBg[c("loc", "thr"), 3], col = c("brown", "red"))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-histcellbody-3-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.16　与图 11.15 相同，但用竖线标出了 #raw("loc"); 和 #raw("thr");。]]
]


现在我们可以将 #raw("cytoplasmMask"); 定义为以下像素的并集：在肌动蛋白或微管蛋白图像中高于阈值的像素，以及在图像 #raw("nuclei"); 中已被归类为细胞核的像素。


```r
cytoplasmMask = (cellsSmooth[,,2] > exp(cellBg["thr", 2])) |
       nuclei | (cellsSmooth[,,3] > exp(cellBg["thr", 3]))
```


结果如图 11.17 左图所示。为了定义细胞体，我们现在只需在这个掩膜内，利用 11.12 节中基于 Voronoi 镶嵌的传播算法，对细胞核分割结果进行扩展。该方法确保每个细胞核恰好对应一个细胞体，并且细胞体的勾画方式在细胞形状的紧凑性与图像中肌动蛋白和 $alpha$-微管蛋白强度信号的贴合之间达成折中。用 #raw("propagate"); 算法的术语来说，距离度量 11.4 中的 $x$ 和 $y$ 分量使细胞形状保持紧凑，而肌动蛋白信号则用于 $z$ 分量。$lambda$ 控制二者之间的权衡。


```r
cellbodies = propagate(x = cellsSmooth[,,3], seeds = nuclei,
                       lambda = 1.0e-2, mask = cytoplasmMask)
```


作为 #raw("colorLabel"); 图的另一种呈现方式，我们还可以使用 #raw("paintObjects"); 函数将细胞核和细胞体的分割结果叠加显示在原始图像之上；下面计算得到的图像 #raw("nucSegOnNuc");、#raw("nucSegOnAll"); 和 #raw("cellSegOnAll"); 显示于图 11.17 的中图至右图。


```r
cellsColor = EBImage::rgbImage(red   = cells[,,3],
                               green = cells[,,2],
                               blue  = cells[,,1])
nucSegOnNuc  = paintObjects(nuclei, tgt = EBImage::toRGB(cells[,,1]), col = "#ffff00")
nucSegOnAll  = paintObjects(nuclei,     tgt = cellsColor,    col = "#ffff00")
cellSegOnAll = paintObjects(cellbodies, tgt = nucSegOnAll,   col = "#ff0080")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch11/fig-cellbodies-1.png", height: 6cm),
    image("../figures/ch11/fig-cellbodies-2.png", height: 6cm),
    image("../figures/ch11/fig-cellbodies-3.png", height: 6cm),
    image("../figures/ch11/fig-cellbodies-4.png", height: 6cm),
    image("../figures/ch11/fig-cellbodies-5.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.17　细胞体分割的各个步骤。(a-d) 依次为：#raw("cytoplasmMask");、#raw("cellbodies");（蓝色：DAPI，红色：肌动蛋白，绿色：α-微管蛋白）、#raw("nucSegOnNuc");、#raw("nucSegOnAll");、#raw("cellSegOnAll");。]]
]


== 11.14　特征提取


现在我们有了分割结果 #raw("nuclei"); 和 #raw("cellbodies"); 以及原始图像数据 #raw("cells");，就可以为每个细胞计算各种描述符（即特征）。我们在 11.11 节的开头已经看到如何使用 R 基础包的函数 #raw("table"); 来确定对象的总数和大小。现在让我们更进一步，计算分割出的细胞核中 DAPI 信号的平均强度（#raw("cells[,,1]");）、分割出的细胞核中肌动蛋白的平均强度（#raw("cells[,,3]");），以及细胞体中肌动蛋白的平均强度。


```r
meanNucInt       = tapply(cells[,,1], nuclei, mean)
meanActIntInNuc  = tapply(cells[,,3], nuclei, mean)
meanActIntInCell = tapply(cells[,,3], cellbodies, mean)
```


我们可以用两两散点图将这些特征可视化（图 11.18）。可以看到它们彼此相关，不过每个特征也携带着各自独立的信息。


```r
library("GGally")
ggpairs(tibble(meanNucInt, meanActIntInNuc, meanActIntInCell))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-pairsint-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.18　每个细胞强度描述符的两两散点图。]]
]


再多花些功夫，我们还可以计算更复杂的汇总统计量——例如细胞核面积与细胞体面积之比；或者每个细胞体中不同荧光信号的熵、互信息和相关性，作为对细胞形态或多或少抽象的度量。例如，这类度量可用于检测药物诱导的细胞结构的细微变化。


虽然像上面 #raw("tapply"); 表达式那样使用基础 R 的惯用写法来完成这些计算既简单又直观，但 #strong[#link("https://bioconductor.org/packages/EBImage/")[EBImage];]; 包还提供了函数 #raw("computeFeatures");，它能高效地计算文献中常用的一大类特征（开创性文献见 #raw("Boland and Murphy. ( 2001 )");）。关于该函数的详细信息见其手册页，一个应用实例在 #strong[#link("https://bioconductor.org/packages/HD2013SGI/")[HD2013SGI];]; 包的 vignette 中有完整讲解。下面，我们使用细胞核分割（#raw("nuclei");）从 DAPI 通道、使用细胞体分割（#raw("cytoplasmRegions");）从肌动蛋白和微管蛋白通道，为每个细胞计算强度、形状和纹理特征。


```r
F1 = computeFeatures(nuclei,     cells[,,1], xname = "nuc",  refnames = "nuc")
F2 = computeFeatures(cellbodies, cells[,,2], xname = "cell", refnames = "tub")
F3 = computeFeatures(cellbodies, cells[,,3], xname = "cell", refnames = "act")
dim(F1)
```


```
[1] 43 89
```


#raw("F1"); 是一个 43 行（每行对应一个细胞）89 列的矩阵，每一列对应一个计算得到的特征。


```r
F1[1:3, 1:5]
```


```
  nuc.0.m.cx nuc.0.m.cy nuc.0.m.majoraxis nuc.0.m.eccentricity nuc.0.m.theta
1   119.5523   17.46895          44.86819            0.8372059     -1.314789
2   143.4511   15.83709          26.15009            0.6627672     -1.213444
3   336.5401   11.48175          18.97424            0.8564444      1.470913
```


列名编码了特征的类型，以及计算该特征时所用的颜色通道和分割掩膜。现在，我们可以使用多元分析方法——比如第 5、7 和 9 章中介绍的那些——来完成许多不同的任务，例如


- 检测细胞亚群（聚类）
- 将细胞归类到预先定义的细胞类型或表型（分类）
- 考察亚群或细胞类型的绝对或相对频率在对应不同生物学条件的图像之间是否存在差异


除了这些“通用”的机器学习任务之外，我们还掌握细胞的空间位置信息，接下来我们将探索在分析中利用这些信息的一些方法。


#callout("tip", [任务])[
使用探索性的多元分析方法对矩阵 #raw("F1");、#raw("F2");、#raw("F3"); 进行可视化：主成分分析、热图。那些“离群”细胞有什么特别之处？

]


== 11.15　空间统计：点过程


在前几节中，我们介绍了如何利用细胞图像提取它们的位置以及各种形状和形态特征。现在我们将探索位置的空间分布。为了获得有趣的数据来研究，我们将更换数据集，考察乳腺癌淋巴结活检数据。


=== 11.15.1　案例研究：免疫细胞与癌细胞之间的相互作用


淋巴结作为一种免疫过滤器，对被称为淋巴液的体液发挥作用。抗原在淋巴回流进入循环之前，会在淋巴结中被过滤掉。淋巴结遍布全身，主要由 T 细胞、B 细胞、树突状细胞和巨噬细胞组成。淋巴结引流我们大部分组织的液体。乳房的淋巴管通常先引流至某一个淋巴结，然后再经由腋下其余的淋巴结继续引流。这第一个淋巴结被称为#emph[前哨];淋巴结。与脾脏类似，捕获抗原的巨噬细胞和树突状细胞会将这些外来物质呈递给 T 细胞和 B 细胞，从而启动免疫应答。


T 淋巴细胞通常被分为两个主要亚群，它们在功能和表型上都不相同。


- CD4+ T 细胞，即 T 辅助细胞：它们是免疫调节中至关重要的协调者。T 辅助细胞的主要功能是通过分泌特异性因子来增强或强化免疫应答，这些因子能激活其他白细胞以对抗感染。
- CD8+ T 细胞，即 T 杀伤/抑制细胞：这些细胞在直接杀伤某些肿瘤细胞、病毒感染细胞以及有时寄生虫方面发挥重要作用。CD8+ T 细胞对免疫应答的下调也很重要。


这两类 T 细胞都遍布全身。它们通常依赖次级淋巴器官（淋巴结和脾脏）作为发生活化的场所。


树突状细胞，即 CD1a 细胞，是一类抗原呈递细胞，它们对抗原进行加工并将肽段呈递给 T 细胞。


细胞的分型可以通过用蛋白质抗体对细胞进行染色来实现，这些抗体能提供特异性的标记。例如，不同类型的免疫细胞表达不同的蛋白质，这些蛋白质大多位于细胞膜上。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/SixPanelsLymphsmall.jpg", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.19　对一个肿大淋巴结的活检显示包膜完整、淋巴窦闭塞（左上面板，苏木精-伊红染色，原始放大倍数 $times$ 100）。浸润物由小淋巴细胞、巨噬细胞和浆细胞混合组成（右上面板，苏木精-伊红染色，原始放大倍数 $times$ 400）。浸润物由 CD3 阳性 T 细胞（包括 CD4 和 CD8 阳性细胞）与 CD20 阳性 B 细胞混合组成。大量巨噬细胞也呈 CD4 阳性。（来源：Hurley et al., Diagnostic Pathology (2008) 3:13）]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/testscan_1_2_RGB99-4525D.jpg", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.20　一张染色后的淋巴结图像；该图像是 #raw("brcalymphnode"); 中空间数据的基础。]]
]


我们来看 #raw("Setiadi et al. ( 2010 )"); 的数据。作者使用 #emph[GemIdent]; #raw("( Holmes et al. 2009 )"); 分割方法对图 11.20 所示的图像进行分割后，获得了图像中所有细胞的坐标和类型。我们把这类数据称为#emph[标记点过程];，它可以看作一个包含 3 列的简单表格。


```r
library("readr")
library("dplyr")
cellclasses = c("T_cells", "Tumor", "DCs", "other_cells")
brcalymphnode = lapply(cellclasses, function(k) {
    read_csv(file.path("..", "data", sprintf("99_4525D-%s.txt", k))) |>
    transmute(x = globalX, y = globalY, class = k)
}) |> bind_rows() |> mutate(class = factor(class))

brcalymphnode
```


```
# A tibble: 209,462 × 3
       x     y class  
   <dbl> <dbl> <fct>  
 1  6355 10382 T_cells
 2  6356 10850 T_cells
 3  6357 11070 T_cells
 4  6357 11082 T_cells
 5  6358 10600 T_cells
 6  6361 10301 T_cells
 7  6369 10309 T_cells
 8  6374 10395 T_cells
 9  6377 10448 T_cells
10  6379 10279 T_cells
# ℹ 209,452 more rows
```


```r
table(brcalymphnode$class)
```


```

        DCs other_cells     T_cells       Tumor 
        878       77081      103681       27822 
```


可以看到，其中有超过 100,000 个 T 细胞、约 28,000 个肿瘤细胞，而树突状细胞只有几百个。我们来绘制这些细胞的 $x$ 坐标和 $y$ 坐标（图 11.21）。


```r
ggplot(filter(brcalymphnode, class %in% c("T_cells", "Tumor")),
   aes(x = x, y = y, col = class)) + geom_point(shape = ".") +
   facet_grid( . ~ class) + guides(col = "none")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-brcalntcells-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.21　#raw("brcalymphnode"); 中 T 细胞和肿瘤细胞在 $x$ 和 $y$ 位置上的散点图。这些位置坐标是通过对图 11.20 的高分辨率版本运行分割算法得到的。T 细胞图中有些矩形区域明显为空，这可能是由于合成图像中相应的图像瓦片缺失，或者未被分析。]]
]


#callout("warning", [问题 11.12])[
比较图 11.20 和图 11.21。为什么两者的 $y$ 轴方向彼此相反？

]


#callout("note", [解答])[
图 11.20 遵循图像数据的惯例，原点位于图像的左上角；而图 11.21 遵循笛卡尔坐标图的惯例，原点位于左下角。

]


为了使用 #strong[#link("https://cran.r-project.org/web/packages/spatstat/")[spatstat];]; 包的功能，最好把 #raw("brcalymphnode"); 中的数据转换成一个 #emph[ppp]; 类的对象；我们通过调用同名函数来实现。


```r
library("spatstat")
```


```r
ln = with(brcalymphnode, ppp(x = x, y = y, marks = class, 
                             xrange = range(x), yrange = range(y)))
ln
```


```
Marked planar point pattern: 209462 points
Multitype, with levels = DCs, other_cells, T_cells, Tumor 
window: rectangle = [3839, 17276] x [6713, 23006] units
```


#emph[ppp]; 对象用于表示#strong[空间点过程];的实现，也就是位于某个数学空间中的一组孤立点；在我们的例子中，如上所示，这个空间是一个二维矩形，涵盖了 $x$ 和 $y$ 坐标的取值范围。此外，这些点还可以带有某些属性作为#emph[标记];。在 #raw("ln"); 中，标记就是因子变量 #raw("class");。更一般地，标记也可以是若干属性、时间或定量数据。带标记的点过程与图像有相似之处，不过前者的点可以位于空间中的任意位置，而图像中的像素则以规则的矩形方式覆盖整个空间。


=== 11.15.2　凸包


上文我们（隐式地）把点过程限制在一个矩形内。实际上，由于组织切片形状的限制，数据生成过程受到的约束更强。我们可以对此进行近似，从这些点的凸包#footnote[你可以使用 #raw("str(cvxhull)"); 查看这个 S3 对象的内部结构。];计算出更紧凑的区域。


```r
cvxhull = convexhull.xy(cbind(ln$x, ln$y))
ggplot(as_tibble(cvxhull$bdry[[1]]), aes(x = x, y = y)) +
  geom_polygon(fill = NA, col = "black") + geom_point() + coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-convhull-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.22　描述 #raw("ln"); 中各点凸包的多边形。]]
]


我们可以在图 11.22 中看到这个多边形，然后再次调用 #raw("ppp");，这次带上该多边形。


```r
ln = with(brcalymphnode, ppp(x = x, y = y, marks = class, 
                             poly = cvxhull$bdry[[1]]))
ln
```


```
Marked planar point pattern: 209462 points
Multitype, with levels = DCs, other_cells, T_cells, Tumor 
window: polygonal boundary
enclosing rectangle: [3839, 17276] x [6713, 23006] units
```


=== 11.15.3　定义点过程空间的其他方法


我们并非必须使用凸包来定义点过程所在的空间。另一种做法是向 #raw("ppp"); 提供一个图像掩膜，基于先验知识来定义空间；或者对采样点进行密度估计，只识别点密度足够高的区域，从而忽略零星的离群点。在分析空间点过程时，这类选择是分析者工作的一部分。


== 11.16　一阶效应：强度


空间统计学最基本的问题之一是：相邻的点是否存在“聚类”，也就是说，它们是否比“随机”情况下预期的那样彼此更近，以及接近到什么程度；或者恰恰相反，它们是否表现出相互排斥的趋势。这类问题有很多可以应用的例子，例如


- 一个城市内的犯罪模式，
- 一个国家内的疾病分布模式，
- 一个区域内的土壤测量数据。


通常不难找到这些模式存在的原因：好社区与坏社区、生活方式或环境暴露的局部差异、土壤共同的地质历史。有时也可能存在使观测到的事件相互吸引或排斥的机制——比如社区中那句老话所说的“破窗效应”，或者许多类型的细胞倾向于紧贴其他细胞的特性。


细胞的例子表明，空间聚类（或反聚类）可能依赖于对象的属性（用空间点过程的专业术语来说，即“标记”）。它还表明，答案可能取决于所考虑的长度尺度。即使细胞相互吸引，它们也有有限的大小，不能占据同一空间。因此它们之间会存在某个最小距离，在这个尺度上它们实质上是相互排斥的，而在更远的距离上则是相互吸引的。


为了更定量地处理这些问题，我们需要为“随机”情况下的预期定义一个概率模型。我们来数一下落在某个子区域内的点的数目，比如以点 $p = ( x \, y )$ 为中心、面积为 $a$ 的圆；记这个数目为 $N ( p \, a )$#footnote[与往常一样，我们用大写记号 $N ( p \, a )$ 表示随机变量，用小写 $n ( p \, a )$ 表示它的实现值或样本。];。$N$ 的均值和协方差给出了一阶和二阶性质。一阶性质就是该过程的强度：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
lambda ( p ) = lim_(a arrow.r 0) frac(E [ N ( p \, a ) ], a) .
$, text(size: 9pt)[(11.6)])]



这里我们用无穷小演算定义了局部强度 $lambda ( p )$。与时间序列类似，平稳过程是指在整个区域内具有同质性的过程，即 $lambda ( p ) = upright("const.")$；此时面积 $A$ 内的强度与面积成正比：$E [ N ( dot.op \, A ) ] = lambda A$。稍后我们还会考察更高阶的统计量，例如空间协方差


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
gamma ( p_1 \, p_2 ) = lim_(a arrow.r 0) frac(E [(N ( p_1 \, a ) - E [ N ( p_1 \, a ) ]) (N ( p_2 \, a ) - E [ N ( p_2 \, a ) ])], a^2) .
$, text(size: 9pt)[(11.7)])]



如果该过程是平稳的，那么它只依赖于两点的相对位置（两点之间的向量）。如果它只依赖于距离，即只依赖于向量的长度而不依赖于方向，则称为二阶各向同性。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/Rain-Drops-small.jpg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.23　落在地板上的雨滴可以用泊松过程来建模。落在某个特定位置的雨滴数目只取决于速率 $lambda$（以及该位置的大小），而与其他位置发生的情况无关。]]
]


=== 11.16.1　泊松过程


最简单的空间过程是泊松过程。我们将其用作零模型，用来与我们的数据进行比较。它是平稳的，强度为 $lambda$，并且在空间中互不重叠的区域之间，点的出现不存在进一步的依赖关系。此外，面积为 $A$ 的区域内的点数服从速率为 $lambda A$ 的泊松分布。


=== 11.16.2　估计强度


为了估计强度，我们把区域划分成若干子区域，子区域要足够小，以便能看出 $lambda ( p )$ 可能存在的局部变化，但又要足够大，以包含足够多的点样本。这类似于二维密度估计，而且我们可以用平滑的核函数 $K$ 来代替生硬的区域边界。


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
hat(lambda) ( p ) = sum_i e ( p_i ) K ( p - p_i ) .
$, text(size: 9pt)[(11.8)])]



核函数依赖于一个平滑参数 $sigma$：该参数越大，我们为每个 $p$ 计算局部估计时所覆盖的区域就越大。$e ( p )$ 是一个边缘校正因子，用于校正当核函数的支撑（即“平滑窗口”）超出点过程所定义的空间时产生的估计偏差。#strong[#link("https://cran.r-project.org/web/packages/spatstat/")[spatstat];]; 包中针对 #emph[ppp]; 对象定义的函数 #raw("density"); 实现了公式 11.8。


```r
d = density(subset(ln, marks == "Tumor"), edge=TRUE, diggle=TRUE)
plot(d)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-densityppp1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.24　#raw("ppp"); 中标记为 #raw("Tumor"); 的细胞的强度估计。估计的支撑是我们前面指定的那个多边形（图 11.22）。]]
]


绘图结果如图 11.24 所示。


#callout("warning", [问题 11.13])[
如果不做边缘校正，估计结果会是什么样？

]


#callout("note", [解答])[
```r
d0 = density(subset(ln, marks == "Tumor"), edge = FALSE)
plot(d0)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-densityppp0-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.25　与图 11.24 相同，但没有做边缘校正。]]
]


此时估计的强度在空间边缘处偏小，这反映了边缘偏差（图 11.25）。

]


#raw("density"); 给出的是点过程#emph[强度];的估计。一个相关但不同的任务是估计属于某一特定细胞类别的（条件）#emph[概率];。函数 #raw("relrisk"); 可以对某一特定事件类型随空间变化的风险进行非参数估计。我们关心的是，出现在某一特定空间位置上的细胞是肿瘤细胞的概率（图 11.26）。


```r
rr = relrisk(ln, sigma = 250)
```


```r
plot(rr)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-relrisk-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.26　在存在细胞的前提下，各细胞类别随空间变化的概率估计。]]
]


== 11.17　二阶效应：空间依赖性


如果我们在空间过程中随机选取一个点，它与最近邻之间的距离 $W$ 是多少？对于齐次泊松过程，该距离的累积分布函数为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
G ( w ) = P ( W lt.eq w ) = 1 - e^(- lambda pi w^2) .
$, text(size: 9pt)[(11.9)])]



绘制 $G$ 提供了一种察觉偏离齐次泊松过程的方法。#strong[#link("https://cran.r-project.org/web/packages/spatstat/")[spatstat];]; 包中的函数 #raw("Gest"); 给出了 $G$ 的一个估计量，它还考虑了边缘效应 #raw("( Baddeley 1998 ; Ripley 1988 )");。


```r
gln = Gest(ln)
gln
```


```
Function value object (class 'fv')
for the function r -> G(r)
.....................................................................
        Math.label      Description                                  
r       r               distance argument r                          
theo    G[pois](r)      theoretical Poisson G(r)                     
han     hat(G)[han](r)  Hanisch estimate of G(r)                     
rs      hat(G)[bord](r) border corrected estimate of G(r)            
km      hat(G)[km](r)   Kaplan-Meier estimate of G(r)                
hazard  hat(h)[km](r)   Kaplan-Meier estimate of hazard function h(r)
theohaz h[pois](r)      theoretical Poisson hazard function h(r)     
.....................................................................
Default plot formula:  .~r
where "." stands for 'km', 'rs', 'han', 'theo'
Recommended range of argument r: [0, 20.998]
Available range of argument r: [0, 52.443]
```


```r
library("RColorBrewer")
plot(gln, xlim = c(0, 10), lty = 1, col = brewer.pal(4, "Set1"))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-Gest-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.27　使用三种不同边缘效应校正方法得到的 $G$ 估计值（这里它们恰好几乎完全重合），以及齐次泊松过程的理论分布。]]
]


对象 #raw("gln"); 的打印摘要给出了所计算估计值的概览；更多说明见 #raw("Gest"); 的帮助手册页。在图 11.27 中我们看到，经验分布函数与原模型（即强度经过适当选取的齐次泊松过程）的分布在 4.5 个单位左右相交。小于该值的细胞间距离比原模型下更不可能出现；特别是，基本上不存在低于 2 左右的距离——这当然反映了我们的细胞具有有限大小、不能占据同一空间的事实。与泊松过程相比，似乎存在避免出现非常大距离的趋势，这或许表明细胞有聚集的倾向。


=== 11.17.1　Ripley 的 $K$ 函数


在齐次空间泊松过程中，如果我们随机选取任意一点，并统计距离不超过 $r$ 的点的数目，我们期望这个数目随圆的面积 $pi r^2$ 而增长。对于一个给定的数据集，我们可以将这一期望与在距离 $r$ 内观测到的邻居数目（对所有点取平均）进行比较。


平稳点过程的 $K$ 函数（也称为 #emph[Ripley 的 $K$ 函数];或#emph[约化二阶矩函数];）定义如下：$lambda K ( r )$ 表示在随机选取的给定点的距离 $r$ 之内（额外）点数的期望值。记住 $lambda$ 是过程的强度，即单位面积内点数的期望值。$K$ 函数是过程的二阶矩性质。


$K$ 的定义可以推广到非齐次点过程，并如 #raw("( Baddeley et al. 2000 )"); 中那样写作


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
K_(upright("inhom")) ( r ) = sum_(i \, j) 𝟙_(d ( p_i \, p_j ) lt.eq r) times frac(e ( p_i \, p_j \, r ), lambda ( x_i ) lambda ( x_j )) \,
$, text(size: 9pt)[(11.10)])]



其中 $d ( p_i \, p_j )$ 是点 $p_i$ 与 $p_j$ 之间的距离，$e ( p_i \, p_j \, r )$ 是边缘校正因子#footnote[更多信息参见 #raw("Kinhom"); 的帮助手册页。];。为了估计和可视化，对 $K$（类似地，对 $K_(upright("inhom"))$）作一个变换会很有用，即所谓的 $L$ 函数。


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
L ( r ) = sqrt(frac(K ( r ), pi)) .
$, text(size: 9pt)[(11.11)])]



对于齐次空间泊松过程，理论值为 $L ( r ) = r$。将其与某个数据集的 $L$ 估计值进行比较，我们可以了解点与点之间的依赖关系和空间聚类。式 11.11 中的平方根起到了稳定估计量方差的作用，因此与 $K$ 相比，$L$ 更适合用于数据分析和模拟。#strong[#link("https://cran.r-project.org/web/packages/spatstat/")[spatstat];]; 包中 #raw("Linhom"); 函数对我们的数据进行计算需要几分钟时间（图 11.28）。


```r
Lln = Linhom(subset(ln, marks == "T_cells"))
```


```r
Lln
```


```
Function value object (class 'fv')
```


```
for the function r -> L[inhom](r)
```


```
................................................................................
           Math.label                
r          r                         
theo       L[pois](r)                
border     {hat(L)[inhom]^{bord}}(r) 
bord.modif {hat(L)[inhom]^{bordm}}(r)
           Description                                      
r          distance argument r                              
theo       theoretical Poisson L[inhom](r)                  
border     border-corrected estimate of L[inhom](r)         
bord.modif modified border-corrected estimate of L[inhom](r)
................................................................................
Default plot formula:  .~.x
where "." stands for 'bord.modif', 'border', 'theo'
Recommended range of argument r: [0, 694.7]
Available range of argument r: [0, 694.7]
```


```r
plot(Lln, lty = 1, col = brewer.pal(3, "Set1"))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-images-Lln-1.png", height: 10cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.28　T 细胞点格局的 $L_(upright("inhom"))$ 估计值，见式 11.10 和 11.11。]]
]


接下来，我们还可以对其他细胞类型，以及不同肿瘤和健康淋巴结，继续使用 $L$ 函数进行分析。这正是 Setiadi 及其同事在他们的报告 #raw("( Setiadi et al. 2010 )"); 中所做的工作：通过比较健康淋巴结与乳腺癌淋巴结中 T 细胞和 B 细胞的空间聚集模式，他们发现某些肿瘤中的 B 细胞似乎失去了其在淋巴结滤泡外区域的正常定位。


==== 点对相关函数


描述了点密度如何随到参考点的距离而变化。它提供了一种源自物理学的视角来考察空间聚类。对于平稳点过程，其定义为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
g ( r ) = frac(1, 2 pi r) frac(d K, d r) ( r ) .
$, text(size: 9pt)[(11.12)])]



对于平稳泊松过程，点对相关函数恒等于 1。值 $g ( r ) < 1$ 表明点之间存在抑制；大于 1 的值则表明存在聚类。


#strong[#link("https://cran.r-project.org/web/packages/spatstat/")[spatstat];]; 包甚至允许对非齐次过程计算 $g$ 的估计值：如果我们像下面这样调用 #raw("pcf");，定义 11.12 就会应用于 $K_(upright("inhom"))$ 的估计值。


```r
pcfln = pcf(Kinhom(subset(ln, marks == "T_cells")))
```


```r
plot(pcfln, lty = 1)
plot(pcfln, lty = 1, xlim = c(0, 10))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch11/fig-images-pcf-1.png", height: 6cm),
    image("../figures/ch11/fig-images-pcf-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.29　T 细胞点格局的点对相关函数估计值，见式 11.12。]]
]


如图 11.29 所示，T 细胞存在聚类，不过在非常短的距离上，也有证据表明存在回避现象。


#callout("warning", [问题 11.14])[
图 11.29 下方面板中点对相关函数图的采样分辨率较低；如何提高它？

]


#callout("note", [解答])[
答案在于 #raw("Kinhom"); 函数的 #raw("r"); 参数；见图 11.30。


```r
pcfln2 = pcf(Kinhom(subset(ln, marks == "T_cells"),
                    r = seq(0, 10, by = 0.2)))
plot(pcfln2, lty = 1)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-samplingpcf-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.30　问题 11.14 的答案：如图 11.29 下图所示，但采样更密集。]]
]

]


== 11.18　本章小结


我们学习了如何在 R 中处理图像数据。图像基本上就是数组，我们可以用熟悉的惯用手法来操作它们。我们可以从图像中提取定量特征，之后的许多分析问题与其他高通量数据并无二致：我们把特征汇总为均值、方差等统计量，对不同条件之间的差异做假设检验，进行方差分析，并应用降维、聚类和分类。


通常我们希望不是对整幅图像，而是对图像中显示的各个对象计算这类定量特征，这时就需要先对图像进行分割，以划定目标对象的边界。我们以细胞核和细胞的图像为例，介绍了如何做到这一点。


当我们关注的是对象的位置以及这些位置之间的相互关系时，就进入了#emph[空间统计];的领域。我们探索了 #strong[#link("https://cran.r-project.org/web/packages/spatstat/")[spatstat];]; 包的部分功能，接触了点过程类，并学习了一些针对点模式的具体诊断统计量，例如 Ripley 的 $K$ 函数。


== 11.19　延伸阅读


- 关于图像分析的文献浩如烟海。在浏览这些文献时，一个有用的认识是：该领域受两股力量驱动——具体的应用领域（我们看到了基于细胞的高通量筛选分析）以及可用的计算机硬件。一些在 20 世纪 70 年代发展起来的算法和概念至今仍然适用，另一些则已被更系统、或许计算上更密集的方法所取代。许多算法都隐含着对数据性质和所探讨科学问题的某些假设，这些假设对某一应用可能没问题，但在另一应用中就需要重新审视。一本经典的入门书是 #emph[The Image Processing Handbook]; #raw("( Russ and Neal 2015 )");，目前已出到第七版。
- 关于空间点模式分析，参见 #raw("Diggle ( 2013 ; Ripley 1988 ; Cressie 1991 ; Chiu et al. 2013 )");。


== 11.20　习题


#callout("important", [习题 11.1])[
从你的个人照片库中加载一些图像到 R，并在其上尝试 11.6 节中的各种操作。

]


#callout("important", [习题 11.2])[
利用一个 #strong[#link("https://cran.r-project.org/web/packages/shiny")[shiny];]; 应用（按图 11.17 的方式显示 #raw("cellbodies"); 图像），探究 #raw("propagate"); 函数中参数 #raw("lambda"); 的作用（见 11.12、11.13 节）。

]


#callout("important", [练习 11.3])[
考虑二维经验自相关函数，


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
a ( v_x \, v_y ) = frac(1, \| I \|) sum_(( x \, y ) in I) B ( x \, y ) #h(0em) B ( x + v_x \, thin y + v_y ) \,
$, text(size: 9pt)[(11.13)])]



其中 $B$ 是一幅图像，即定义在像素集合 $I$ 上的函数，元组 $( x \, y )$ 遍历所有像素坐标，$v = ( v_x \, v_y )$ 是偏移向量。利用#link("https://mathworld.wolfram.com/Wiener-KhinchinTheorem.html")[维纳–辛钦定理];，我们可以用快速傅里叶变换高效地计算这个函数。


```r
autocorr2d = function(x) {
  y = fft(x/sum(x))
  abs(gsignal::fftshift(fft(y * Conj(y), inverse = TRUE), MARGIN = 1:2)) 
}
```


下面我们将使用这个辅助函数，它用 #strong[#link("https://cran.r-project.org/web/packages/ggplot2")[ggplot2];]; 将矩阵显示为热图（类似于 base R 的 #raw("image");）。


```r
matrix_as_heatmap = function(m)
  ggplot(reshape2::melt(m), aes(x = Var1, y = Var2, fill = value)) + 
    geom_tile() + coord_fixed() +
    scale_fill_continuous(type = "viridis") +
    scale_x_continuous(expand = c(0, 0)) + scale_y_continuous(expand = c(0, 0))
```


现在我们把 #raw("autocorr2d"); 分别应用于三个颜色通道，结果如图 11.31 所示。


```r
nm = dimnames(cells)[[3]]
ac = lapply(nm, function(i) autocorr2d(cells[,, i])) |> setNames(sub("^image-", "", nm))

for (w in names(ac)) 
  print(matrix_as_heatmap(ac[[w]]) + ggtitle(w))

cy = dim(cells)[1] / 2
cx = dim(cells)[2] / 2
r  = round(sqrt((col(cells[,,1]) - cx)^2 + (row(cells[,,1]) - cy)^2))

matrix_as_heatmap(r) + ggtitle("radius r")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch11/fig-autocorr2d-1.png", height: 6cm),
    image("../figures/ch11/fig-autocorr2d-2.png", height: 6cm),
    image("../figures/ch11/fig-autocorr2d-3.png", height: 6cm),
    image("../figures/ch11/fig-autocorr2d-4.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.31　#raw("cells"); 图像三个颜色通道的自相关函数，以热图形式展示。中心处的峰对应于短距离上的信号相关性。图中还显示了径向坐标 #raw("r");。]]
]


由于图像是（或应当是）各向同性的，即不存在优势方向，我们可以对角向坐标取平均，结果如图 11.32 所示。可以看到，不同颜色通道中的信号具有不同的长度尺度。


```r
aggregate_by_radius = function(x, r)
  tibble(x = as.vector(x),
         r = as.vector(r)) |>
  group_by(r) |>
  summarize(value = mean(x))

lapply(names(ac), function(w) 
  cbind(channel = w, 
        aggregate_by_radius(ac[[w]], r))
  ) |> 
  bind_rows() |> 
  dplyr::filter(r <= 50) |>
  ggplot(aes(x = r, y = value, col = channel)) + geom_line() + 
    scale_color_manual(values = c(`Cy3` = "red", `FITC` = "green", `DAPI` = "blue"))
```


扩展 #raw("autocorr2d"); 函数，使其还能计算不同通道之间的互相关。


- 这样做的动机是什么？ 求和 上述实现中的归一化 autocorr2d ?
- 在执行其他计算之前先减去 x 的均值是否有意义？
- 这个函数与通常的经验方差或相关性（即 base R 中的 var 和 sd 函数）之间有什么关系？
- 在高通量筛选场景下，即需要分析成千上万甚至数百万张图像时，如何利用诸如 图 11.32 这样的图形来构建质量指标？
- 3 个或 $n$ 维扩展版 autocorr2d 会是什么样子？它有什么用处？

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch11/fig-autocorr1d-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 11.32　#raw("cells"); 图像三个颜色通道的自相关函数，按半径聚合。]]
]


#callout("important", [练习 11.4])[
请看一下“图像数据处理”工作坊 #link("https://github.com/wolfganghuber/WorkingWithImageData")[https:\/\/github.com/wolfganghuber/WorkingWithImageData];，它讲解了与本章部分相同的内容，但使用的是不同的图像，还包含关于分割和光流法的更多示例。

]


#callout("important", [练习 11.5])[
为第 9 章中的乌克兰城市计算并展示 Voronoi 剖分。可以使用它们在二维平面上的 MDS 坐标和欧氏距离，也可以使用经纬度和大圆距离（Haversine 公式）。

]


#callout("important", [练习 11.6])[
下载光片显微镜的三维图像数据#footnote[例如，可参见 #link("http://www.digital-embryo.org")[http:\/\/www.digital-embryo.org];];，将其加载到 #strong[#link("https://bioconductor.org/packages/EBImage/")[EBImage];]; 的 #emph[Image]; 对象中并探索这些数据。

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Baddeley, Adrain, Jesper Moller, and Rasmus Waagepetersen. 2000. “Non- and Semiparametric Estimation of Interaction in Inhomogeneous Point Patterns.” Statistica Neerlandica 54: 329–50. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Baddeley, Adrian J. 1998. “Spatial Sampling and Censoring.” In Stochastic Geometry: Likelihood and Computation, edited by O. E. Barndorff-Nielsen, W. S. Kendall, and M. N. M. van Lieshout. Chapman; Hall. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Berg, Stuart, Dominik Kutra, Thorben Kroeger, et al. 2019. “Ilastik: Interactive Machine Learning for (Bio)image Analysis.” Nature Methods 16 (12): 1226–32. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Boland, Michael V., and Robert F. Murphy. 2001. “A neural network classifier capable of recognizing the patterns of all major subcellular structures in fluorescence microscope images of HeLa cells.” Bioinformatics 17 (12): 1213–23. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Carpenter, Anne E, Thouis R Jones, Michael R Lamprecht, et al. 2006. “CellProfiler: Image Analysis Software for Identifying and Quantifying Cell Phenotypes.” Genome Biology 7: R100. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Chaumont, Fabrice de, Stéphane Dallongeville, Nicolas Chenouard, et al. 2012. “Icy: an open bioimage informatics platform for extended reproducible research.” Nature Methods 9: 690–96. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Chiu, Sung Nok, Dietrich Stoyan, Wilfrid S. Kendall, and Joseph Mecke. 2013. Stochastic Geometry and Its Applications. Springer. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Cressie, Noel A. 1991. Statistics for Spatial Data. John Wiley; Sons. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Diggle, Peter J. 2013. Statistical Analysis of Spatial and Spatio-Temporal Point Patterns. Chapman; Hall/CRCs. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Held, M., M. H. A. Schmitz, B. Fischer, et al. 2010. “CellCognition: Time-Resolved Phenotype Annotation in High-Throughput Live Cell Imaging.” Nature Methods 7: 747. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Holmes, Susan, Adam Kapelner, and Peter P Lee. 2009. “An Interactive Java Statistical Image Segmentation System: GemIdent.” Journal of Statistical Software 30 (10). ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Jones, T., A. Carpenter, and P. Golland. 2005. “Voronoi-Based Segmentation of Cells on Image Manifolds.” Computer Vision for Biomedical Image Applications, 535. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Laufer, Christina, Bernd Fischer, Maximilian Billmann, Wolfgang Huber, and Michael Boutros. 2013. “Mapping genetic interactions in human cancer cells with RNAi and multiparametric phenotyping.” Nature Methods 10: 427–31. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Pau, Grégoire, Florian Fuchs, Oleg Sklyar, Michael Boutros, and Wolfgang Huber. 2010. “EBImage R Package for Image Processing with Applications to Cellular Phenotypes.” Bioinformatics 26 (7): 979–81. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Rajaram, S., B. Pavie, L. F. Wu, and S. J. Altschuler. 2012. “PhenoRipper: software for rapidly profiling microscopy images.” Nature Methods 9: 635–37. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ripley, B. D. 1988. Statistical Inference for Spatial Processes. Cambridge University Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Russ, John C., and F. Brent Neal. 2015. The Image Processing Handbook. 7th ed. CRC Press; ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Schindelin, Johannes, Ignacio Arganda-Carreras, Erwin Frise, et al. 2012. “Fiji: an open-source platform for biological-image analysis.” Nature Methods 9: 676–82. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Serra, Jean. 1983. Image Analysis and Mathematical Morphology. Academic Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Setiadi, A Francesca, Nelson C Ray, Holbrook E Kohrt, et al. 2010. “Quantitative, Architectural Analysis of Immune Cell Subsets in Tumor-Draining Lymph Nodes from Breast Cancer Patients and Healthy Lymph Nodes.” PLoS One 5 (8): e12420. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Vetterli, Martin, Jelena Kovačević, and Vivek Goyal. 2014. Foundations of Signal Processing. Cambridge University Press. ]]
]

