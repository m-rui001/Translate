// 第 12 章  Artificial Neural Networks and Deep Learning for Genomic Prediction of Binary, Ordinal, and Mixed Outcomes
// 自动生成，请勿手改；修改 translated/ch12_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 12 章　使用二分类、分类、计数和混合结局训练 DNN

== 12.1　使用二分类结局训练 DNN

在开始示例之前,我们先一般性地解释训练二分类结局 DNN 所遵循的过程。训练二分类结局时,重要的是将响应变量的值记为 0 和 1,其中 0 表示无病,1 表示有病;任何其他两种感兴趣的类别也应记为 0 和 1。下面我们提供更高效地训练这类 DNN 的一些关键要素:

#listblock(
  [(a)], [(a) 在 Keras 中定义 DNN 模型。与前几章一样,我们仍只关注全连接神经网络,它由全连接网络堆叠到所有神经元(单元)组成。我们建议隐藏层使用 RELU 激活函数或如下一些激活函数(leaky RELU、tanh、指数线性单元等),但对输出层建议使用带 sigmoid 激活函数的单个单元层,以保证输出是 0 到 1 之间的概率。此外,第一层需要输入形状(特征)信息;但后续层不需要,因为它们会自动从上一层推断形状。在 Keras 中构建用于二分类结局的 DNN 时,仍需先使用 `keras_model_sequential()` 函数初始化序列模型,该函数允许实施一系列层函数,创建层的线性堆叠。还可以使用 `summary()` 打印 DNN 模型摘要。输出层的神经元数为 1,因为我们处理的是单变量二分类结局,结局变量有两个类别。],
  [(b)], [(b) 配置并编译模型。在训练过程的这一阶段,应定义损失函数、优化器以及用于评估预测性能的指标。关于损失函数,大多数时候建议对二分类结局使用 `binary_crossentropy`,对分类或有序数据使用 `categorical_crossentropy`。如前一章所研究,`mean_squared_error` 损失对连续结局最流行。然而,也可以将 `mean_squared_error` 损失用于二分类和分类结局,但当我们处理输出概率的 DNN 模型时,`binary_crossentropy` 和 `categorical_crossentropy` 是最佳选择,因为它们度量概率分布之间的距离,即真实分布与所得预测之间的距离。如前章所述,优化器在更新模型参数(权重和偏置)时起着非常重要的作用。没有针对每种响应变量类型的特定优化器,且如前章所研究,Keras 库中至少有七种可用优化器。然而,我们通常使用 Adam 优化器,因为它在许多情况下表现良好。最后,关于评估二分类和分类数据预测性能的指标类型,我们使用准确率指标,它度量被正确分类的案例比例。],
  [(c)], [(c) 拟合模型。在这一阶段,我们需要指定 epoch 数(即算法使用整个训练数据集的次数)和批量大小(每个 epoch 中通过整个算法的样本大小),因为如果训练数据由 1000 个观测组成,而我们使用批量大小 = 50,则每个 epoch 需要 20 次迭代。在调优过程中,应指定验证集比例(验证集比例值在 0 到 1 之间),或指定应使用的验证数据集。例如,如果指定 `validation_split = 0.3`,这意味着原始训练数据的 30% 用作验证集,其余 70% 的观测用于训练模型;模型的预测性能用验证集评估。此外,如果想使用早停方法,应像前一章连续结局那样在 `callbacks` 中指定。],
  [(d)], [(d) 评估预测性能。对于二分类结局,我们建议使用 `predict_classes()` 函数,它需要测试集自变量信息作为输入,以给出所需预测。`predict_classes()` 函数输出二分类结果(0 或 1)。然而,实践者也可以使用 `predict()` 函数,它提供每个类别的概率作为输出,需要使用阈值转换为 0 和 1,例如概率大于或等于 0.5 的观测应分类为 1,概率小于 0.5 的观测应分类为 0。下面我们给出第一个用二分类结局训练 DNN 的示例。],
)

=== 例 12.1

二分类结局。这个玩具数据集称为 EYT,由四个环境(Bed5IR、EHT、Flat5IR 和 LHT)、每个环境 40 个品系组成,包含四个性状(DTHD、DTMT、GY 和 Height)。性状 DTHD 和 DTMT 是有序性状,GY 是连续性状,Height 是二分类性状。该数据集包含一个 40 × 40 的基因组关系矩阵,对应品系之间的相似性。

该数据集的前八个观测如下所示。

```
> head(Data_Pheno,8)
 GID Env DTHD DTMT GY Height
1 GID6569128 Bed5IR 1 1 6.119272 0
2 GID6688880 Bed5IR 2 2 5.855879 0
3 GID6688916 Bed5IR 2 2 6.434748 0
4 GID6688933 Bed5IR 2 2 6.350670 0
5 GID6688934 Bed5IR 1 2 6.523289 0
6 GID6688949 Bed5IR 1 2 5.984599 0
7 GID6689407 Bed5IR 1 2 6.436980 0
8 GID6689482 Bed5IR 3 3 6.052307 1
```

我们可以看到,有序性状(DTHD 和 DTMT)有三个水平,记为 1、2 和 3,二分类性状(Height)有两个水平,记为 0 和 1。我们将为调优过程创建标志(flags)。以下代码用于创建标志,它称为 `Code_Tuning_With_Flags_Bin.R`。

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.05),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",56),
 flag_integer("Epoch1",1000),
 flag_numeric("learning_rate", 0.001),
 flag_numeric("val_split",0.2))
####b) Defining the DNN model
build_model<-function() {
model <- keras_model_sequential()
model %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1, input_shape = c(dim(X_trII)[2])) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units=1, activation ="sigmoid")
#####c) Compiling the DNN model
model %>% compile(
 loss = "binary_crossentropy",
 optimizer =optimizer_adam(lr=FLAGS$learning_rate),
 metrics =c('accuracy'))
model}
model<-build_model()
model %>% summary()
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
early_stop <- callback_early_stopping(monitor = "val_loss",mode='min',patience =50)
###########d) Fitting the DNN model#################
model_Final<-build_model()
model_fit_Final<-model_Final %>% fit(
 X_trII, y_trII,
 epochs =FLAGS$Epoch1, batch_size =FLAGS$batchsize1,
 shuffled=F,
 validation_split =FLAGS$val_split,
 verbose=0,callbacks = list(early_stop,print_dot_callback))
```

在 a) 中给出了 dropout 百分比、units 数、隐藏层激活函数、批量大小、epoch 数、学习率和验证集比例的默认标志值。在 b) 中定义 DNN 模型,并将标志参数纳入 DNN 模型。需要指出,隐藏层使用 RELU 激活函数,但输出层使用 sigmoid 激活函数,以保证输出为 0 到 1 之间的概率。输出层只指定一个 unit,因为我们只对预测单变量二分类结局感兴趣。显然,我们的 DNN 模型包含四个隐藏层,因为 `layer_dense()` 函数被指定了五次,但最后一次对应输出层。

模型在代码的 c) 部分编译;需要注意的重要事项是:(a) 现在损失函数是 `binary_crossentropy`,它适用于二分类响应变量;(b) 指定的优化器是 Adam 优化器 `optimizer_adam()`,它并非二分类数据专用;(c) 用于评估预测性能的指标是准确率,它度量正确分类案例的比例。在 d) 部分,使用标志(a 部分)中指定的 epoch 数、批量大小和验证集比例拟合模型。本例中,拟合过程使用早停方法完成。

然后,上述名为 #raw("Code_Tuning_With_Flags_Bin.R") 的代码在附录 1 给出的代码中被调用。附录 1 中给出的代码使用 tfruns 库(Allaire 2018)及 `tuning_run()` 函数执行网格搜索。实施的网格搜索如下所示:

```
runs.sp<-tuning_run("Code_Tuning_With_Flags_Bin_4HL.R",runs_dir = '_tuningE1',
  flags=list(dropout1= c(0,0.05),
  units = c(67,100),
  activation1=("relu"),
  batchsize1=c(28),
  Epoch1=c(1000),
  learning_rate=c(Learn_val[e]),
  val_split=c(0.2)),sample=1,confirm =FALSE,echo =F)
```

网格搜索仅由四种超参数组合组成,它们来自使用两个 dropout 值(0、0.05)和两个 units 值(67、100)。我们使用这个小网格搜索,是因为由于时间和计算限制,通常不可能对每个超参数使用许多值做完整笛卡尔网格搜索。附录 1 中给出的代码运行了五次,每次以特定学习率值运行。需要注意,不仅使用 PCCC 报告预测性能,还使用 Kappa 系数、灵敏度和特异度。表 12.1 表明,跨环境最佳预测性能在 `learn_val` 为 0.01 时获得。

#tabx("12.1", [使用四个隐藏层和 RELU 激活函数、五外层折交叉验证与五内部折交叉验证时,五种不同学习率值下二分类结局的预测性能], {
table(columns: (1.16fr, 0.95fr, 0.74fr, 0.95fr, 0.84fr, 1.05fr, 1.37fr, 1.37fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[#raw("learn_val")]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[PCCC]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Kappa]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[Kappa]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[灵敏度]],
    table.cell(align: center + horizon)[#text(weight: "bold")[特异度]]
  ),
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.724],
  table.cell(align: center + horizon)[0.091],
  table.cell(align: center + horizon)[0.419],
  table.cell(align: center + horizon)[0.203],
  table.cell(align: center + horizon)[0.683],
  table.cell(align: center + horizon)[0.703],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.900],
  table.cell(align: center + horizon)[0.045],
  table.cell(align: center + horizon)[0.800],
  table.cell(align: center + horizon)[0.090],
  table.cell(align: center + horizon)[0.883],
  table.cell(align: center + horizon)[0.927],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.654],
  table.cell(align: center + horizon)[0.043],
  table.cell(align: center + horizon)[0.191],
  table.cell(align: center + horizon)[0.122],
  table.cell(align: center + horizon)[0.704],
  table.cell(align: center + horizon)[0.500],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.513],
  table.cell(align: center + horizon)[0.058],
  table.cell(align: center + horizon)[0.010],
  table.cell(align: center + horizon)[0.127],
  table.cell(align: center + horizon)[0.523],
  table.cell(align: center + horizon)[0.510],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.792],
  table.cell(align: center + horizon)[0.072],
  table.cell(align: center + horizon)[0.590],
  table.cell(align: center + horizon)[0.138],
  table.cell(align: center + horizon)[0.827],
  table.cell(align: center + horizon)[0.767],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.900],
  table.cell(align: center + horizon)[0.063],
  table.cell(align: center + horizon)[0.779],
  table.cell(align: center + horizon)[0.139],
  table.cell(align: center + horizon)[0.943],
  table.cell(align: center + horizon)[0.883],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.668],
  table.cell(align: center + horizon)[0.033],
  table.cell(align: center + horizon)[0.323],
  table.cell(align: center + horizon)[0.073],
  table.cell(align: center + horizon)[0.780],
  table.cell(align: center + horizon)[0.600],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.584],
  table.cell(align: center + horizon)[0.097],
  table.cell(align: center + horizon)[0.234],
  table.cell(align: center + horizon)[0.137],
  table.cell(align: center + horizon)[0.650],
  table.cell(align: center + horizon)[0.607],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.577],
  table.cell(align: center + horizon)[0.047],
  table.cell(align: center + horizon)[0.184],
  table.cell(align: center + horizon)[0.088],
  table.cell(align: center + horizon)[0.567],
  table.cell(align: center + horizon)[0.633],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.721],
  table.cell(align: center + horizon)[0.101],
  table.cell(align: center + horizon)[0.481],
  table.cell(align: center + horizon)[0.167],
  table.cell(align: center + horizon)[0.653],
  table.cell(align: center + horizon)[0.860],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.604],
  table.cell(align: center + horizon)[0.044],
  table.cell(align: center + horizon)[0.146],
  table.cell(align: center + horizon)[0.117],
  table.cell(align: center + horizon)[0.860],
  table.cell(align: center + horizon)[0.372],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.576],
  table.cell(align: center + horizon)[0.070],
  table.cell(align: center + horizon)[0.189],
  table.cell(align: center + horizon)[0.131],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.574],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.445],
  table.cell(align: center + horizon)[0.070],
  table.cell(align: center + horizon)[−0.013],
  table.cell(align: center + horizon)[0.013],
  table.cell(align: center + horizon)[0.429],
  table.cell(align: center + horizon)[0.470],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.484],
  table.cell(align: center + horizon)[0.094],
  table.cell(align: center + horizon)[0.164],
  table.cell(align: center + horizon)[0.109],
  table.cell(align: center + horizon)[0.513],
  table.cell(align: center + horizon)[0.717],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.484],
  table.cell(align: center + horizon)[0.069],
  table.cell(align: center + horizon)[−0.032],
  table.cell(align: center + horizon)[0.032],
  table.cell(align: center + horizon)[0.608],
  table.cell(align: center + horizon)[0.220],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.392],
  table.cell(align: center + horizon)[0.089],
  table.cell(align: center + horizon)[0.080],
  table.cell(align: center + horizon)[0.080],
  table.cell(align: center + horizon)[0.519],
  table.cell(align: center + horizon)[0.413],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.413],
  table.cell(align: center + horizon)[0.042],
  table.cell(align: center + horizon)[0.025],
  table.cell(align: center + horizon)[0.025],
  table.cell(align: center + horizon)[0.354],
  table.cell(align: center + horizon)[0.565],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.473],
  table.cell(align: center + horizon)[0.082],
  table.cell(align: center + horizon)[0.000],
  table.cell(align: center + horizon)[0.000],
  table.cell(align: center + horizon)[0.325],
  table.cell(align: center + horizon)[0.571],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.462],
  table.cell(align: center + horizon)[0.078],
  table.cell(align: center + horizon)[0.000],
  table.cell(align: center + horizon)[0.000],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.353],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.402],
  table.cell(align: center + horizon)[0.092],
  table.cell(align: center + horizon)[0.000],
  table.cell(align: center + horizon)[0.000],
  table.cell(align: center + horizon)[0.374],
  table.cell(align: center + horizon)[0.421],
)
}, size: 7.1pt, long: false)

== 12.2　使用分类(有序)结局训练 DNN

当为分类或有序结局训练 DNN 时,响应变量的 C 个水平为 0、1、2、…、C − 1。例如,如果分类或有序响应变量有三个水平(未感染、中度感染和完全感染),它们应记为 0、1 和 2,其中 0 表示未感染,1 表示中度感染,2 表示完全感染。另一个例子是假设你感兴趣的是训练一个机器以橙子、橘子、蜜橘和柠檬作为结局进行分类;你可以将橙子记为 0,橘子记为 1,蜜橘记为 2,柠檬记为 3。当然,你可以为每种水果选择不同值,但因为共有四个类别,你会使用 0、1、2 和 3 表示这四种水果,尽管这是名义变量。下面我们提供更高效地训练这类 DNN 模型的一些关键要素。

在 Keras 中定义 DNN 模型。训练过程与二分类响应变量的训练相同,不同之处在于输出层建议使用 softmax 激活函数,units 数等于类别数;这保证每个类别的输出是 0 到 1 之间的概率,且这些(所有类别)概率之和为 1。在开始训练过程之前,需要使用 `to_categorical()` 函数将分类(或有序)响应变量转换为虚拟变量,该函数需要分类响应变量向量和响应具有的类别数作为输入。这种对分类和有序响应编码的方式称为独热编码或分类编码。它包括将分类响应变量的每个水平(标签)嵌入为一个全零向量,并在标签索引位置置 1。例如,假设你的响应变量包含以下值:$y = (0, 2, 4, 1, 3, 0, 1, 3, 4, 2)$。那么响应变量向量被变换为 $y_f = "to_categorical"(y, 5)$,产生以下结果:

这意味着因变量不再是一个向量,因为它是零和一组成的矩阵;因此,输出层所需的 units 数等于类别数。本例中,输出层所需的 units 数应为五。

#listblock(
  [(a)], [(a) 配置并编译模型。编译二分类响应变量与有序(或分类)结局的唯一区别是,现在建议使用 `categorical_crossentropy` 损失作为损失函数。],
  [(b)], [(b) 拟合模型。为二分类数据解释的所有内容也适用于有序和分类结局。],
  [(c)], [(c) 评估预测性能。对于有序和分类结局,我们建议使用 `predict_classes()` 函数,因为它输出分类或有序数据在响应变量尺度上的值,即 0、1、…、C − 1。然而,你也可以使用 `predict()` 函数,它提供每个类别的概率,且所有概率之和等于 1。这些概率需要转换为原始响应变量(0、1、…、C − 1)。这种转换可以通过将每个观测分配到概率最大的类别来完成(Allaire and Chollet 2019)。下面我们给出一个具有有序结局的 DNN 的说明性示例。],
)

=== 例 12.2

有序结局。本示例使用例 12.1 中的相同数据(玩具 EYT 数据集),但现在使用有序性状 DTHD 作为响应变量。对于调优过程,我们首先创建标志,如下所示,它们应放在名为 `Code_Tuning_With_Flags_Ordinal_4HL2.R` 的文件中,如附录 2 中所调用。

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.05),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",56),
 flag_integer("Epoch1",1000),
 flag_numeric("learning_rate", 0.001),
 flag_numeric("val_split",0.2))
####b) Defining the DNN model
build_model<-function() {
model <- keras_model_sequential()
model %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1, input_shape = c(dim(X_trII)[2])) %>%
 layer_batch_normalization() %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1) %>%
 layer_batch_normalization() %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1) %>%
 layer_batch_normalization() %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1) %>%
 layer_batch_normalization() %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units=3, activation ="softmax")
#####c) Compiling the DNN model
model %>% compile(
 loss = "categorical_crossentropy",
 optimizer =optimizer_adam(lr=FLAGS$learning_rate),
 metrics =c('accuracy'))
model}
model<-build_model()
model %>% summary()
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
early_stop <- callback_early_stopping(monitor = "val_loss",mode='min',patience =50)
###########d) Fitting the DNN model#################
model_Final<-build_model()
model_fit_Final<-model_Final %>% fit(
 X_trII, y_trII,
 epochs =FLAGS$Epoch1, batch_size =FLAGS$batchsize1,
 shuffled=F,
 validation_split =FLAGS$val_split,
 verbose=0,callbacks = list(early_stop,print_dot_callback))
```

