# scientific

## 项目介绍

用仓颉语言开发科学计算库，包括画图功能、线性代数、统计学分析等。

## 编译方法

在scientific目录下，首先运行

```make all```

编译所有的C依赖。

在~/.bashrc文件中添加：

```export LD_LIBRARY_PATH={path to scientific}/src/thirdParty/solib:$LD_LIBRARY_PATH```

运行```source ~/.bashrc```更新路径。

然后运行

```cpm build```

编译整个模块。如果编译成功，生成的可执行文件在```/bin/main```（运行模块的测试）。

## 模块说明

### src/numbers

数值层次结构的定义

### src/functions

计算数据的统计，例如平均值(mean)、方差(covariance)、百分位(percentile)等。

### src/linear

线性代数库，例如Cholesky分解等。

### src/random

随机数生成库，实现了Mersenne Twister等算法。

### src/special

特殊函数的计算，例如Bessel函数等。

### src/stats

统计分布的计算，例如正态分布、截断正态分布等。

### src/matplot

画图库，提供多种数据可视化的功能。