在 a) 中给出了一些超参数的默认标志值;DNN 在 b) 中定义,与二分类结局 DNN 的定义非常相似,不同之处在于输出层使用 softmax 激活函数,它适用于分类或有序数据;现在输出层使用三个 unit 而不是一个,因为这是 DTHD 有序响应变量的类别数。DNN 模型定义中的另一个重要区别是,现在我们在指定每个隐藏层之后紧接着使用 `layer_batch_normalization()` 函数。`layer_batch_normalization()` 函数用于帮助解决内部协变量偏移问题,该问题由训练过程中网络参数变化引起的网络激活分布变化所构成。因此,`layer_batch_normalization()` 函数通过随着训练进行固定层输入 x 的分布来减少内部协变量偏移,从而改进训练过程(Ioffe and Szegedy 2015; LeCun et al. 1998; Wiesler and Ney 2011);内部协变量偏移通过线性变换输入使其均值为零、方差为单位方差并使输入信息去相关来减少。该过程在每个层的输入处完成,以固定输入分布,从而消除内部协变量偏移的影响(Ioffe and Szegedy 2015)。

在代码的 c) 部分编译 DNN 模型;这与二分类结局的编译过程相同,不同之处在于现在应使用 `categorical_crossentropy` 损失函数,因为响应变量是有序或分类的。拟合过程 d) 部分与二分类结局相同。

在使用这些标志之前,使用 `to_categorical()` 函数将响应变量转换为虚拟变量。接下来,我们展示附录 2 代码中使用的第一个划分的测试集前八个观测。

```
> y_tst= to_categorical(y[tst_set],nclas)
> cbind(y[tst_set],y_tst)
 [,1] [,2] [,3] [,4]
 [1,] 2 0 0 1
 [2,] 0 1 0 0
 [3,] 2 0 0 1
 [4,] 2 0 0 1
 [5,] 1 0 1 0
 [6,] 0 1 0 0
 [7,] 0 1 0 0
 [8,] 2 0 0 1
```

这里我们观察到第一列对应响应变量的原始有序得分,水平为 0、1 和 2,即 `nclas = 3`;其余三列是使用 `to_categorical()` 函数创建的三个虚拟变量,因为原始响应变量有三种类型。从使用 `to_categorical()` 函数产生的输出中,我们可以看到最后一个列中的第一个观测为 1,而第 2 和第 3 列为 0,因为原始分类响应变量是 2。在第二个观测中,由于原始分类得分为 0,1 出现在第二列,其余列为 0。在第五个观测中,原始分类得分为 1;因此第三列为 1,其余列为 0。

上述代码在附录 2 代码中称为 `Code_Tuning_With_Flags_Ordinal_4HL2.R`。附录 2 给出的代码使用 tfruns 库(Allaire 2018)和 `tuning_run()` 函数执行网格搜索。实施的网格搜索如下所示:

```
runs.sp<-tuning_run("Code_Tuning_With_Flags_Ordinal_4HL2.R",runs_dir = '_tuningE1',
  flags=list(dropout1= c(0,0.05),
  units = c(67,100),
  activation1=("relu"),
  batchsize1=c(28),
  Epoch1=c(1000),
  learning_rate=c(Learn_val[e]),
  val_split=c(0.2)),sample=1,confirm =FALSE,echo =F)
```

调优过程使用网格搜索(`sample = 1`),并评估了四种超参数组合(两个 dropout 值和两个 units 值)。

表 12.2 给出了附录 2 代码对五种不同学习率值(0.005、0.01、0.015、0.03 和 0.06)实施的结果,其中跨环境最佳预测在学习率值 0.01 时获得。这些结果证明,预测性能在很大程度上取决于名为学习率的超参数值。

#tabx("12.2", [不同学习率值下具有四个隐藏层的有序结局预测性能], {
table(columns: (1.16fr, 0.95fr, 0.74fr, 0.95fr, 0.74fr, 1.05fr, 1.37fr, 1.37fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[#raw("learn_val")]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[PCCC]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Kappa]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[Kappa]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[灵敏度]],
    table.cell(align: center + horizon)[#text(weight: "bold")[特异度]]
  ),
  table.cell(align: left + horizon)[0.005],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.692],
  table.cell(align: center + horizon)[0.085],
  table.cell(align: center + horizon)[0.535],
  table.cell(align: center + horizon)[0.109],
  table.cell(align: center + horizon)[0.783],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: left + horizon)[0.005],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.693],
  table.cell(align: center + horizon)[0.075],
  table.cell(align: center + horizon)[0.439],
  table.cell(align: center + horizon)[0.082],
  table.cell(align: center + horizon)[0.542],
  table.cell(align: center + horizon)[0.167],
  table.cell(align: left + horizon)[0.005],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.757],
  table.cell(align: center + horizon)[0.071],
  table.cell(align: center + horizon)[0.617],
  table.cell(align: center + horizon)[0.101],
  table.cell(align: center + horizon)[0.854],
  table.cell(align: center + horizon)[0.542],
  table.cell(align: left + horizon)[0.005],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.702],
  table.cell(align: center + horizon)[0.056],
  table.cell(align: center + horizon)[0.517],
  table.cell(align: center + horizon)[0.084],
  table.cell(align: center + horizon)[0.810],
  table.cell(align: center + horizon)[0.333],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.734],
  table.cell(align: center + horizon)[0.097],
  table.cell(align: center + horizon)[0.585],
  table.cell(align: center + horizon)[0.145],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.556],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.743],
  table.cell(align: center + horizon)[0.075],
  table.cell(align: center + horizon)[0.537],
  table.cell(align: center + horizon)[0.139],
  table.cell(align: center + horizon)[0.660],
  table.cell(align: center + horizon)[0.250],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.702],
  table.cell(align: center + horizon)[0.089],
  table.cell(align: center + horizon)[0.529],
  table.cell(align: center + horizon)[0.137],
  table.cell(align: center + horizon)[0.850],
  table.cell(align: center + horizon)[0.567],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.718],
  table.cell(align: center + horizon)[0.055],
  table.cell(align: center + horizon)[0.519],
  table.cell(align: center + horizon)[0.084],
  table.cell(align: center + horizon)[0.658],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: left + horizon)[0.015],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.691],
  table.cell(align: center + horizon)[0.111],
  table.cell(align: center + horizon)[0.502],
  table.cell(align: center + horizon)[0.169],
  table.cell(align: center + horizon)[0.710],
  table.cell(align: center + horizon)[0.333],
  table.cell(align: left + horizon)[0.015],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.689],
  table.cell(align: center + horizon)[0.053],
  table.cell(align: center + horizon)[0.462],
  table.cell(align: center + horizon)[0.103],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.167],
  table.cell(align: left + horizon)[0.015],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.685],
  table.cell(align: center + horizon)[0.087],
  table.cell(align: center + horizon)[0.523],
  table.cell(align: center + horizon)[0.131],
  table.cell(align: center + horizon)[0.767],
  table.cell(align: center + horizon)[0.367],
  table.cell(align: left + horizon)[0.015],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.725],
  table.cell(align: center + horizon)[0.097],
  table.cell(align: center + horizon)[0.544],
  table.cell(align: center + horizon)[0.158],
  table.cell(align: center + horizon)[0.906],
  table.cell(align: center + horizon)[0.313],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.684],
  table.cell(align: center + horizon)[0.087],
  table.cell(align: center + horizon)[0.500],
  table.cell(align: center + horizon)[0.118],
  table.cell(align: center + horizon)[0.883],
  table.cell(align: center + horizon)[0.542],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.733],
  table.cell(align: center + horizon)[0.037],
  table.cell(align: center + horizon)[0.373],
  table.cell(align: center + horizon)[0.167],
  table.cell(align: center + horizon)[0.900],
  table.cell(align: center + horizon)[0.167],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.633],
  table.cell(align: center + horizon)[0.091],
  table.cell(align: center + horizon)[0.417],
  table.cell(align: center + horizon)[0.132],
  table.cell(align: center + horizon)[0.883],
  table.cell(align: center + horizon)[0.400],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.676],
  table.cell(align: center + horizon)[0.126],
  table.cell(align: center + horizon)[0.494],
  table.cell(align: center + horizon)[0.184],
  table.cell(align: center + horizon)[0.833],
  table.cell(align: center + horizon)[0.250],
  table.cell(align: left + horizon)[0.06],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.720],
  table.cell(align: center + horizon)[0.097],
  table.cell(align: center + horizon)[0.503],
  table.cell(align: center + horizon)[0.177],
  table.cell(align: center + horizon)[0.704],
  table.cell(align: center + horizon)[0.500],
  table.cell(align: left + horizon)[0.06],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.713],
  table.cell(align: center + horizon)[0.033],
  table.cell(align: center + horizon)[0.425],
  table.cell(align: center + horizon)[0.078],
  table.cell(align: center + horizon)[0.733],
  table.cell(align: center + horizon)[0.333],
  table.cell(align: left + horizon)[0.06],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.695],
  table.cell(align: center + horizon)[0.062],
  table.cell(align: center + horizon)[0.519],
  table.cell(align: center + horizon)[0.091],
  table.cell(align: center + horizon)[0.817],
  table.cell(align: center + horizon)[0.250],
  table.cell(align: left + horizon)[0.06],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.658],
  table.cell(align: center + horizon)[0.068],
  table.cell(align: center + horizon)[0.442],
  table.cell(align: center + horizon)[0.104],
  table.cell(align: center + horizon)[0.761],
  table.cell(align: center + horizon)[0.125],
)
}, size: 7.1pt, long: false)

== 12.3　使用计数结局训练 DNN

请记住,计数数据(0、1、2、…)在统计学中通常用 Poisson 回归或负二项回归建模。在 DNN 世界中,目前 Keras 中只有 Poisson DNN 模型可用,其关键要素模仿统计学中的广义线性模型。因此,它在 Keras 中的构建使用 Poisson 分布的负对数似然作为损失函数;对于输出层,你可以使用 Keras 中可用的指数激活函数(广义线性模型中 log 连接的逆),它保证仅有正结局。也可以使用 RELU 激活函数来保证正结局。

一般而言,在 Keras 中为计数结局定义 DNN 模型与之前研究的连续、二分类和分类单变量响应数据非常相似。如果我们只对预测一个响应变量感兴趣,只需在输出层指定一个 unit;但如果我们对预测五个计数响应变量感兴趣,需要为每个想预测的响应指定一个 unit。此外,添加隐藏层的过程与连续、二分类和分类(或有序)数据完全相同,使用相同的激活函数,例如所有隐藏层使用 RELU,因为模型的拟合过程与连续、二分类和有序单变量结局的拟合过程完全相同。然而,一些关键差异在编译和预测过程中。在编译过程中,需要指定作为 Poisson 分布负对数似然创建的 “poisson” 损失函数;对于指标,我们仍可使用均方误差指标;然而,在预测过程中,应使用 `predict()` 函数,只有当我们像指数激活函数那样在输出层指定合适的激活函数时,它才会只产生正值。下面我们给出一个用计数结局训练 DNN 的说明性示例。

=== 例 12.3

计数数据。这个玩具数据集包含 115 个品系,在三个环境(Batan2012、Batan2014 和 Chunchi2014)中评估,每个环境中创建了两个区组。该数据集的观测总数为 649。数据集记为 `Data_Count_Toy.RData`。计数响应变量的最小值为 0,最大值为 17。

对计数数据建模和预测不仅在植物育种中重要,而且在健康、金融、社会科学等领域也非常常见。广义线性模型已被广泛用于对计数响应变量建模,但很多时候无法捕获复杂的数据模式。因此,深度人工神经网络伞下的非线性 Poisson 回归对于计数数据建模和提高预测精度至关重要。下面给出为计数数据实施 DNN 模型的细节。

调优过程通过创建标志完成,如下所示;它们应放在名为 `Code_Tuning_With_Flags_Count_Lasso.R` 的文件中,该文件在附录 3 中使用。

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.0),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",56),
 flag_integer("Epoch1",1000),
 flag_numeric("learning_rate", 0.001),
 flag_numeric("val_split",0.2),
 flag_numeric("Lasso_par",0.001))
####b) Defining the DNN model
build_model<-function() {
model <- keras_model_sequential()
model %>%
 layer_dense(units =FLAGS$units, kernel_regularizer=regularizer_l1(FLAGS$Lasso_par),activation =FLAGS$activation1, input_shape = c(dim(X_trII)[2])) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, kernel_regularizer=regularizer_l1(FLAGS$Lasso_par),activation =FLAGS$activation1) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, kernel_regularizer=regularizer_l1(FLAGS$Lasso_par),activation =FLAGS$activation1) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, kernel_regularizer=regularizer_l1(FLAGS$Lasso_par),activation =FLAGS$activation1) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units=1, activation ="exponential")
#####c) Compiling the DNN model
model %>% compile(
 loss = "poisson",
 optimizer =optimizer_adam(lr=FLAGS$learning_rate),
 metrics =c('mse'))
model}
model<-build_model()
model %>% summary()
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
early_stop <- callback_early_stopping(monitor = "val_loss",mode='min',patience =30)
###########d) Fitting the DNN model#################
model_Final<-build_model()
model_fit_Final<-model_Final %>% fit(
 X_trII, y_trII,
 epochs =FLAGS$Epoch1, batch_size =FLAGS$batchsize1,
 shuffled=T,
 validation_split =FLAGS$val_split,
 verbose=0,callbacks = list(early_stop,print_dot_callback))
```

同样,在 a) 部分定义默认标志;在 b) 部分定义用于计数数据的 DNN,其中显著差异是输出层使用指数激活函数;需要指出,每个隐藏层除了 dropout 外还使用 Lasso(L1)正则化。在 c) 部分,相关部分是:(1) 指定 Poisson 损失函数;(2) 使用均方误差作为评估预测性能的指标;而拟合过程与连续、二分类和分类或有序结局完全相同。

然后,上述标志在附录 3 中被调用,使用以下网格搜索:

```
runs.sp<-tuning_run("Code_Tuning_With_Flags_Count_Lasso.R",
  runs_dir = '_tuningE1',
  flags=list(dropout1= c(0),
  units = c(67,150),
  activation1=("relu"),
  batchsize1=c(28),
  Epoch1=c(1000),
  learning_rate=c(Learn_val[e]),
  val_split=c(0.2),
  Lasso_par=c(0.001,0.01)), sample=1,confirm =FAL SE,echo =F)
```

从上面的随机网格搜索中,我们观察到构成网格并应评估的超参数总数为四个(两个正则化参数和两个 units)。附录 3 中给出的代码用于获得表 12.3 中的结果,以及用五个正则化值(0.005、0.01、0.015、0.03 和 0.06)、五外层折与五内部折交叉验证以及四个隐藏层评估预测性能。

#tabx("12.3", [具有四个隐藏层和 Ridge 正则化时不同正则化值下计数数据的预测性能], {
table(columns: (2.20fr, 1.37fr, 0.74fr, 0.95fr, 0.84fr, 0.84fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[正则化值]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]]
  ),
  table.cell(align: left + horizon)[0.005],
  table.cell(align: left + horizon)[Batan2012],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[1.787],
  table.cell(align: center + horizon)[0.2466],
  table.cell(align: center + horizon)[0.8752],
  table.cell(align: center + horizon)[0.0276],
  table.cell(align: left + horizon)[0.005],
  table.cell(align: left + horizon)[Batan2014],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[1.7613],
  table.cell(align: center + horizon)[0.1572],
  table.cell(align: center + horizon)[0.8864],
  table.cell(align: center + horizon)[0.0171],
  table.cell(align: left + horizon)[0.005],
  table.cell(align: left + horizon)[Chunchi2014],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[15.0395],
  table.cell(align: center + horizon)[2.2348],
  table.cell(align: center + horizon)[0.6663],
  table.cell(align: center + horizon)[0.0122],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[Batan2012],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[2.5557],
  table.cell(align: center + horizon)[0.1534],
  table.cell(align: center + horizon)[0.9026],
  table.cell(align: center + horizon)[0.0467],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[Batan2014],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[2.2408],
  table.cell(align: center + horizon)[0.0878],
  table.cell(align: center + horizon)[0.9093],
  table.cell(align: center + horizon)[0.0109],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[Chunchi2014],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[13.9118],
  table.cell(align: center + horizon)[2.176],
  table.cell(align: center + horizon)[0.5964],
  table.cell(align: center + horizon)[0.0227],
  table.cell(align: left + horizon)[0.015],
  table.cell(align: left + horizon)[Batan2012],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[1.8293],
  table.cell(align: center + horizon)[0.3306],
  table.cell(align: center + horizon)[0.8662],
  table.cell(align: center + horizon)[0.0378],
  table.cell(align: left + horizon)[0.015],
  table.cell(align: left + horizon)[Batan2014],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[1.7998],
  table.cell(align: center + horizon)[0.2559],
  table.cell(align: center + horizon)[0.8874],
  table.cell(align: center + horizon)[0.0226],
  table.cell(align: left + horizon)[0.015],
  table.cell(align: left + horizon)[Chunchi2014],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[15.1706],
  table.cell(align: center + horizon)[1.8295],
  table.cell(align: center + horizon)[0.6334],
  table.cell(align: center + horizon)[0.0153],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[Batan2012],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[2.2634],
  table.cell(align: center + horizon)[0.2003],
  table.cell(align: center + horizon)[0.9072],
  table.cell(align: center + horizon)[0.0295],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[Batan2014],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[2.2277],
  table.cell(align: center + horizon)[0.2537],
  table.cell(align: center + horizon)[0.9055],
  table.cell(align: center + horizon)[0.0174],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[Chunchi2014],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[13.0655],
  table.cell(align: center + horizon)[1.7221],
  table.cell(align: center + horizon)[0.5856],
  table.cell(align: center + horizon)[0.0199],
  table.cell(align: left + horizon)[0.06],
  table.cell(align: left + horizon)[Batan2012],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[2.2384],
  table.cell(align: center + horizon)[0.2008],
  table.cell(align: center + horizon)[0.8975],
  table.cell(align: center + horizon)[0.016],
  table.cell(align: left + horizon)[0.06],
  table.cell(align: left + horizon)[Batan2014],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[2.0308],
  table.cell(align: center + horizon)[0.2055],
  table.cell(align: center + horizon)[0.9078],
  table.cell(align: center + horizon)[0.0275],
  table.cell(align: left + horizon)[0.06],
  table.cell(align: left + horizon)[Chunchi2014],
  table.cell(align: left + horizon)[计数],
  table.cell(align: center + horizon)[13.8051],
  table.cell(align: center + horizon)[1.3726],
  table.cell(align: center + horizon)[0.6511],
  table.cell(align: center + horizon)[0.0391],
)
}, size: 7.8pt, long: false)

== 12.4　使用多变量结局训练 DNN

训练具有多变量结局的模型对植物育种者非常重要,因为他们对预测多个性状感兴趣。在植物育种背景下,同时预测多个性状的多变量模型称为多性状模型。有证据表明,多性状模型能更高效地捕获性状之间的复杂关系,因此与单变量模型相比,很多时候能改善预测性能。统计多性状模型捕获性状之间的相关性以及品系之间的相关性。

有证据表明(不仅在基因组选择中),性状之间的相关性越大,多性状分析的预测性能越好(Jia and Jannink 2012; Jiang et al. 2015)。He 等(2016)和 Schulthess 等(2017)发现多性状分析相对于单变量分析有显著改善,而 Calus and Veerkamp(2011)、Montesinos-López 等(2016)、Montesinos-López 等(2018a, b)以及 Montesinos-López 等(2019)发现多变量分析相对于单变量分析有适度改善。此外,在多性状模型背景下,它有助于阐明每个研究的自变量对因多变量变量的关系和影响(Castro et al. 2013; Huang et al. 2015)。

尽管统计多性状模型主要对连续结局具有积极优势,但尚未能为其他类型的多变量响应变量(二分类、分类和计数)开发高效模型,并且仍缺乏针对混合结局(连续、二分类、分类和计数)的高效模型。统计文献中已有一些进展,但大多数对大型数据集不够高效。然而,如 Montesinos-López 等(2018b, c)和 Montesinos-López 等(2019)的两篇出版物所示,深度学习方法有能力为每种响应变量类型高效实施单变量和多变量模型,甚至对混合结局也是如此(Chollet and Alliare 2017)。因此,本节将展示如何对连续结局、多性状二分类结局、多性状分类结局、多性状计数结局以及至少两种响应变量类型组合(连续与二分类;连续与分类;连续与计数;分类与计数等)的多性状混合结局实施多性状分析,甚至包括连续、二分类、分类和计数四种结局类型。接下来,将说明所有性状均为连续时的多性状结局 DNN 训练过程。

=== 12.4.1　具有多变量连续结局的 DNN

用于说明如何训练多变量连续结局的数据集称为 MaizeToy 数据集。该数据集包含 30 个品系,在三个环境(EBU、KAT 和 KTI)中测定;因此观测总数为 90。此外,每个观测测定了三个连续性状,这些性状为 Yield、ASI 和 PH。基因组信息包含在基因组关系矩阵 `genoMaizeToy.R` 中。

下面给出用于训练连续结局的默认标志。这些标志应放在名为 `Code_Tuning_With_Flags_MT_normal.R` 的 R(R Core Team 2019)代码中。

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.05),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",56),
 flag_integer("Epoch1",1000),
 flag_numeric("learning_rate", 0.001),
 flag_numeric("val_split",0.2))
####b) Defining the multi-trait DNN model
input <- layer_input(shape=dim(X_trII)[2],name="covars")
# add hidden layers
base_model <- input %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1)
# add output 1
yhat1 <- base_model %>%
 layer_dense(units=1, name="response_1")
# add output 2
yhat2 <- base_model %>%
 layer_dense(units= 1, name="response_2")
# add output 3
yhat3 <- base_model %>%
 layer_dense(units= 1,name="response_3")
#c) Compiling the multi-trait model
model <- keras_model(input,list(response_1=yhat1,response_2=yhat2,response_3=yhat3)) %>% compile(optimizer =optimizer_adam(lr=FLAGS$learning_rate),
 loss=list(response_1="mse",response_2="mse", response_3="mse"),
 metrics=list(response_1="mse",response_2="mse",response_3="mse"),
 loss_weights=list(response_1=0.99,response_2=1.8,response_3=0.069))
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")
 })
early_stop <- callback_early_stopping(monitor = c("val_loss"),mode='min', patience =50)
# d) Fitting multi-trait model
model_fit <- model %>%
 fit(x=X_trII,
 y=list(response_1=y_trII[,1],response_2=y_trII[,2],response_3=y_trII[,3]),
 epochs=FLAGS$Epoch1,
 batch_size =FLAGS$batchsize1,
 validation_split=FLAGS$val_split,
 verbose=0, callbacks = list(early_stop,print_dot_callback))
```

在 a) 部分定义默认标志,其定义与单变量结局完全相同。在 b) 部分定义多性状 DNN 模型:通过 `layer_input()` 提供输入信息的维度(自变量数),然后添加隐藏层。本例中只指定三个隐藏层,每层通过 `layer_dropout()` 添加 dropout。然后添加三个输出层,对应多性状 DNN 模型的三个性状。三个输出层各使用一个 unit 和线性激活函数(无需显式指定),因为假设三个性状均为连续。接下来,在 c) 部分进行编译过程;这里与单变量 DNN 模型一样,需要指定损失函数、优化器和用于评估预测性能的指标。指定的优化器与单变量 DNN 模型完全相同。然而,指定损失函数和指标时,需要为每个性状(结局)指定损失函数和指标,它们需要与每个性状的响应类型一致。本例中我们有三个连续性状,因此为每个性状指定均方误差(mse)作为损失函数和指标;然而,对于具有不同结局类型的性状,实践者应指定适合每种性状类型的损失函数和指标。多性状 DNN 模型的编译过程相对于单变量 DNN 模型有两个差异。第一,在 Keras 中需要使用 `list()` 指定所研究的性状,其中以逗号分隔提供所研究性状的名称。第二,需要为每个性状指定 `loss_weights`。一种简单方法是对所有性状使用相同权重:例如若有三个性状则使用 (1,1,1) 或 (0.3333, 0.3333, 0.3333),当所有性状处于同一尺度时该方法有效;但当性状处于不同尺度时,我们建议为每个连续性状使用不同权重。本例中使用了不同权重,因为每个性状具有不同尺度,权重构建如下:(1) 首先计算每个性状的中位数;(2) 然后计算每个性状的 0.25 和 0.75 分位数;(3) 接着计算中位数与两个分位数之间绝对值的最大距离;(4) 然后以计算出的距离作为第一个性状(GY)的权重;(5) 然后以第一个性状距离除以第二个性状距离所得值作为第二个性状的权重,最后第三个性状的权重也通过第一个性状距离除以第三个性状距离获得。最后,在 d) 部分完成拟合过程,它与单变量 DNN 模型的拟合过程相同,不同之处在于响应变量的训练集以列表提供。这些步骤只是对某些数据集可能有效的建议,但不保证对所有数据集都有效。

接下来,我们调用标志代码 `Code_Tuning_With_Flags_MT_normal.R`。附录 4 使用它实施调优过程以选择最佳超参数组合;在选择最佳超参数组合后,用最优超参数重新拟合多性状 DNN,并用该重新拟合的模型通过交叉验证评估预测性能。该代码中实施的网格搜索如下:

```
 runs.sp<-tuning_run("Code_Tuning_With_Flags_MT_normal.R",runs_dir = '_tuningE1',
 flags=list(dropout1= c(0,0.05),
   units = c(56,97),
   activation1=("relu"),
   batchsize1=c(22),
   Epoch1=c(1000),
   learning_rate=c(0.001),
   val_split=c(0.25)), sample=0.5, confirm =FALSE,echo =F)
```

实施最后一个随机网格搜索(`sample = 0.5`)的结果见表 12.4,该网格由两个 dropout 值(0、0.05)和两个 units 值(56、97)产生四种超参数组合。表 12.4 显示,就 Pearson 相关和 MAAPE 而言,性状 PH 获得最佳预测。

#tabx("12.4", [三个隐藏层且不含基因型×环境互作时三个连续性状的预测性能], {
table(columns: (1.37fr, 0.74fr, 0.95fr, 1.26fr, 0.84fr, 1.05fr, 1.05fr, 0.95fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Pearson]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[Pearson]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]]
  ),
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.2643],
  table.cell(align: center + horizon)[0.1593],
  table.cell(align: center + horizon)[0.1797],
  table.cell(align: center + horizon)[0.0214],
  table.cell(align: center + horizon)[1.871],
  table.cell(align: center + horizon)[0.3754],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.2834],
  table.cell(align: center + horizon)[0.1287],
  table.cell(align: center + horizon)[0.0835],
  table.cell(align: center + horizon)[0.0134],
  table.cell(align: center + horizon)[0.3899],
  table.cell(align: center + horizon)[0.1735],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.088],
  table.cell(align: center + horizon)[0.1992],
  table.cell(align: center + horizon)[0.1756],
  table.cell(align: center + horizon)[0.0158],
  table.cell(align: center + horizon)[1.5099],
  table.cell(align: center + horizon)[0.3677],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[ASI],
  table.cell(align: center + horizon)[0.0924],
  table.cell(align: center + horizon)[0.2167],
  table.cell(align: center + horizon)[0.2936],
  table.cell(align: center + horizon)[0.0324],
  table.cell(align: center + horizon)[0.5816],
  table.cell(align: center + horizon)[0.1267],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[ASI],
  table.cell(align: center + horizon)[−0.0234],
  table.cell(align: center + horizon)[0.2562],
  table.cell(align: center + horizon)[0.6847],
  table.cell(align: center + horizon)[0.0597],
  table.cell(align: center + horizon)[1.2333],
  table.cell(align: center + horizon)[0.2179],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[ASI],
  table.cell(align: center + horizon)[−0.1824],
  table.cell(align: center + horizon)[0.2311],
  table.cell(align: center + horizon)[0.2631],
  table.cell(align: center + horizon)[0.0314],
  table.cell(align: center + horizon)[1.1295],
  table.cell(align: center + horizon)[0.4023],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[PH],
  table.cell(align: center + horizon)[0.4658],
  table.cell(align: center + horizon)[0.149],
  table.cell(align: center + horizon)[0.0628],
  table.cell(align: center + horizon)[0.0122],
  table.cell(align: center + horizon)[351.9016],
  table.cell(align: center + horizon)[158.214],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[PH],
  table.cell(align: center + horizon)[0.5608],
  table.cell(align: center + horizon)[0.0711],
  table.cell(align: center + horizon)[0.0346],
  table.cell(align: center + horizon)[0.0028],
  table.cell(align: center + horizon)[87.6928],
  table.cell(align: center + horizon)[9.4417],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[PH],
  table.cell(align: center + horizon)[0.4839],
  table.cell(align: center + horizon)[0.1397],
  table.cell(align: center + horizon)[0.0613],
  table.cell(align: center + horizon)[0.0106],
  table.cell(align: center + horizon)[289.4436],
  table.cell(align: center + horizon)[83.5068],
)
}, size: 7.1pt, long: false)

=== 12.4.2　具有多变量二分类结局的 DNN

为了说明多变量二分类 DNN 模型的训练过程,我们使用与本章例 12.1 相同的数据集(`Data_Toy_EYT.RData`)。如例 12.1 所解释,该数据集包含四个环境(Bed5IR、EHT、Flat5IR 和 LHT)、每个环境 40 个品系、一个 40 × 40 阶基因组关系矩阵、四个性状(DTHD、DTMT、GY 和 Height),其中 DTHD 和 DTMT 是有序性状,GY 是连续性状,Height 是二分类性状。然而,为了实施多变量二分类 DNN 模型,我们将有序性状 DTHD 和 DTMT 转换为二分类性状,将水平 1 设为 0,水平 2 和 3 设为 1。因此,多变量二分类 DNN 模型的说明使用以下三个性状完成:DTHD、DTMT 和 Height。

下面给出训练多变量二分类结局的默认标志。它们应放在名为 `Code_Tuning_With_Flags_MT_Binary.R` 的 R 代码(R Core Team 2019)中。

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.05),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",56),
 flag_integer("Epoch1",1000),
 flag_numeric("learning_rate", 0.001),
 flag_numeric("val_split",0.2))
####b) Defining the multi-trait DNN model
input <- layer_input(shape=dim(X_trII)[2],name="covars")
# add hidden layers
base_model <- input %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1)
# add output 1
yhat1 <- base_model %>%
 layer_dense(units=1,activation="sigmoid", name="response_1")
# add output 2
yhat2 <- base_model %>%
 layer_dense(units= 1, activation="sigmoid",name="response_2")
# add output 3
yhat3 <- base_model %>%
 layer_dense(units= 1, activation="sigmoid",name="response_3")
#c) Compiling the multi-trait model
model <- keras_model(input,list(response_1=yhat1,response_2=yhat2,response_3=yhat3)) %>%
 compile(optimizer =optimizer_adam(lr=FLAGS$learning_rate),
 loss=list(response_1="binary_crossentropy",response_2="binary_crossentropy",
  response_3= "binary_crossentropy"),
 metrics=list(response_1="accuracy",response_2="accuracy",response_3="accuracy"),
 loss_weights=list(response_1=1,response_2=1,response_3=1)) ###1,3.2,0.024
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")
 })
early_stop <- callback_early_stopping(monitor = c("val_loss"),mode='min', patience =50)
# d) Fitting multi-trait model
model_fit <- model %>%
 fit(x=X_trII,
 y=list(response_1=y_trII[,1],response_2=y_trII[,2],response_3=y_trII[,3]),
 epochs=FLAGS$Epoch1,
 batch_size =FLAGS$batchsize1,
 validation_split=FLAGS$val_split,
 verbose=0, callbacks = list(early_stop,print_dot_callback))
```

在 a) 中也给出了实施多性状二分类 DNN 模型的默认标志。在 b) 中定义多性状二分类 DNN 模型,我们可以看到添加输入维度和隐藏层的过程与多性状连续 DNN 模型完全相同。此外,输出层数量取决于所研究的性状数,即如果研究三个性状,需要指定三个输出层,每个输出层一个 unit,如同连续多变量结局所做的那样;但关键区别在于现在对于二分类多变量结局,输出层不使用线性激活函数,而是对每个输出层使用 sigmoid 激活函数,因为我们处理的是二分类多变量结局。多性状二分类 DNN 模型在 c) 部分编译;该过程与多性状连续 DNN 模型的编译过程非常相似,不同之处在于现在对每个研究的性状使用 `binary_crossentropy` 损失函数,并且对每个二分类性状使用准确率作为指标,同时对三个性状中的每一个使用相同权重(本例中为 1、1 和 1)。现在使用相同权重是因为研究的三个性状具有相同的响应变量类型和尺度。最后,d) 部分给出拟合过程代码,与多性状连续 DNN 模型完全相同。

这些标志(`Code_Tuning_With_Flags_MT_Binary.R`)可用于附录 4,只需进行上述一些小的修改,涉及:(1) 输出层使用的激活函数;(2) 每个性状使用的损失函数,因为现在应使用 `binary_crossentropy`;(3) 每个性状使用的指标,因为现在应对每个性状使用准确率;(4) 编译过程中使用的权重,因为现在对每个性状使用相同权重;(5) 预测过程,因为我们将替换附录 4 中的以下代码:

```
 # predict values for test set
 Yhat<-predict(model,X_tst)%>%
 data.frame()%>%
 setNames(colnames(y_trn))
 YP=Yhat
```

用以下代码来保证二分类预测:

```
 # predict values for test set
 Yhat<-predict(model,X_tst)%>%
 data.frame()%>%
 setNames(colnames(y_trn))
 YP=matrix(NA,ncol=ncol(y2),nrow=nrow(Yhat))
 head(Yhat)
 P_T1=ifelse(Yhat[,1]>0.5,1,0)
 P_T2=ifelse(Yhat[,2]>0.5,1,0)
 P_T3=ifelse(Yhat[,3]>0.5,1,0)
 YP[,1]=P_T1
 YP[,2]=P_T2
 YP[,3]=P_T3
```

由于 `sample = 0.5`,使用了随机网格搜索,多性状二分类 DNN 模型下的预测如下所示:

```
 runs.sp<-tuning_run("Code_Tuning_With_Flags_MT_Binary.R",runs_dir = '_tuningE1',
  flags=list(dropout1= c(0,0.05),
  units = c(56,97),
  activation1=("relu"),
  batchsize1=c(22),
  Epoch1=c(1000),
  learning_rate=c(0.001),
  val_split=c(0.25)), sample=0.5,confirm =FALSE,echo =F)
```

这种随机网格搜索的重要之处在于,`tuning_run()` 函数调用上述为多性状二分类 DNN 模型训练过程开发的标志。此外,网格搜索的超参数总数为四,因为除 dropout 有两个值(0、0.05)和 units 有另外两个值(56、97)外,所有超参数都设为一个唯一值。需要指出,在总共四种超参数组合中,只评估了两种,因为我们通过指定 `sample = 0.5` 实施了随机网格搜索。

表 12.5 给出了用于训练多性状二分类 DNN 模型的五外层折交叉验证平均的预测性能,报告的预测性能指标包括 PCCC、Kappa 系数、灵敏度和特异度。从这些结果可以明显看出,最佳预测属于性状 DTHD 和 DTMT。对于所有性状—环境组合,PCCC 都大于 0.5,即大于随机正确分类的概率,因为我们处理的是二分类结局。

#tabx("12.5", [具有三个隐藏层、含基因型×环境互作和五外层折交叉验证时多变量二分类数据的预测性能], {
table(columns: (0.84fr, 0.95fr, 0.74fr, 0.95fr, 0.74fr, 1.05fr, 1.37fr, 1.37fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[PCCC]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Kappa]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[Kappa]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[灵敏度]],
    table.cell(align: center + horizon)[#text(weight: "bold")[特异度]]
  ),
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.800],
  table.cell(align: center + horizon)[0.109],
  table.cell(align: center + horizon)[0.533],
  table.cell(align: center + horizon)[0.209],
  table.cell(align: center + horizon)[0.700],
  table.cell(align: center + horizon)[0.888],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.775],
  table.cell(align: center + horizon)[0.047],
  table.cell(align: center + horizon)[0.452],
  table.cell(align: center + horizon)[0.104],
  table.cell(align: center + horizon)[0.767],
  table.cell(align: center + horizon)[0.808],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.775],
  table.cell(align: center + horizon)[0.061],
  table.cell(align: center + horizon)[0.437],
  table.cell(align: center + horizon)[0.192],
  table.cell(align: center + horizon)[0.700],
  table.cell(align: center + horizon)[0.819],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.040],
  table.cell(align: center + horizon)[0.344],
  table.cell(align: center + horizon)[0.140],
  table.cell(align: center + horizon)[0.693],
  table.cell(align: center + horizon)[0.751],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.800],
  table.cell(align: center + horizon)[0.109],
  table.cell(align: center + horizon)[0.533],
  table.cell(align: center + horizon)[0.209],
  table.cell(align: center + horizon)[0.888],
  table.cell(align: center + horizon)[0.700],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.775],
  table.cell(align: center + horizon)[0.047],
  table.cell(align: center + horizon)[0.452],
  table.cell(align: center + horizon)[0.104],
  table.cell(align: center + horizon)[0.808],
  table.cell(align: center + horizon)[0.767],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.775],
  table.cell(align: center + horizon)[0.061],
  table.cell(align: center + horizon)[0.437],
  table.cell(align: center + horizon)[0.192],
  table.cell(align: center + horizon)[0.819],
  table.cell(align: center + horizon)[0.700],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.040],
  table.cell(align: center + horizon)[0.344],
  table.cell(align: center + horizon)[0.140],
  table.cell(align: center + horizon)[0.751],
  table.cell(align: center + horizon)[0.693],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.575],
  table.cell(align: center + horizon)[0.031],
  table.cell(align: center + horizon)[0.115],
  table.cell(align: center + horizon)[0.065],
  table.cell(align: center + horizon)[0.520],
  table.cell(align: center + horizon)[0.607],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.850],
  table.cell(align: center + horizon)[0.061],
  table.cell(align: center + horizon)[0.670],
  table.cell(align: center + horizon)[0.123],
  table.cell(align: center + horizon)[0.760],
  table.cell(align: center + horizon)[0.910],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.725],
  table.cell(align: center + horizon)[0.073],
  table.cell(align: center + horizon)[0.363],
  table.cell(align: center + horizon)[0.152],
  table.cell(align: center + horizon)[0.850],
  table.cell(align: center + horizon)[0.550],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.040],
  table.cell(align: center + horizon)[0.492],
  table.cell(align: center + horizon)[0.074],
  table.cell(align: center + horizon)[0.800],
  table.cell(align: center + horizon)[0.767],
)
}, size: 7.1pt, long: false)

=== 12.4.3　具有多变量有序结局的 DNN

为说明多变量有序或分类 DNN 模型的训练,我们使用本章例 12.1 中以及之前训练多变量二分类 DNN 模型时使用的相同数据集(`Data_Toy_EYT.RData`)。然而,现在多变量有序 DNN 模型的实施使用性状 DTHD、DTMT 和 GY,但由于 GY 是连续性状,按以下方式将其转换为有序结局:如果 GY 小于 3.2,则结局设为 0;如果 3.2 \< GY \< 5.8,则结局设为 1;如果 5.8 \< GY \< 6.2,则有序结局设为 2;最后如果 GY \> 6.2,则结局设为 3。这意味着多变量有序 DNN 模型的训练使用三个性状(DTHD、DTMT 和 GY),其中前两个有三个水平,最后一个有四个水平。

下面给出我们建议放在名为 `Code_Tuning_With_Flags_MT_Ordinal.R` 的 R(R Core Team 2019)文件中的默认标志。

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.05),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",56),
 flag_integer("Epoch1",1000),
 flag_numeric("learning_rate", 0.001),
 flag_numeric("val_split",0.2))
####b) Defining the multi-trait ordinal DNN model
input <- layer_input(shape=dim(X_trII)[2],name="covars")
# add hidden layers
base_model <- input %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1)
# add output 1
yhat1 <- base_model %>%
 layer_dense(units=3,activation="softmax", name="response_1")
# add output 2
yhat2 <- base_model %>%
 layer_dense(units= 3, activation="softmax",name="response_2")
# add output 3
yhat3 <- base_model %>%
 layer_dense(units= 4, activation="softmax",name="response_3")
#c) Compiling the multi-trait ordinal DNN model
model <- keras_model(input,list(response_1=yhat1,response_2=yhat2,response_3=yhat3)) %>%compile(optimizer =optimizer_adam(lr=FLAGS$learning_rate),
loss=list(response_1="categorical_crossentropy",response_2="categorical_crossentropy",
  response_3="categorical_crossentropy"),
metrics=list(response_1="accuracy",response_2="accuracy",response_3="accuracy"),
loss_weights=list(response_1=1,response_2=1,response_3=1))
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")
 })
early_stop <- callback_early_stopping(monitor = c("val_loss"),mode='min', patience =50)
# d) Fitting multi-trait model
model_fit <- model %>%
 fit(x=X_trII,
 y=list(response_1=y_trII[,1],response_2=y_trII[,2],response_3=y_trII[,3]),
 epochs=FLAGS$Epoch1,
 batch_size =FLAGS$batchsize1,
 validation_split=FLAGS$val_split,
 verbose=0, callbacks = list(early_stop,print_dot_callback))
```

实施多性状有序 DNN 模型的默认标志在 a) 部分。在 b) 中定义多性状分类 DNN 模型,其实施与二分类结局相同,但有两个例外:(1) 现在输出层中每个性状使用 softmax 激活函数;(2) 每个输出层的 units 数取决于每个研究性状的类别数,本例中第一、第二和第三个性状分别为 3、3 和 4。关于编译过程(c 部分),与多性状二分类 DNN 模型的编译相同,不同之处在于现在每个研究性状使用 `categorical_crossentropy` 损失函数。最后,拟合过程代码(d 部分)与多性状二分类 DNN 模型完全相同。

上述用于训练多变量有序结局的标志(`Code_Tuning_With_Flags_MT_Ordinal.R`)可用于附录 4,并进行以下修改:(1) 每个输出层使用 softmax 激活函数;(2) 每个性状使用 `categorical_crossentropy`;(3) 每个性状使用准确率作为指标;(4) 每个性状使用相同权重;(5) 替换附录 4 中的以下代码:

```
 # predict values for test set
 Yhat<-predict(model,X_tst)%>%
 data.frame()%>%
 setNames(colnames(y_trn))
 YP=Yhat
```

使用以下代码获得分类结局作为预测:

```
 Yhat<-predict(model,X_tst)%>%
 data.frame()%>%
 setNames(colnames(y_trn))
 YP=matrix(NA,ncol=ncol(y),nrow=nrow(Yhat))
 head(Yhat)
 P_T1=(apply(data.matrix(Yhat[,1:3]),1,which.max)-1)
 P_T2=(apply(data.matrix(Yhat[,4:6]),1,which.max)-1)
 P_T3=(apply(data.matrix(Yhat[,7:10]),1,which.max)-1)
 YP[,1]=P_T1
 YP[,2]=P_T2
 YP[,3]=P_T3
```

用于多性状分类 DNN 模型预测的随机网格搜索(因为 `sample = 0.5`)如下:

```
 runs.sp<-tuning_run("Code_Tuning_With_Flags_MT_Ordinal.R",runs_dir = '_tuningE1',
  flags=list(dropout1= c(0,0.05),
  units = c(56,97),
  activation1=("relu"),
  batchsize1=c(22),
  Epoch1=c(1000),
  learning_rate=c(0.001),
  val_split=c(0.25)), sample=0.5,confirm =FALSE,echo =F)
```

该调优过程使用随机网格搜索实施,因为在 `tuning_run()` 函数内指定了 `sample = 0.5`,这意味着在深度学习算法的每次迭代中,四种超参数组合中只应评估两种。

使用上述搜索网格所得最佳超参数组合实施多性状有序 DNN 模型的结果见表 12.6;我们可以看到,用于评估预测性能的指标与多性状二分类结局相同,但现在最佳预测在性状 DTHD 中观察到,最差的是性状 GY。然而,请注意仅凭随机机会,现在性状 DTHD 和 DTMT 的概率为 1/3,而性状 GY 的概率为 1/4,因为前两个性状有三个水平,而第三个性状有四个响应选项。

#tabx("12.6", [具有三个隐藏层、含基因型×环境互作和五外层折交叉验证时多变量有序数据的预测性能], {
table(columns: (0.74fr, 0.95fr, 0.74fr, 0.95fr, 0.74fr, 1.05fr, 1.37fr, 1.37fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[PCCC]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Kappa]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[Kappa]]],
    table.cell(align: left + horizon)[#text(weight: "bold")[灵敏度]],
    table.cell(align: center + horizon)[#text(weight: "bold")[特异度]]
  ),
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.0685],
  table.cell(align: center + horizon)[0.408],
  table.cell(align: center + horizon)[0.0922],
  table.cell(align: left + horizon)[0.6],
  table.cell(align: center + horizon)[0.5],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.0884],
  table.cell(align: center + horizon)[0.398],
  table.cell(align: center + horizon)[0.1414],
  table.cell(align: left + horizon)[0.6833],
  table.cell(align: center + horizon)[0.25],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.6],
  table.cell(align: center + horizon)[0.0919],
  table.cell(align: center + horizon)[0.426],
  table.cell(align: center + horizon)[0.1224],
  table.cell(align: left + horizon)[0.7467],
  table.cell(align: center + horizon)[0.55],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.575],
  table.cell(align: center + horizon)[0.0637],
  table.cell(align: center + horizon)[0.287],
  table.cell(align: center + horizon)[0.0855],
  table.cell(align: left + horizon)[0.6167],
  table.cell(align: center + horizon)[0.0833],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.525],
  table.cell(align: center + horizon)[0.0612],
  table.cell(align: center + horizon)[0.246],
  table.cell(align: center + horizon)[0.1179],
  table.cell(align: left + horizon)[0.8],
  table.cell(align: center + horizon)[0.3917],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.65],
  table.cell(align: center + horizon)[0.0729],
  table.cell(align: center + horizon)[0.444],
  table.cell(align: center + horizon)[0.1136],
  table.cell(align: left + horizon)[0.4583],
  table.cell(align: center + horizon)[0.6533],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.575],
  table.cell(align: center + horizon)[0.05],
  table.cell(align: center + horizon)[0.391],
  table.cell(align: center + horizon)[0.0448],
  table.cell(align: left + horizon)[0.78],
  table.cell(align: center + horizon)[0.3083],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.55],
  table.cell(align: center + horizon)[0.0848],
  table.cell(align: center + horizon)[0.24],
  table.cell(align: center + horizon)[0.1589],
  table.cell(align: left + horizon)[0.7917],
  table.cell(align: center + horizon)[0.3958],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.4],
  table.cell(align: center + horizon)[0.1275],
  table.cell(align: center + horizon)[0.141],
  table.cell(align: center + horizon)[0.1666],
  table.cell(align: left + horizon)[NaN],
  table.cell(align: center + horizon)[0.3],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.0395],
  table.cell(align: center + horizon)[0.23],
  table.cell(align: center + horizon)[0.0949],
  table.cell(align: left + horizon)[NaN],
  table.cell(align: center + horizon)[0.2],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.45],
  table.cell(align: center + horizon)[0.075],
  table.cell(align: center + horizon)[0.156],
  table.cell(align: center + horizon)[0.0846],
  table.cell(align: left + horizon)[NaN],
  table.cell(align: center + horizon)[0.4333],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.425],
  table.cell(align: center + horizon)[0.0306],
  table.cell(align: center + horizon)[−0.06],
  table.cell(align: center + horizon)[0.0579],
  table.cell(align: left + horizon)[0.5667],
  table.cell(align: center + horizon)[0.3733],
)
}, size: 7.1pt, long: false)

=== 12.4.4　具有多变量计数结局的 DNN

为说明多变量计数 DNN 模型的训练过程,我们使用名为 `Data_Multi_Count_Toy.RData` 的数据,它是名为 `Data_Count_Toy.RData` 数据的修改版本。基本修改在于修改版本有两个性状而不是一个,分别记为 y1 和 y2。因此,该数据集仍包含 115 个品系,在三个环境(Batan2012、Batan2014 和 Chunchi2014)中评估,观测总数为 298。下面给出我们建议放在名为 `Code_Tuning_With_Flags_MT_Count.R` 的 R 文件中的默认标志。

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.05),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",56),
 flag_integer("Epoch1",1000),
 flag_numeric("learning_rate", 0.001),
 flag_numeric("val_split",0.2))
####b) Defining the multi-trait count DNN model
input <- layer_input(shape=dim(X_trII)[2],name="covars")
# add hidden layers
base_model <- input %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1)
# add output 1
yhat1 <- base_model %>%
 layer_dense(units=1,activation="exponential", name="response_1")
# add output 2
yhat2 <- base_model %>%
 layer_dense(units=1, activation="exponential",name="response_2")
#c) Compiling the multi-trait ordinal DNN model
model <- keras_model(input,list(response_1=yhat1,response_2=yhat2)) %>%
 compile(optimizer =optimizer_adam(lr=FLAGS$learning_rate),
 loss=list(response_1="poisson",response_2="poisson"),
 metrics=list(response_1="mse",response_2="mse"),
 loss_weights=list(response_1=1,response_2=1))
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")
 })
early_stop <- callback_early_stopping(monitor = c("val_loss"),mode='min', patience =50)
# d) Fitting multi-trait count DNN model
model_fit <- model %>%
 fit(x=X_trII,
 y=list(response_1=y_trII[,1],response_2=y_trII[,2]),
 epochs=FLAGS$Epoch1,
 batch_size =FLAGS$batchsize1,
 validation_split=FLAGS$val_split,
 verbose=0, callbacks = list(early_stop,print_dot_callback))
```

多性状计数 DNN 模型的默认标志在 a) 部分。构建多性状计数 DNN 模型(b 部分)的过程与构建连续多变量结局非常相似,不同之处在于现在应使用指数激活函数。编译过程(c 部分)与多性状连续 DNN 模型的编译相同,不同之处在于现在每个研究性状使用 Poisson 损失函数;拟合过程(d 部分)与多性状连续 DNN 模型完全相同。

上述用于训练多变量计数结局的标志(`Code_Tuning_With_Flags_MT_Count.R`)可用于附录 4,并进行以下修改:(1) 每个输出层使用指数激活函数;(2) 每个性状使用 Poisson 损失函数;(3) 每个性状使用相同权重。

下面给出用于调优多性状计数 DNN 模型的随机网格搜索:

```
 runs.sp<-tuning_run("Code_Tuning_With_Flags_MT_Count.R",runs_dir = '_tuningE1',
 flags=list(dropout1= c(0,0.05),
   units = c(56,97),
   activation1=("relu"),
   batchsize1=c(22),
   Epoch1=c(1000),
   learning_rate=c(0.001),
   val_split=c(0.2)),sample=0.5,confirm =FALSE,echo =F)
```

同样,我们使用 `tuning_run()` 函数执行调优过程,现在由于指定了 `sample = 0.5`,以随机网格搜索完成。这里超参数总数为四,因为只有 dropout 百分比和 units 数两个超参数有两个值。

训练多性状计数数据的预测性能见表 12.7。现在用于评估准确性的指标是预测均方误差和 MAAPE。跨环境的最佳预测属于环境 Batan2012 和 Batan2014 中的性状 y1,以及环境 Chunchi2014 中的性状 y2。表 12.7 中的结果属于上述网格的最佳超参数组合。当性状处于不同尺度时,以 MSE 比较性状间的预测性能是无效的。

#tabx("12.7", [具有三个隐藏层、含基因型×环境互作和五外层折交叉验证时多变量计数数据的预测性能], {
table(columns: (0.74fr, 1.37fr, 0.84fr, 1.05fr, 0.95fr, 0.84fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]]
  ),
  table.cell(align: left + horizon)[y1],
  table.cell(align: left + horizon)[Batan2012],
  table.cell(align: center + horizon)[0.7975],
  table.cell(align: center + horizon)[0.0498],
  table.cell(align: center + horizon)[1.6228],
  table.cell(align: center + horizon)[0.1696],
  table.cell(align: left + horizon)[y1],
  table.cell(align: left + horizon)[Batan2014],
  table.cell(align: center + horizon)[0.6739],
  table.cell(align: center + horizon)[0.0648],
  table.cell(align: center + horizon)[1.175],
  table.cell(align: center + horizon)[0.3795],
  table.cell(align: left + horizon)[y1],
  table.cell(align: left + horizon)[Chunchi2014],
  table.cell(align: center + horizon)[0.7933],
  table.cell(align: center + horizon)[0.0517],
  table.cell(align: center + horizon)[22.2328],
  table.cell(align: center + horizon)[3.3194],
  table.cell(align: left + horizon)[y2],
  table.cell(align: left + horizon)[Batan2012],
  table.cell(align: center + horizon)[0.9184],
  table.cell(align: center + horizon)[0.0534],
  table.cell(align: center + horizon)[1.0801],
  table.cell(align: center + horizon)[0.3943],
  table.cell(align: left + horizon)[y2],
  table.cell(align: left + horizon)[Batan2014],
  table.cell(align: center + horizon)[0.7897],
  table.cell(align: center + horizon)[0.0619],
  table.cell(align: center + horizon)[1.0169],
  table.cell(align: center + horizon)[0.5013],
  table.cell(align: left + horizon)[y2],
  table.cell(align: left + horizon)[Chunchi2014],
  table.cell(align: center + horizon)[0.5128],
  table.cell(align: center + horizon)[0.0254],
  table.cell(align: center + horizon)[9.5645],
  table.cell(align: center + horizon)[0.7366],
)
}, size: 7.8pt, long: false)

=== 12.4.5　具有多变量混合结局的 DNN

最后,在本章中我们提供了用于训练二分类、分类、计数和连续结局 DNN 模型的关键要素。然而,通过这些 DNN 模型的实施可以清楚看出,DNN 模型是用于训练二分类、分类、计数和混合结局的单变量和多变量基因组预测模型的新工具。使用计数数据训练单变量和多变量非线性回归的能力是深度学习模型独有的,因为传统统计学习中的类似工具不够高效且仅有少数可用。但训练多变量 DNN 模型的收益仅来自于通过同时建模多个性状增加样本量,因为刚刚研究的 DNN 模型并未考虑性状的方差—协方差矩阵以捕获性状之间的相关性。然而,我们也强调 DNN 模型的训练过程非常具有挑战性,因为训练这些模型比本书研究的其他统计机器学习模型需要更多时间、思考、实验和资源,因为对于大多数统计机器学习算法,寻找最优超参数组合的搜索空间相比 DNN 模型很小。因此,我们强烈建议使用随机网格搜索(或其他新方法,如贝叶斯优化或遗传算法),因为超参数数量越大,由于超参数组合数迅速爆炸,需要评估的超参数组合数就越大。因此,仅探索总超参数组合一部分的随机网格搜索更为高效。

下面给出名为 `Code_Tuning_With_Flags_MT_Mixed.R` 的 R 文件中的默认标志。

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.05),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",56),
 flag_integer("Epoch1",1000),
 flag_numeric("learning_rate", 0.001),
 flag_numeric("val_split",0.2))
####b) Defining the DNN model
input <- layer_input(shape=dim(X_trII)[2],name="covars")
# add hidden layers
base_model <- input %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation=FLAGS$activation1) %>%
 layer_dropout(rate =FLAGS$dropout1)
# add output 1
yhat1 <- base_model %>%
 layer_dense(units = 3,activation="softmax", name="response_1")
# add output 2
yhat2 <- base_model %>%
 layer_dense(units = 1, activation="exponential",name="response_2")
# add output 3
yhat3 <- base_model %>%
 layer_dense(units = 1, name="response_3")
# add output 3
yhat4 <- base_model %>%
 layer_dense(units =1, activation="sigmoid",name="response_4")
#c) Compiling the multi-trait mixed DNN model
Model=keras_model(input,list(response_1=yhat1,response_2=yhat2,response_3=yhat3,response_4=yhat4)) %>%
 compile(optimizer =optimizer_adam(lr=FLAGS$learning_rate),
loss=list(response_1="categorical_crossentropy",response_2="mse",response_3="mse",
  response_4="binary_crossentropy"), metrics=list(response_1="accuracy",
  response_2="mse",response_3="mse",response_4="accuracy"),
  loss_weights=list(response_1=1,response_2=1,response_3=1,response_4=1))
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")
 })
early_stop <- callback_early_stopping(monitor = c("val_loss"),mode='min', patience =50)
# d) Fitting multi-trait mixed DNN model
model_fit <- model %>%
fit(x=X_trII,
 y=list(response_1=y_trII[,1],response_2=y_trII[,2],response_3=y_trII[,3],response_4=y_trII[,4]),
 epochs=FLAGS$Epoch1, batch_size =FLAGS$batchsize1, validation_split=FLAGS$val_split,
 verbose=0, callbacks =list(early_stop,print_dot_callback))
```

多性状混合结局 DNN 模型的默认标志在 a) 部分。构建多性状混合结局 DNN 模型(b 部分)的过程仅在输出指定上不同。因为现在为每个响应变量指定了激活函数:第一个响应变量是三类别的有序输出,因此指定三个神经元和 softmax 激活函数。第二个响应变量是计数,因此指定一个 unit(神经元)和指数激活函数。第三个响应变量是连续,因此只指定一个神经元和线性激活函数(默认激活函数)。最后,最后一个响应变量是二分类,因此只指定一个神经元和 sigmoid 激活函数。关于编译过程(c 部分),由于具有多变量混合结局,我们必须指定混合损失函数。因此,本例中的混合损失函数由四种损失组成:#raw("categorical_crossentropy")、“mse”、“mse” 和 #raw("binary_crossentropy"),它们分别适用于有序、计数、连续和二分类响应变量的混合结局。需要相同类型的混合来指定评估预测准确性的指标,以保证它们与响应变量一致。因此,本例中指标规范包含:“accuracy”、“mse”、“mse” 和 “accuracy”。第一个指标用于有序响应变量,第二个用于计数输出,第三个用于连续结局,最后一个用于二分类结局。拟合过程(d 部分)与之前输出只有一种尺度的多变量深度学习模型的拟合过程完全相同。

上述用于训练多变量混合结局的标志(`Code_Tuning_With_Flags_MT_Mixed.R`)可用于附录 5。

下面给出用于调优多性状混合结局 DNN 模型的网格搜索:

```
runs.sp<-tuning_run("Code_Tuning_With_Flags_MT_Mixed.R",runs_dir = '_tuningE1',
  flags=list(dropout1= c(0,0.05),
  units = c(56,97),
  activation1=("relu"),
  batchsize1=c(30),
  Epoch1=c(1000),
  learning_rate=c(0.01),
  val_split=c(0.10)),sample=0.5,confirm =FALSE,echo =F)
```

同样,我们使用 `tuning_run()` 函数执行调优过程,现在由于指定了 `sample = 1`,以完整网格搜索完成。这里超参数总数为四,因为只有 dropout 百分比和 units 数两个超参数有两个值。

训练多性状混合结局数据的预测性能见表 12.8。用于评估准确性的指标对连续和计数响应变量为 MAAPE,对有序和二分类性状为正确分类案例比例(PCCC)。用 MAAPE 评估的两个性状中,最佳预测是性状 GY;对于有序和二分类性状,我们可以看到仅包含两个类别的性状 Height 的 PCCC 更好(表 12.8)。同样,这些预测属于上述网格的最佳超参数组合。实践者应记住,我们只对计数和连续性状报告 MAAPE,因为它对有序和二分类结局没有意义。类似地,我们只对二分类和有序性状报告 PCCC,因为它对计数和连续结局没有意义。

#tabx("12.8", [具有三个隐藏层、含基因型×环境互作和五外层折交叉验证时多变量混合结局数据的预测性能], {
table(columns: (0.84fr, 0.95fr, 0.74fr, 1.05fr, 0.74fr, 0.95fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SE#sub[PCCC]]]
  ),
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[0.600],
  table.cell(align: left + horizon)[0.073],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[0.675],
  table.cell(align: left + horizon)[0.064],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[0.550],
  table.cell(align: left + horizon)[0.050],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[0.650],
  table.cell(align: left + horizon)[0.073],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[0.628],
  table.cell(align: left + horizon)[0.065],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[0.609],
  table.cell(align: left + horizon)[0.059],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[0.669],
  table.cell(align: left + horizon)[0.038],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[0.678],
  table.cell(align: left + horizon)[0.092],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[0.106],
  table.cell(align: left + horizon)[0.010],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[0.124],
  table.cell(align: left + horizon)[0.016],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[0.169],
  table.cell(align: left + horizon)[0.032],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[0.154],
  table.cell(align: left + horizon)[0.005],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[0.575],
  table.cell(align: left + horizon)[0.050],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[0.850],
  table.cell(align: left + horizon)[0.073],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[0.725],
  table.cell(align: left + horizon)[0.047],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[0.675],
  table.cell(align: left + horizon)[0.050],
)
}, size: 7.8pt, long: false)

=== 附录 1

用四个隐藏层训练单变量二分类结局的 R 代码

```
rm(list=ls())
library(BMTME)
library(tensorflow)
library(keras)
library(caret)
library(plyr)
library(tidyr)
library(dplyr)
library(tfruns)
options(bitmapType='cairo')
##########Set seed for reproducible results###################
use_session_with_seed(64)
###########Loading the EYT_Toy data set#######################
load("Data_Toy_EYT.RData")
#############Genomic relationship matrix (GRM)################
Gg=data.matrix(G_Toy_EYT)
G=Gg
dim(G)
############Phenotypic data ##################################
Data_Pheno=Pheno_Toy_EYT
head(Data_Pheno)
summary.BMTMECV <- function(results, information = 'compact', digits = 4, ...) {
 # if (!inherits(object, "BMTMECV")) stop("This function only works for objects of class 'BMTMECV'")
 results$Observed=as.factor(results$Observed)
 results$Predicted=as.factor(results$Predicted)
 results %>%
 group_by(Env, Partition) %>%
 summarise(PCCC=confusionMatrix(table(Observed,Predicted))$overall[1],
  PCCC_Lower=confusionMatrix(table(Observed,Predicted))$overall[3],
  PCCC_Upper=confusionMatrix(table(Observed,Predicted))$overall[4],
  Kappa=confusionMatrix(table(Observed,Predicted))$overall[2],
  Sensitivity=confusionMatrix(table(Observed,Predicted))$byClas[1],
  Specificity=confusionMatrix(table(Observed,Predicted))$byClas[2]) %>%
 select(Env, Partition, PCCC,PCCC_Lower,PCCC_Upper,Kappa,Sensitivity,Specificity) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> presum
 presum %>% group_by(Env) %>%
 summarise(SE_PCCC= sd(PCCC, na.rm = T)/sqrt(n()), PCCC = mean(PCCC, na.rm = T),
  SE_PCCC_Lower= sd(PCCC_Lower, na.rm = T)/sqrt(n()), PCCC_Lower = mean(PCCC_Lower, na.rm = T),
  SE_PCCC_Upper= sd(PCCC_Upper, na.rm = T)/sqrt(n()), PCCC_Upper= mean(PCCC_Upper, na.rm = T),
  SE_Kappa= sd(Kappa, na.rm = T)/sqrt(n()), Kappa = mean(Kappa, na.rm = T),
  SE_Sensitivity= sd(Sensitivity, na.rm = T)/sqrt(n()), Sensitivity = mean(Sensitivity, na.rm = T),
  SE_Specificity= sd(Specificity, na.rm = T)/sqrt(n()), Specificity = mean(Specificity, na.rm = T)) %>%
 select(Env,PCCC, SE_PCCC,PCCC_Lower, SE_PCCC_Lower,
  PCCC_Upper,SE_PCCC_Upper,Kappa,SE_Kappa, Sensitivity,SE_Sensitivity,Specificity,SE_Specificity ) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> finalSum
 out <- switch(information,
 compact = finalSum,
 complete = presum,
 extended = {
 finalSum$Partition <- 'All'
 presum$Partition <- as.character(presum$Partition)
 presum$SE_PCCC <- NA
 presum$SE_PCCC_Lower <- NA
 presum$SE_PCCC_Upper <- NA
 presum$SE_Kappa <- NA
 presum$Sensitivity<- NA
 presum$Specificity<- NA
 rbind(presum, finalSum)
 }
 )
 return(out)
}
########Creating the design matrix of lines ##################
Z1G=model.matrix(~0+as.factor(Data_Pheno$GID))
L=t(chol(Gg))
Z1G=Z1G%*%L
ZE=model.matrix(~0+as.factor(Data_Pheno$Env))
Z2GE=model.matrix(~0+Z1G:as.factor(Data_Pheno$Env))
nCV=5 ###Number of outer Cross-validation
############Selecting the response variable#######################
Y <- as.matrix(Data_Pheno[, -c(1, 2)])
####Training testing sets using the BMTME package###############
pheno <- data.frame(GID =Data_Pheno[, 1], Env =Data_Pheno[, 2],
  Response =Data_Pheno[, 3])
CrossV <- CV.KFold(pheno, DataSetID = 'GID', K = 5, set_seed = 123)
########Here are printed the testing observations of each fold#####
CrossV$CrossValidation_list
#######Final X and y=Height to use for training the model##############
y=(Data_Pheno[, 6])
length(y)
y
X=cbind(ZE,Z1G)
dim(X)
Learn_val=c(0.001,0.01,0.1,0.5,1)
Final_results=data.frame()
for (e in 1:5){
#e=1
 digits=4
 Names_Traits=colnames(Y)
 results=data.frame()
 t=1
 for (o in 1:5){
 # o=2
 tst_set=CrossV$CrossValidation_list[[o]]
 X_trn=(X[-tst_set,])
 X_tst=(X[tst_set,])
 y_trn=y[-tst_set]
 y_tst=y[tst_set]
 ################Inner cross-validation##########################
 nCVI=5 ####Number of folds for inner CV
 Hyperpar=data.frame()
 for (i in 1:nCVI){
 # i=1
 Sam_per=sample(1:nrow(X_trn),nrow(X_trn))
 X_trII=X_trn[Sam_per,]
 y_trII=y_trn[Sam_per]
 #####a) Grid search using the tuning_run() function of tfruns package########
 runs.sp<-tuning_run("Code_Tuning_With_Flags_Bin_4HL.R",runs_dir = '_tuningE1',
  flags=list(dropout1= c(0,0.05),
  units = c(67,100),
  activation1=("relu"),
  batchsize1=c(28),
  Epoch1=c(1000),
  learning_rate=c(Learn_val[e]),
  val_split=c(0.2)),sample=1,confirm =FALSE,echo =F)
 runs.sp[,2:5]
 ###b) ###### Ordering in the same way all grids
 runs.sp=runs.sp[order(runs.sp$flag_units,runs.sp$flag_dropout1),]
 runs.sp$grid_length=1:nrow(runs.sp)
Parameters=data.frame(grid_length=runs.sp$grid_length,
  metric_val_acc=runs.sp$metric_val_acc,flag_dropout1=runs.sp$flag_dropout1,
  flag_units=runs.sp$flag_units, flag_batchsize1=runs.sp$flag_batchsize1,
  epochs_completed=runs.sp$epochs_completed,
  flag_learning_rate=runs.sp$flag_learning_rate,
  flag_activation1=runs.sp$flag_activation1)
 Hyperpar=rbind(Hyperpar,data.frame(Parameters))
 }
 Hyperpar %>%
 group_by(grid_length) %>%
 summarise(val_acc=mean(metric_val_acc),
 dropout1=mean(flag_dropout1),
 units=mean(flag_units),
 batchsize1=mean(flag_batchsize1),
 learning_rate=mean(flag_learning_rate),
 epochs=mean( epochs_completed)) %>%
 select(grid_length,val_acc,dropout1,units,batchsize1,learning_rate, epochs) %>%
 mutate_if(is.numeric, funs(round(., 3))) %>%
 as.data.frame() -> Hyperpar_Opt
 ############Optimal hyperparameters############
 Max=max(Hyperpar_Opt$val_acc)
 pos_opt=which(Hyperpar_Opt$val_acc==Max)
 pos_opt=pos_opt[1]
 Optimal_Hyper=Hyperpar_Opt[pos_opt,]
 #####Selectiong the best hyperparameters
 Drop_O=Optimal_Hyper$dropout1
 Epoch_O=round(Optimal_Hyper$epochs,0)
 Units_O=round(Optimal_Hyper$units,0)
 activation_O=unique(Hyperpar$flag_activation1)
 batchsize_O=round(Optimal_Hyper$batchsize1,0)
 lr_O=Optimal_Hyper$learning_rate
 print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
 ###########Refitting the model with the optimal values#############
 model_Sec<-keras_model_sequential()
 model_Sec %>%
 layer_dense(units =Units_O , activation =activation_O, input_shape = c(dim(X_trn)[2])) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =Units_O, activation =activation_O) %>%
 layer_dropout(rate=Drop_O) %>%
 layer_dense(units =Units_O, activation =activation_O) %>%
 layer_dropout(rate=Drop_O) %>%
 layer_dense(units =Units_O, activation =activation_O) %>%
 layer_dropout(rate=Drop_O) %>%
 layer_dense(units =1, activation ="sigmoid")
 model_Sec %>% compile(
 loss = "binary_crossentropy",
 optimizer = optimizer_adam(lr_O),
 metrics = c('accuracy'))
 ModelFinal <-model_Sec %>% fit(
 X_trn, y_trn,
 epochs=Epoch_O, batch_size =batchsize_O, #####validation_split=0.2,early_stop,
 verbose=0,callbacks=list(print_dot_callback))
 ####e) Prediction of testing set ##########################
 predicted=model_Sec %>% predict_classes(X_tst)
 Predicted=predicted
 Observed=y[tst_set]
 results<-rbind(results, data.frame(Position=tst_set,
  Env=CrossV$Environments[tst_set],
  Partition=o,
  Units=Units_O,
  Epochs=Epoch_O,
  Observed=round(Observed, digits), #$response, digits),
  Predicted=round(Predicted, digits),
  Trait=Names_Traits[t]))
 cat("CV=",o,"\n")
 }
 results
 Pred_Summary=summary.BMTMECV(results=results, information = 'compact', digits = 4)
 Pred_Summary
 Final_results=rbind(Final_results,data.frame(learn_val=Learn_val[e],Pred_Summary))
}
Final_results
write.csv(Final_results,file="Appendix1_Bin_Chapter12_modified.csv")
```

=== 附录 2

用四个隐藏层训练单变量分类或有序结局的 R 代码

```
rm(list=ls())
library(BMTME)
library(tensorflow)
library(keras)
library(caret)
library(plyr)
library(tidyr)
library(dplyr)
library(tfruns)
options(bitmapType='cairo')
##########Set seed for reproducible results###################
use_session_with_seed(64)
###########Loading the EYT_Toy data set#######################
load("Data_Toy_EYT.RData")
#############Genomic relationship matrix (GRM)################
Gg=data.matrix(G_Toy_EYT)
G=Gg
dim(G)
############Phenotypic data ##################################
Data_Pheno=Pheno_Toy_EYT
head(Data_Pheno)
summary.BMTMECV <- function(results, information = 'compact', digits = 4, ...) {
 # if (!inherits(object, "BMTMECV")) stop("This function only works for objects of class 'BMTMECV'")
 results$Observed=as.factor(results$Observed)
 results$Predicted=as.factor(results$Predicted)
 results %>%
 group_by(Env, Partition) %>%
 summarise(PCCC=as.numeric(confusionMatrix(table(Observed,Predicted))$overall[1]),
  PCCC_Lower=as.numeric(confusionMatrix(table(Observed,Predicted))$overall[3]),
  PCCC_Upper=as.numeric(confusionMatrix(table(Observed,Predicted))$overall[4]),
  Kappa=as.numeric(confusionMatrix(table(Observed,Predicted))$overall[2]),
  Sensitivity=as.numeric(confusionMatrix(table(Observed,Predicted))$byClas[1]),
  Specificity=as.numeric(confusionMatrix(table(Observed,Predicted))$byClas[2])) %>%
 select(Env, Partition, PCCC,PCCC_Lower,PCCC_Upper,Kappa,Sensitivity,Specificity) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> presum
 presum %>% group_by(Env) %>%
 summarise(SE_PCCC= sd(PCCC, na.rm = T)/sqrt(n()), PCCC = mean(PCCC, na.rm = T),
  SE_PCCC_Lower= sd(PCCC_Lower, na.rm = T)/sqrt(n()), PCCC_Lower = mean(PCCC_Lower, na.rm = T),
  SE_PCCC_Upper= sd(PCCC_Upper, na.rm = T)/sqrt(n()), PCCC_Upper= mean(PCCC_Upper, na.rm = T),
  SE_Kappa= sd(Kappa, na.rm = T)/sqrt(n()), Kappa = mean(Kappa, na.rm = T),
  SE_Sensitivity= sd(Sensitivity, na.rm = T)/sqrt(n()), Sensitivity = mean(Sensitivity, na.rm = T),
  SE_Specificity= sd(Specificity, na.rm = T)/sqrt(n()), Specificity = mean(Specificity, na.rm = T)) %>%
 select(Env,PCCC, SE_PCCC,PCCC_Lower,SE_PCCC_Lower,PCCC_Upper,SE_PCCC_Upper,Kappa,SE_Kappa, Sensitivity,SE_Sensitivity,Specificity,SE_Specificity ) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> finalSum
 out <- switch(information,
 compact = finalSum,
 complete = presum,
 extended = {
 finalSum$Partition <- 'All'
 presum$Partition <- as.character(presum$Partition)
 presum$SE_PCCC <- NA
 presum$SE_PCCC_Lower <- NA
 presum$SE_PCCC_Upper <- NA
 presum$SE_Kappa <- NA
 presum$SE_Sensitivity<- NA
 presum$SE_Specificity<- NA
 rbind(presum, finalSum)
 }
 )
 return(out)
}
##############Creating the design matrix of lines ##################
Z1G=model.matrix(~0+as.factor(Data_Pheno$GID))
L=t(chol(Gg))
Z1G=Z1G%*%L
ZE=model.matrix(~0+as.factor(Data_Pheno$Env))
Z2GE=model.matrix(~0+Z1G:as.factor(Data_Pheno$Env))
nCV=5 ###Number of outer Cross-validation
############Selecting the response variable#######################
Y <- as.matrix(Data_Pheno[, -c(1, 2)])
########Training testing sets using the BMTME package###############
pheno <- data.frame(GID =Data_Pheno[, 1], Env =Data_Pheno[, 2],
  Response =Data_Pheno[, 3])
CrossV <- CV.KFold(pheno, DataSetID = 'GID', K = 5, set_seed = 123)
########Here are printed the testing observations of each fold#####
CrossV$CrossValidation_list
#######Final X and y=DTHD to use for training the model################
y=c(Data_Pheno[, 3])-1
nclas=length(unique(y))
length(y)
X=cbind(ZE,Z1G)
dim(X)
Learn_val=c(0.005,0.01,0.015,0.03,0.06)
Final_results=data.frame()
for (e in 1:5){
 digits=4
 Names_Traits=colnames(Y)
 results=data.frame()
 t=1
 for (o in 1:5){
 #o=2
 tst_set=CrossV$CrossValidation_list[[o]]
 X_trn=(X[-tst_set,])
 X_tst=(X[tst_set,])
 y_trn= to_categorical(y[-tst_set],nclas)
 y_tst= to_categorical(y[tst_set],nclas)
 ################Inner cross-validation####################################
 nCVI=5 ####Number of folds for inner CV
 Hyperpar=data.frame()
 for (i in 1:nCVI){
 #i=1
 Sam_per=sample(1:nrow(X_trn),nrow(X_trn))
 X_trII=X_trn[Sam_per,]
 y_trII=y_trn[Sam_per,]
 #####a) Grid search using the tuning_run() function of tfruns package########
 runs.sp<-tuning_run("Code_Tuning_With_Flags_Ordinal_4HL2.R",runs_dir = '_tuningEO',
  flags=list(dropout1= c(0,0.05),
  units = c(67,100),
  activation1=("relu"),
  batchsize1=c(28),
  Epoch1=c(1000),
  learning_rate=c(Learn_val[e]),
  val_split=c(0.2)),sample=1,confirm =FALSE,echo =F)
 runs.sp[,2:5]
 ###b) ###### Ordering in the same way all grids
 runs.sp=runs.sp[order(runs.sp$flag_units,runs.sp$flag_dropout1),]
 runs.sp$grid_length=1:nrow(runs.sp)
 Parameters=data.frame(grid_length=runs.sp$grid_length,
  metric_val_acc=runs.sp$metric_val_acc,flag_dropout1=runs.sp$flag_dropout1,
  flag_units=runs.sp$flag_units, flag_batchsize1=runs.sp$flag_batchsize1,
  epochs_completed=runs.sp$epochs_completed,
  flag_learning_rate=runs.sp$flag_learning_rate,
  flag_activation1=runs.sp$flag_activation1)
 Hyperpar=rbind(Hyperpar,data.frame(Parameters))
 }
 Hyperpar %>%
 group_by(grid_length) %>%
 summarise(val_acc=mean(metric_val_acc),
 dropout1=mean(flag_dropout1),
 units=mean(flag_units),
 batchsize1=mean(flag_batchsize1),
 learning_rate=mean(flag_learning_rate),
 epochs=mean( epochs_completed)) %>%
 select(grid_length,val_acc,dropout1,units,batchsize1,learning_rate, epochs) %>%
 mutate_if(is.numeric, funs(round(., 3))) %>%
 as.data.frame() -> Hyperpar_Opt
 ############Optimal hyperparameters############
 Max=max(Hyperpar_Opt$val_acc)
 pos_opt=which(Hyperpar_Opt$val_acc==Max)
 pos_opt=pos_opt[1]
 Optimal_Hyper=Hyperpar_Opt[pos_opt,]
 #####Selectiong the best hyperparameters
 Drop_O=Optimal_Hyper$dropout1
 Epoch_O=round(Optimal_Hyper$epochs,0)
 Units_O=round(Optimal_Hyper$units,0)
 activation_O=unique(Hyperpar$flag_activation1)
 batchsize_O=round(Optimal_Hyper$batchsize1,0)
 lr_O=Optimal_Hyper$learning_rate
 print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
 #############Refitting the model with the optimal values############
 model_Sec<-keras_model_sequential()
 model_Sec %>%
 layer_dense(units =Units_O , activation =activation_O, input_shape = c(dim(X_trn)[2])) %>%
 layer_batch_normalization() %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =Units_O, activation =activation_O) %>%
 layer_batch_normalization() %>%
 layer_dropout(rate=Drop_O) %>%
 layer_dense(units =Units_O, activation =activation_O) %>%
 layer_batch_normalization() %>%
 layer_dropout(rate=Drop_O) %>%
 layer_dense(units =Units_O, activation =activation_O) %>%
 layer_batch_normalization() %>%
 layer_dropout(rate=Drop_O) %>%
 layer_dense(units =nclas, activation ="softmax")
 model_Sec %>% compile(
 loss = "categorical_crossentropy",
 optimizer = optimizer_adam(lr_O),
 metrics = c('accuracy'))
 ModelFinal <-model_Sec %>% fit(
 X_trn, y_trn,
 epochs=Epoch_O, batch_size =batchsize_O, #####validation_split=0.2,early_stop,
 verbose=0,callbacks=list(print_dot_callback))
 ####e) Prediction of testing set ##########################
 predicted=model_Sec %>% predict_classes(X_tst)
 Predicted=predicted
 Observed=y[tst_set]
 results<-rbind(results, data.frame(Position=tst_set,
  Env=CrossV$Environments[tst_set],
  Partition=o,
  Units=Units_O,
  Epochs=Epoch_O,
  Observed=round(Observed, digits), #$response, digits),
  Predicted=round(Predicted, digits),
  Trait=Names_Traits[t]))
 cat("CV=",o,"\n")
 }
 results
 Pred_Summary=summary.BMTMECV(results=results, information = 'compact', digits = 4)
 Pred_Summary
 Final_results=rbind(Final_results,data.frame(learn_val=Learn_val[e],Pred_Summary))
}
Final_results
write.csv(Final_results,file="Appendix1_Ord_Chapter12_modifiedV2.csv")
```

=== 附录 3

用四个隐藏层和 Ridge 正则化训练单变量计数结局的 R 代码

```
rm(list=ls(all=TRUE))
library(plyr)
library(tidyr)
library(dplyr)
library(BMTME)
library(tensorflow)
library(keras)
library(tfruns)
#Loading Data_Count_Toy
load('Data_Count_Toy.RData',verbose=TRUE)
ls()
####Phenotipic data
dat_F=Pheno_Toy_Count
head(dat_F)
dim(dat_F)
######Genomic relationship matrix###
G =G_Toy_Count
dim(G)
G_0.5 = cholesky(G, tolerance = 1e-9)
#####Design matrices#####
ZL = model.matrix(~0+as.factor(GID),data=dat_F)
ZL = ZL%*%G_0.5
X_L = model.matrix(~0+Loc,data=dat_F)
dim(X_L)
X_LM = model.matrix(~0+ZL:Loc,data=dat_F)
X_Block = model.matrix(~0+as.factor(Block):Loc,data=dat_F)
dim(X_Block )
#################
#########Function for averaging the predictions############
summary.BMTMECV <- function(results, information = 'compact', digits = 4, ...) {
 results %>%
 group_by(Environment, Trait, Partition) %>%
 summarise(MSE = mean((Predicted-Observed)^2),
  MAAPE = mean(atan(abs(Observed-Predicted)/abs(Observed)))) %>%
 select(Environment, Trait, Partition, MSE, MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> presum
 presum %>% group_by(Environment, Trait) %>%
 summarise(SE_MAAPE = sd(MAAPE, na.rm = T)/sqrt(n()), MAAPE = mean(MAAPE, na.rm = T),
  SE_MSE = sd(MSE, na.rm = T)/sqrt(n()), MSE = mean(MSE, na.rm = T)) %>%
 select(Environment, Trait, MSE, SE_MSE, MAAPE, SE_MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> finalSum
 out <- switch(information,
 compact = finalSum,
 complete = presum,
 extended = {
 finalSum$Partition <- 'All'
 presum$Partition <- as.character(presum$Partition)
 presum$SE_MSE <- NA
 presum$SE_MAAPE <- NA
 rbind(presum, finalSum)
 }
 )
 return(out)
}
##Number of fold cross-validation and TRN and TST sets
nCV=5
Data.Final_1=dat_F[,c(1,2,6)]
colnames(Data.Final_1)=c("Line","Env","Response")
Env=unique(Data.Final_1$Env)
nI=length(unique(Data.Final_1$Env))
#############Training testing partitions#####################
CrossV<-CV.KFold(Data.Final_1, K =nCV, set_seed=123)
X = cbind(X_L,ZL,X_Block,X_LM)
y=dat_F$y
Learn_val=c(0.005,0.01,0.015,0.03,0.06)
Final_results=data.frame()
digits=4
for (e in 1:5){
#e=5
 # Names_Traits=colnames(y)
 results=data.frame()
 t=1
for (o in 1:5){
 # o=2
 tst_set=CrossV$CrossValidation_list[[o]]
 X_trn=(X[-tst_set,])
 X_tst=(X[tst_set,])
 y_trn=y[-tst_set]
 y_tst=y[tst_set]
 ################Inner cross-validation##########################
 nCVI=5 ####Number of folds for inner CV
 Hyperpar=data.frame()
 for (i in 1:nCVI){
 #i=1
 Sam_per=sample(1:nrow(X_trn),nrow(X_trn))
 X_trII=X_trn[Sam_per,]
 y_trII=y_trn[Sam_per]
 #####a) Grid search using the tuning_run() function of tfruns package########
 runs.sp<-tuning_run("Code_Tuning_With_Flags_Count_Lasso.R",
  flags=list(dropout1= c(0),
  units = c(67,150),
  activation1=("relu"),
  batchsize1=c(28),
  Epoch1=c(1000),
  learning_rate=c(Learn_val[e]),
  val_split=c(0.2),
  Lasso_par=c(0.001,0.01)),sample=1,confirm =FALSE,echo =F)
 runs.sp[,2:5]
 ###b) ###### Ordering in the same way all grids
 runs.sp=runs.sp[order(runs.sp$flag_units,runs.sp$flag_Lasso_par),]
 runs.sp$grid_length=1:nrow(runs.sp)
 Parameters=data.frame(grid_length=runs.sp$grid_length,
  metric_val_mse=runs.sp$metric_val_mse,flag_dropout1=runs.sp$flag_dropout1,
  flag_units=runs.sp$flag_units, flag_batchsize1=runs.sp$flag_batchsize1,
  epochs_completed=runs.sp$epochs_completed,
  flag_learning_rate=runs.sp$flag_learning_rate,
  flag_Lasso_par=runs.sp$flag_Lasso_par, flag_activation1=runs.sp$flag_activation1)
 Hyperpar=rbind(Hyperpar,data.frame(Parameters))
 }
 Hyperpar %>%
 group_by(grid_length) %>%
 summarise(val_mse=mean(metric_val_mse),
 dropout1=mean(flag_dropout1),
 units=mean(flag_units),
 batchsize1=mean(flag_batchsize1),
 learning_rate=mean(flag_learning_rate),
 Lasso_par=mean(flag_Lasso_par),
 epochs=mean( epochs_completed)) %>%
 select(grid_length,val_mse,dropout1,units,batchsize1,learning_rate, Lasso_par,epochs) %>%
 mutate_if(is.numeric, funs(round(., 3))) %>%
 as.data.frame() -> Hyperpar_Opt
 ############Optimal hyperparameters############
 Min=min(Hyperpar_Opt$val_mse)
 pos_opt=which(Hyperpar_Opt$val_mse==Min)
 pos_opt=pos_opt[1]
 Optimal_Hyper=Hyperpar_Opt[pos_opt,]
 #####Selecting the best hyperparameters
 Drop_O=Optimal_Hyper$dropout1
 Epoch_O=round(Optimal_Hyper$epochs,0)
 Units_O=round(Optimal_Hyper$units,0)
 activation_O=unique(Hyperpar$flag_activation1)
 batchsize_O=round(Optimal_Hyper$batchsize1,0)
 lr_O=Optimal_Hyper$learning_rate
 Lasso_par_O=Optimal_Hyper$Lasso_par
 print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
 ###########Refitting the model with the optimal values##############
 model_Sec<-keras_model_sequential()
 model_Sec %>%
 layer_dense(units =Units_O, kernel_regularizer=regularizer_l1(Lasso_par_O),activation =activation_O, input_shape = c(dim(X_trII)[2])) %>%
 layer_dropout(rate=Drop_O) %>%
 layer_dense(units =Units_O, kernel_regularizer=regularizer_l1(Lasso_par_O),activation =activation_O) %>%
 layer_dropout(rate=Drop_O) %>%
 layer_dense(units =Units_O, kernel_regularizer=regularizer_l1(Lasso_par_O),activation =activation_O) %>%
 layer_dropout(rate=Drop_O) %>%
 layer_dense(units =Units_O, kernel_regularizer=regularizer_l1(Lasso_par_O),activation =activation_O) %>%
 layer_dropout(rate=Drop_O) %>%
 layer_dense(units =1, activation ="exponential")
 model_Sec %>% compile(
 loss = "poisson",
 optimizer = optimizer_adam(lr_O),
 metrics = c('mse'))
 ModelFinal <-model_Sec %>% fit(
 X_trn, y_trn,
 epochs=Epoch_O, batch_size =batchsize_O, #####validation_split=0.2,early_stop,
 verbose=0,callbacks=list(print_dot_callback))
 ####e) Prediction of testing set ##########################
 predicted=model_Sec %>% predict(X_tst)
 Predicted=predicted
 Observed=y[tst_set]
 results<-rbind(results, data.frame(Position=tst_set,
  Environment=CrossV$Environments[tst_set],
  Partition=o,
  Units=Units_O,
  Epochs=Epoch_O,
  Observed=round(Observed, digits), #$response, digits),
  Predicted=round(Predicted, digits),
  Trait="Count"))
 cat("CV=",o,"\n")
 }
 results
 Pred_Summary=summary.BMTMECV(results=results, information = 'compact', digits = 4)
 Pred_Summary
 Final_results=rbind(Final_results,data.frame(learn_val=Learn_val[e],Pred_Summary))
}
Final_results
write.csv(Final_results,file="Appendix3_Count_Chapter12_modifiedv2.csv")
```

=== 附录 4

用三个隐藏层训练多性状正态结局的 R 代码

```
rm(list=ls())
library(BMTME)
library(tensorflow)
library(keras)
library(plyr) ####ply
library(tidyr)
library(dplyr)
library(tfruns)
options(bitmapType='cairo')
##########Set seed for reproducible results###################
use_session_with_seed(64)
#################Loading the MaizeToy Data set###############
data("MaizeToy")
ls()
head(phenoMaizeToy)
###########Ordering the data ################################
phenoMaizeToy<-(phenoMaizeToy[order(phenoMaizeToy$Env,phenoMaizeToy$Line),])
rownames(phenoMaizeToy)=1:nrow(phenoMaizeToy)
head(phenoMaizeToy,5)
#################Design matrices################################
LG <- cholesky(genoMaizeToy)
ZG <- model.matrix(~0 + as.factor(phenoMaizeToy$Line))
Z.G <- ZG %*%LG
Z.E <- model.matrix(~0 + as.factor(phenoMaizeToy$Env))
ZEG <- model.matrix(~0 + as.factor(phenoMaizeToy$Line):as.factor(phenoMaizeToy$Env))
G2 <- kronecker(diag(length(unique(phenoMaizeToy$Env))), data.matrix(genoMaizeToy))
LG2 <- cholesky(G2)
Z.EG <- ZEG %*% LG2
############Selecting the response variable#######################
Data_Pheno=phenoMaizeToy
Y <- as.matrix(Data_Pheno[, -c(1, 2)])
####Training testing sets using the BMTME package###############
pheno <- data.frame(GID =Data_Pheno[, 1], Env =Data_Pheno[, 2],
  Response =Data_Pheno[, 3])
#CrossV <- CV.KFold(pheno, DataSetID = 'GID', K = 5, set_seed = 123)
CrossV <- CV.RandomPart(pheno, NPartitions = 5, PTesting = 0.2, set_seed = 123)
summary.BMTMECV <- function(results, information='compact', digits=4, ...) {
# if (!inherits(object, "BMTMECV")) stop("This function only works for objects of class 'BMTMECV'")
 results %>%
 group_by(Environment, Trait, Partition) %>%
 summarise(Pearson = cor(Predicted, Observed, use = 'pairwise.complete.obs'),
 MAAPE = mean(atan(abs(Observed-Predicted)/abs(Observed))),
 MSE= mean((Observed-Predicted)^2)) %>%
 select(Environment, Trait, Partition, Pearson, MAAPE,MSE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> presum
 presum %>% group_by(Environment, Trait) %>%
 summarise(SE_MAAPE = sd(MAAPE, na.rm = T)/sqrt(n()), MAAPE = mean(MAAPE, na.rm = T),
 SE_Pearson = sd(Pearson, na.rm = T)/sqrt(n()), Pearson = mean(Pearson, na.rm = T),
 SE_MSE = sd(MSE, na.rm = T)/sqrt(n()), MSE = mean(MSE, na.rm = T)) %>%
 select(Environment, Trait, Pearson, SE_Pearson, MAAPE, SE_MAAPE,MSE, SE_MSE ) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> finalSum
 out <- switch(information,
 compact = finalSum,
 complete = presum,
 extended = {
 finalSum$Partition <- 'All'
 presum$Partition <- as.character(presum$Partition)
 presum$SE_Pearson <- NA
 presum$SE_MAAPE <- NA
 presum$SE_MSE <- NA
 rbind(presum, finalSum)
 }
 )
 return(out)
}
#######Final X and y=Height to use for training the model##############
tst_set=CrossV$CrossValidation_list[[1]]
#####X training and testing####
X=cbind(Z.E,Z.G)
dim(X)
y=(Data_Pheno[, 3:5])
y2=y
####Weights calculation
max_Dif_q1=max(quantile(y[,1],p=0.75)-quantile(y[,1],p=0.5),quantile(y[,1],p=0.5)-quantile(y[,1],p=0.25))
max_Dif_q2=(max(quantile(y[,2],p=0.75)-quantile(y[,2],p=0.5),quantile(y[,2],p=0.5)-quantile(y[,2],p=0.25)))
max_Dif_q3=(max(quantile(y[,3],p=0.75)-quantile(y[,3],p=0.5),quantile(y[,3],p=0.5)-quantile(y[,3],p=0.25)))
w1=max_Dif_q1
w2=max_Dif_q1/max_Dif_q2
w3=max_Dif_q1/max_Dif_q3
####################Outer cross-validation#######################
digits=4
n=dim(X)[1]
Names_Traits=colnames(Y)
results=data.frame()
t=1
for (o in 1:5){
### o=1
 tst_set=CrossV$CrossValidation_list[[o]]
 X_trn=(X[-tst_set,])
 X_tst=(X[tst_set,])
 y_trn=(y[-tst_set,])
 y_tst=(y[tst_set,])
################Inner cross-validation############################
 X_trII=X_trn
 y_trII=y_trn
 #####a) Grid search using the tuning_run() function of tfruns package########
 runs.sp<-tuning_run("Code_Tuning_With_Flags_MT_normal.R",runs_dir = '_tuningE1',
 flags=list(dropout1= c(0,0.05),
   units = c(56,97),
   activation1=("relu"),
   batchsize1=c(22),
   Epoch1=c(1000),
   learning_rate=c(0.001),
   val_split=c(0.25)),sample=0.5,confirm =FALSE,echo =F)
 runs.sp[,23:27]
 ###b) Decreasing order of prediction performance of each combination of the grid
 runs=runs.sp[order(runs.sp$metric_val_loss , decreasing = T), ]
 runs
 runs[,23:27]
 dim(runs)[1]
 ####c) Selecting the best combination of hyperparameters ####
 pos_opt=dim(runs)[1]
 opt_runs=runs[pos_opt,]
 ####d) Renaming the optimal hyperparametes
 Drop_O=opt_runs$flag_dropout1
 Epoch_O=opt_runs$epochs_completed
 Units_O=opt_runs$flag_units
 activation_O=opt_runs$flag_activation1
 batchsize_O=opt_runs$flag_batchsize1
 lr_O=opt_runs$flag_learning_rate
 ###########Refitting the model with the optimal values##############
 ### add covariates
 input <- layer_input(shape=dim(X_trn)[2],name="covars")
 ### add hidden layers
 base_model <- input %>%
 layer_dense(units =Units_O, activation=activation_O) %>%
 layer_dropout(rate = Drop_O) %>%
 layer_dense(units =Units_O, activation=activation_O) %>%
 layer_dropout(rate = Drop_O) %>%
 layer_dense(units =Units_O, activation=activation_O) %>%
 layer_dropout(rate = Drop_O)
 # add output 1
 yhat1 <- base_model %>%
 layer_dense(units =1, name="response_1")
 # add output 2
 yhat2 <- base_model %>%
 layer_dense(units = 1, name="response_2")
 # add output 3
 yhat3 <- base_model %>%
 layer_dense(units = 1, name="response_3")
 # build multi-output model
 model <- keras_model(input,list(response_1=yhat1,response_2=yhat2,response_3=yhat3)) %>%
 compile(optimizer =optimizer_adam(lr=lr_O),
 loss=list(response_1="mse",response_2="mse",response_3="mse"),
 metrics=list(response_1="mse",response_2="mse",response_3="mse"),
 loss_weights=list(response_1=w1,response_2=w2,response_3=w3))
 print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")
 })
 early_stop <- callback_early_stopping(monitor = c("val_loss"),mode='min', patience =50)
 # fitting the model
 model_fit <- model %>%
 fit(x=X_trn,
 y=list(response_1=y_trn[,1],response_2=y_trn[,2],response_3=y_trn[,3]),
 epochs=Epoch_O,
 batch_size =batchsize_O,
 verbose=0, callbacks = list(print_dot_callback))
 # predict values for test set
 Yhat<-predict(model,X_tst)%>%
 data.frame()%>%
 setNames(colnames(y_trn))
 YP=Yhat
 results<-rbind(results, data.frame(Position=tst_set,
  Environment=CrossV$Environments[tst_set],
  Partition=o,
  Units=Units_O,
  Epochs=Epoch_O,
  Observed=round(y[tst_set,], digits), #$response, digits),
  Predicted=round(YP, digits)))
 cat("CV=",o,"\n")
}
results
nt=3
Pred_all_traits=data.frame()
for (i in 1:nt){
 #i=1
 pos_i_obs=5+i
 pos_i_pred=8+i
 results_i=results[,c(1:5,pos_i_obs,pos_i_pred)]
 results_i$Trait=Names_Traits[i]
 Names_results_i=colnames(results_i)
 colnames(results_i)=c(Names_results_i[1:5],"Observed","Predicted","Trait")
 Pred_Summary=summary.BMTMECV(results=results_i, information = 'compact', digits = 4)
 Pred_Summary
 Pred_all_traits=rbind(Pred_all_traits,Pred_Summary)
}
Pred_all_traits
write.csv(Pred_all_traits,file="Multi-trait-predictions_Normal2.csv")
```

=== 附录 5

用三个隐藏层训练多性状混合结局的 R 代码

```
rm(list=ls())
library(BMTME)
library(tensorflow)
library(keras)
library(caret)
library(plyr)
library(tidyr)
library(dplyr)
library(tfruns)
options(bitmapType='cairo')
##########Set seed for reproducible results###################
use_session_with_seed(64)
###########Loading the EYT_Toy data set#######################
load("Data_Toy_EYT.RData")
#############Genomic relationship matrix (GRM)################
Gg=data.matrix(G_Toy_EYT)
G=Gg
############Phenotypic data ##################################
Data_Pheno=Pheno_Toy_EYT
########Creating the design matrix of lines ##################
Z1G=model.matrix(~0+as.factor(Data_Pheno$GID))
L=t(chol(Gg))
Z1G=Z1G%*%L
ZE=model.matrix(~0+as.factor(Data_Pheno$Env))
Z2GE=model.matrix(~0+Z1G:as.factor(Data_Pheno$Env))
nCV=5
summary.BMTMECV <- function(results, information='compact', digits=4, ...) {
 # if (!inherits(object, "BMTMECV")) stop("This function only works for objects of class 'BMTMECV'")
 results %>%
 group_by(Environment, Trait, Partition) %>%
 summarise(Pearson = cor(Predicted, Observed, use = 'pairwise.complete.obs'),
  MAAPE = mean(atan(abs(Observed-Predicted)/abs(Observed))),
  PCCC = 1-sum(Observed!=Predicted)/length(Observed)) %>%
 select(Environment, Trait, Partition, Pearson, MAAPE,PCCC) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> presum
 presum %>% group_by(Environment, Trait) %>%
 summarise(SE_MAAPE = sd(MAAPE, na.rm = T)/sqrt(n()), MAAPE = mean(MAAPE, na.rm = T),
  SE_Pearson = sd(Pearson, na.rm = T)/sqrt(n()), Pearson = mean(Pearson, na.rm = T),
  SE_PCCC = sd(PCCC, na.rm = T)/sqrt(n()), PCCC = mean(PCCC, na.rm = T)) %>%
 select(Environment, Trait, Pearson, SE_Pearson, MAAPE, SE_MAAPE,PCCC, SE_PCCC ) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> finalSum
 out <- switch(information,
 compact = finalSum,
 complete = presum,
 extended = {
 finalSum$Partition <- 'All'
 presum$Partition <- as.character(presum$Partition)
 presum$SE_Pearson <- NA
 presum$SE_MAAPE <- NA
 presum$SE_PCCC <- NA
 rbind(presum, finalSum)
 }
 )
 return(out)
}
############Selecting the response variable#######################
Y <- as.matrix(Data_Pheno[, -c(1, 2)])
########Training testing sets using the BMTME package###############
pheno <- data.frame(GID =Data_Pheno[, 1], Env =Data_Pheno[, 2],
  Response =Data_Pheno[, 3])
#CrossV <- CV.KFold(pheno, DataSetID = 'GID', K = 5, set_seed = 123)
CrossV <- CV.RandomPart(pheno, NPartitions =5, PTesting = 0.2, set_seed = 123)
#####X training and testing####
X=cbind(ZE,Z1G,Z2GE)
dim(X)
y=Data_Pheno[, c(3,4,5,6)]
summary(y[,3])
y[,1]=y[,1]-1
y[,2]=y[,2]-1
############Outer cross-validation#######################
digits=4
n=dim(X)[1]
Names_Traits=colnames(y)
results=data.frame()
t=1
for (o in 1:5){
# o=1
 tst_set=CrossV$CrossValidation_list[[o]]
 X_trn=(X[-tst_set,])
 X_tst=(X[tst_set,])
 y_trn=(y[-tst_set,])
 y_tst=(y[tst_set,])
 y_trn[,1]=to_categorical(y_trn[,1], 3)
 y_tst[,1]=to_categorical(y_tst[,1], 3)
 ##################Inner cross-validation#########################
 X_trII=X_trn
 y_trII=y_trn
 #####a) Grid search using the tuning_run() function of tfruns package########
 runs.sp<-tuning_run("Code_Tuning_With_Flags_MT_Mixed.R",runs_dir = '_tuningE1',
  flags=list(dropout1= c(0,0.05),
  units = c(56,97),
  activation1=("relu"),
  batchsize1=c(30),
  Epoch1=c(1000),
  learning_rate=c(0.01),
  val_split=c(0.10)),sample=1,confirm =FALSE,echo =F)
 runs.sp[,23:27]
 ###b) Decreasing order of prediction performance of each combination of the grid
 runs=runs.sp[order(runs.sp$metric_val_loss , decreasing = T), ]
 ####c) Selecting the best combination of hyperparameters ####
 pos_opt=dim(runs)[1]
 opt_runs=runs[pos_opt,]
 ####d) Renaming the optimal hyperparametes
 Drop_O=opt_runs$flag_dropout1
 Epoch_O=opt_runs$epochs_completed
 Units_O=opt_runs$flag_units
 activation_O=opt_runs$flag_activation1
 batchsize_O=opt_runs$flag_batchsize1
 lr_O=opt_runs$flag_learning_rate
 ###########Refitting the model with the optimal values################
 ### add covariates
 input <- layer_input(shape=dim(X_trn)[2],name="covars")
 ### add hidden layers
 base_model <- input %>%
 layer_dense(units =Units_O, activation=activation_O) %>%
 layer_dropout(rate = Drop_O) %>%
 layer_dense(units =Units_O, activation=activation_O) %>%
 layer_dropout(rate = Drop_O) %>%
 layer_dense(units =Units_O, activation=activation_O) %>%
 layer_dropout(rate = Drop_O)
 # add output 1
 yhat1 <- base_model %>%
 layer_dense(units =3,activation="softmax", name="response_1")
 # add output 2
 yhat2 <- base_model %>%
 layer_dense(units = 1, activation="exponential",name="response_2")
 # add output 3
 yhat3 <- base_model %>%
 layer_dense(units = 1, name="response_3")
 # add output 4
 yhat4 <- base_model %>%
 layer_dense(units = 1, activation="sigmoid", name="response_4")
 # build multi-output model
 model <- keras_model(input,list(response_1=yhat1,response_2=yhat2,response_3=yhat3,response_4=yhat4)) %>%
 compile(optimizer =optimizer_adam(lr=lr_O),
 loss=list(response_1="categorical_crossentropy",response_2="mse",response_3="mse",
  response_4="binary_crossentropy"),
 metrics=list(response_1="accuracy",response_2="mse", response_3="mse",response_4="accuracy"),
 loss_weights=c(response_1=1,response_2=1,response_3=1,response_4=1))
 print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")
 })
 early_stop <- callback_early_stopping(monitor = c("val_loss"),mode='min', patience =50)
 #,early_stop
 # fitting the model
 model_fit <- model %>%
 fit(x=X_trn,
 y=list(response_1=y_trn[,1],response_2=y_trn[,2],response_3=y_trn[,3],response_4=y_trn[,4]),
 epochs=Epoch_O,
 batch_size =batchsize_O,
 verbose=0, callbacks = list(print_dot_callback))
 # predict values for test set
 Yhat<-predict(model,X_tst)%>%
 data.frame()%>%
 setNames(colnames(y_trn))
 YP=matrix(NA,ncol=ncol(y),nrow=nrow(Yhat))
 head(Yhat)
 P_T1=(apply(data.matrix(Yhat[,1:3]),1,which.max)-1)
 P_T4=ifelse(c(Yhat[,6])>0.5,1,0)
 YP[,1]=P_T1
 YP[,2]=c(Yhat[,4])
 YP[,3]=c(Yhat[,5])
 YP[,4]=P_T4
 head(YP)
 results<-rbind(results, data.frame(Position=tst_set,
  Environment=CrossV$Environments[tst_set],
  Partition=o,
  Units=Units_O,
  Epochs=Epoch_O,
  Observed=round(y[tst_set,], digits), #$response, digits),
  Predicted=round(YP, digits)))
 cat("CV=",o,"\n")
}
results
nt=4
Pred_all_traits=data.frame()
for (i in 1:nt){
 #i=1
 Names_Traits
 pos_i_obs=5+i
 pos_i_pred=9+i
 results_i=results[,c(1:5,pos_i_obs,pos_i_pred)]
 results_i$Trait=Names_Traits[i]
 Names_results_i=colnames(results_i)
 colnames(results_i)=c(Names_results_i[1:5],"Observed","Predicted","Trait")
 Pred_Summary=summary.BMTMECV(results=results_i, information = 'compact', digits = 4)
 Pred_Summary
 Pred_all_traits=rbind(Pred_all_traits,data.frame(Trait=Names_Traits[i],Pred_Summary))
}
Pred_all_traits
Res_Sum=Pred_all_traits[,-c(3:5)]
Res_Sum
write.csv(Res_Sum,file="Multi-trait-predictions_Mixed5.csv")
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Allaire JJ (2018) Tfruns: training run tools for ‘tensorflow’. https://CRAN.R-project.org/package=tfruns],
  [\[2\]], [Allaire JJ, Chollet F (2019) Keras: R interface to Keras’. https://CRAN.R-project.org/package=keras],
  [\[3\]], [Calus MP, Veerkamp RF (2011) Accuracy of multi-trait genomic selection using different methods. Genetics Selection Evolution 43(1):26. https://doi.org/10.1186/1297-9686-43-26],
  [\[4\]], [Castro AFNM, Castro RV, Oliveira CAO, Lima JE, Santos RC, Pereira BLC, Alves ICN (2013) Multivariate analysis for the selection of eucalyptus clones destined for charcoal production. Pesq Agrop Brasileira 48(6):627–635],
  [\[5\]], [Chollet F, Allaire JJ (2017) Deep learning with R. Manning Publications, Manning Early Access Program (MEA), 1st edn],
  [\[6\]], [He D, Kuhn D, Parida L (2016) Novel applications of multitask learning and multiple output regression to multiple genetic trait prediction. Bioinformatics 32(12):i37–i43. https://doi.org/10.1093/bioinformatics/btw249],
  [\[7\]], [Huang M, Chen L, Chen Z (2015) Diallel analysis of combining ability and heterosis for yield and yield components in rice by using positive loci. Euphytica 205(1):37–50],
  [\[8\]], [Ioffe S, Szegedy C (2015) Batch normalization: accelerating deep network training by reducing internal covariate shift. arXiv Preprint arXiv:1502.03167],
  [\[9\]], [Jia Y, Jannink J-L (2012) Multiple-trait genomic selection methods increase genetic value prediction accuracy. Genetics 192(4):1513–1522. https://doi.org/10.1534/genetics.112.144246],
  [\[10\]], [Jiang J, Zhang Q, Ma L, Li J, Wang Z, Liu JF (2015) Joint prediction of multiple quantitative traits using a Bayesian multivariate antedependence model. Heredity 115(1):29–36],
  [\[11\]], [LeCun Y, Bottou L, Orr G, Muller K (1998) Efficient backprop. In: Orr G, Muller K (eds) Neural networks: tricks of the trade. Springer],
  [\[12\]], [Montesinos-López OA, Montesinos-López A, Crossa J, Toledo F, Pérez-Hernández O, Eskridge KM, Rutkoski J (2016) A genomic Bayesian multi-trait and multi-environment model. G3: Genes, Genomes, Genetics 6(9):2725–2744],
  [\[13\]], [Montesinos-López A, Montesinos-López OA, Gianola D, Crossa J, Hernández-Suárez CM (2018a) Multivariate Bayesian analysis of on-farm trials with multiple-trait and multiple-environment data. Agron J 111(6):2658–2669. https://doi.org/10.2134/agronj2018.06.0362],
  [\[14\]], [Montesinos-López OA, Montesinos-López A, Gianola D, Crossa J, Hernández-Suárez CM (2018b) Multi-trait, multi-environment deep learning modeling for genomic-enabled prediction of plant. G3: Genes, Genomes, Genetics 8(12):3829–3840],
  [\[15\]], [Montesinos-López A, Montesinos-López OA, Gianola D, Crossa J, Hernández-Suárez CM (2018c) Multi-environment genomic prediction of plant traits using deep learners with a dense architecture. G3: Genes, Genomes, Genetics 8(12):3813–3828. https://doi.org/10.1534/g3.118.200740],
  [\[16\]], [Montesinos-López OA, Martín-Vallejo J, Crossa J, Gianola D, Hernández-Suárez CM, Montesinos-López A, Juliana P, Singh R (2019) New deep learning genomic prediction model for multi-traits with mixed binary, ordinal, and continuous phenotypes. G3: Genes, Genomes, Genetics 9(5):1545–1556],
  [\[17\]], [R Core Team (2019) R: a language and environment for statistical computing. R Foundation for Statistical Computing, Vienna. ISBN 3-900051-07-0. http://www.R-project.org/],
  [\[18\]], [Schulthess AW, Zhao Y, Longin CFH, Reif JC (2017) Advantages and limitations of multiple-trait genomic prediction for Fusarium head blight severity in hybrid wheat ( Triticum aestivum L.). Theor Appl Genet 131(3):685–701. https://doi.org/10.1007/s00122-017-3029-7],
  [\[19\]], [Wiesler S, Ney H (2011) A convergence analysis of log-linear training. In: Shawe-Taylor J, Zemel RS, Bartlett P, Pereira FCN, Weinberger KQ (eds), Advances in neural information processing systems, vol 24. Granada, pp 657–665],
)

