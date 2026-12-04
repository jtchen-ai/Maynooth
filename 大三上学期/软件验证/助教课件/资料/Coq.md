---
tags:
  - Coq
  - CS357
---
# 操作
ctrl+down是往下一步
ctrl+up是往上一步

# 基础证明

题目：证明 A, A → B, B → C |- C .
## 步骤1：申明变量
以上每个定理都使用变量A、B和C来表示“任何命题”。在Coq中，我们需要声明这些变量:我们可以对每个定理进行局部声明，也可以全局声明。由于后者更容易，我们将从这个开始:
```Coq
Hypothesis A B C : Prop.
```

## 步骤2：开始定理
```Coq
Lemma transImp : A -> (A -> B) -> (B -> C) -> C.
```
给定理随便取一个名字，并描述定理
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019162722.png)
此时可以看到CoqIDE右上角已经显示出了我们当前的证明目标（即定理本身）

## 步骤3：证明定理
任何证明的第一个策略通常是引入（intros）。然后你需要使用这三个假设/前提来解决新的子目标(在此题中为C)。
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019163237.png)
我们可以看到intros将问题分解为3个子目标（即本定理的三个前提），自动命名为H, H0和H1，它们都是证明目标C（即剩下未证明的部分）所需要的

在任何时候都要把目标记在心里(它会随着你的论证而改变)。在这种情况下，你需要使用的策略是两个apply和一个exact——但请注意，每一个都需要给定一个命名的假设(下面的H, H1和H0)来使用。Apply消除了->，而exact则尝试将您的推导结果与要证明的目标相匹配。

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019163759.png)
将假设H1应用于目标C，用B代替C(反向工作)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019163810.png)
将假设H0应用于目标B，用A代替B
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019163817.png)
目标A与假设H匹配，所以证明是完整的

即intros将前提一个一个拆出来，拆到最后只剩下一个终极目标（在本题中为C），之后用你apply将前提一个一个运用到当前目标中。最开始目标为C，因此用前提H1（B -> C），可以将目标转变为B，同理可以将目标最终转化为A。到此时我们发现前提H与我们当前目标相符，因此可以用exact H来完成证明

## 步骤4：保留定理
完成后，保存定理并退出到Coq的顶层。
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019164519.png)

并且可以在任何时候要求 Coq取输出已证明定理
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019164641.png)
```Coq
Hypothesis A B C : Prop.
Lemma transImp : A -> (A -> B) -> (B -> C) -> C.
intros.
apply H1.
apply H0.
exact H.
Qed.
Print transImp.
```

## 更多例子
### 例子1
Prove: Lemma id_AA: (A → A) → A   → A
```Coq
Hypothesis A B C : Prop.
Lemma id_AA : (A -> A) -> A -> A.
intros.
assumption. 
Qed.
Print id_AA.
```

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019165159.png)

### 例子2
Prove: Lemma imp_trans: (P → Q) → (Q → R) → P → R
```Coq
Hypothesis P Q R : Prop.
Lemma id_imp_trans: ( P -> Q) -> (Q -> R) -> P -> R.
intros H H0 P.
apply H0.
apply H.
exact P.
Qed.
Print id_imp_trans.
```
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019165436.png)


# Coq中的命题逻辑
参考：
[编译原理：Coq 中关于逻辑的证明（1） - 知乎 (zhihu.com)](https://zhuanlan.zhihu.com/p/660276307)
[编译原理：Coq 中关于逻辑的证明（2） - 知乎 (zhihu.com)](https://zhuanlan.zhihu.com/p/660365787)
[Logic.pdf (sjtu.edu.cn)](https://jhc.sjtu.edu.cn/public/courses/CS2205/Logic.pdf)

## 逻辑符号
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019170751.png)
右结合： P /\\ Q /\\ R 是 P /\\ (Q /\\ R) 的简写

## “并且”的证明
### 例子1
要证明“A并且B”成立，可以在 Coq 中使用 `split` 证明指令将其拆分为两个子目标:
```Coq
Lemma and_intro: forall A B: Prop, A -> B -> A /\ B.
Proof.
  intros A B HA HB.
  split.
  + apply HA.
  + apply HB.
Qed.
```
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019171537.png)
如图，用split将原先的证明目标“A /\\B”拆分为A和B，根据“并且”（或者说与）的定义，只要分别证明两个子目标成立，则“A /\\B”成立
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019171645.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019171653.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019171701.png)

用“+”表示进入分支，然后证明分支再退出
最后证毕

### 例子2
如果当前一条前提假设具有“某命题并且某命题”的形式，我们可以在Coq中使用`destruct`指令将其拆分成为两个前提。
```Coq
Lemma proj1: forall P Q: Prop,
  P /\ Q -> P.
Proof.
 intros.
 destruct H as [HP HQ].
 apply HP. 
Qed.
```
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019171951.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019171958.png)
我们可以看到原先的H在`destruct`的效果下被拆分成了HP和HQ
随后即可证明

## “或”的证明
### 例子3
“或”是另一个重要的逻辑连接词。如果“或”出现在前提中，我们可以用Coq中的 `destruct` 指令进行分类讨论。在下面的例子中，我们对于前提 `P \/ Q`进行分类讨论。要证明 `P \/ Q` 能推出原结论，就需要证明`P`与`Q`中的<font color="#2dc26b">任意一个</font>都可以推出原结论。
```Coq
Fact or_example:
  forall P Q R: Prop, (P -> R) -> (Q -> R) -> (P \/ Q -> R).
Proof.
  intros.
  destruct H1 as [HP | HQ].
  + pose proof H HP.
    apply H1.
  + pose proof H0 HQ.
    apply H1.
Qed.
```

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019183646.png)

上述代码的证明顺序为：
- 将H1拆分为HP和HQ
- 用H和HP证明出HP分支的正确性
- 用H0和HQ证明出HQ分支的正确性
- 证毕

### 例子4
相反的，如果要证明一条形如 `A \/ B`的结论整理，我们就只需要证明 `A`与 `B`两者之一成立就可以了。在Coq中的指令是：`left`与`right`。下面是选择左侧命题的例子。
```Coq
Lemma or_introl: forall A B: Prop, A -> A \/ B.
Proof.
  intros.
  left.
  apply H.
Qed.
```
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019184000.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231019184027.png)

## “非”的证明
”非“有两条重要性质：排中律与矛盾律
### 排中律
对于任意一个 命题 P，P 与非 P 中必有至少有一个为真。在 Coq 标准库中排中律称为 `classic` ，下面例子展示了在 Coq 排中律的应用。

### 矛盾律
对于任意命题 P，P 与非 P 不能**都**为真。在 Coq 中，如果能从前提中同时推导出 P 与非 P 就意味着导出了矛盾。这一般可以用 `tauto` 完成证明。
```Coq
Example not_ex2: forall P Q: Prop,
  P -> ~ P -> Q.
Proof.
  intros.
  tauto.
Qed.
```

## "存在"的证明
当待证明结论形为：存在一个 x 使得某个命题成立时，那么可以用 exists 指明一个具体的例子 （某个x）使得该性质成立。

```Coq
Parameter D:Set.
Parameter y z:D.
Parameter R S T:D -> Prop.
Lemma test :(forall x:D, (R x) -> (S x))-> (forall y:D, (S y) -> (T y))->(forall z:D, (R z)-> (T z)).
Proof.
intros.
apply H0.
apply H.
apply H1.
Qed.
Print test.
```
1. `Parameter D : Set` 表示 `D` 是一个集合，它是参数（parameter）类型，用来表示一些类型。
2. `Parameter y z : D` 表示 `y` 和 `z` 是 `D` 集合中的元素，它们也是参数，用来表示一些特定的元素。
3. `Parameter R S : D -> Prop` 表示 `R` 和 `S` 是从集合 `D` 到命题集合 `Prop` 的映射，也就是它们是一元谓词，用来表示关于 `D` 中元素的性质。
可以近似理解为，R和S是两个函数，y和z是可以放入里面的两个参数


## “任意“的证明
在逻辑中，与“存在”相对偶的量词是“任意”，即 Coq 中的 `forall` 。其实我们已经在 Coq 中证明了 许多关于 `forall` 的命题，最常见的证明方法就是使用 `pose proof` 指令。下面是一个简单的例子。
```Coq
Example forall_ex1: forall (X: Type) (P Q R: X -> Prop),
  (forall x: X, P x -> Q x -> R x) ->
  (forall x: X, P x /\ Q x -> R x).
Proof.
  intros X P Q R H x [HP HQ].
  pose proof H x HP HQ.
  apply H0.
Qed.
```
# 一些其它策略
## unfold not
在 Coq 中，`unfold not` 是一种策略，它用于展开（或展开）命题的否定形式。具体来说，它将 `not` 操作符（逻辑非）应用于一个命题，并将其展开为等效的形式。

`not` 操作符是用于表示否定的，它接受一个命题作为参数，并返回其否定。例如，`not A` 表示 "A 不成立" 或 "非 A"。

当你使用 `unfold not` 策略时，它会将目标中的 `not` 操作符展开，以便你可以更容易地处理否定形式的命题。这在某些证明中非常有用，因为展开否定可以帮助你更好地理解和处理命题。
以下是一个示例，演示了如何在 Coq 中使用 `unfold not` 策略：
```Coq
Lemma test : forall A B C : Prop, (A -> B)->(~B -> ~A).
Proof.
  unfold not.
  intros.
  apply H0. 
  apply H.
  exact H1.
Qed.
```


## contradiction
`contradiction`是Coq中的一种策略，用于处理目标中的矛盾情况。当你有一个目标，其中存在自相矛盾的陈述时，你可以使用`contradiction`策略来完成证明。具体来说，它寻找与当前上下文中的假设矛盾的证据，并将其用于完成证明。

`contradiction`策略的工作方式如下：

1. 如果当前上下文包含某个命题P和它的否定~P，那么`contradiction`会尝试找到这种矛盾，然后自动完成证明。
2. 如果当前上下文中没有直接的矛盾，`contradiction`会尝试寻找其他类型的矛盾，例如假设A和B，其中A和~B是矛盾的，或者它会尝试分析多个假设的组合，以查找潜在的矛盾。
```Coq
Lemma test : forall A B C : Prop, (~A \/ B) -> (A -> B).
Proof.
  intros.
  destruct H.
  - contradiction.
  - exact H.
Qed.
```

## elim (classic E)
Coq中的`elim (classic E)`是一种用于处理经典逻辑原理（classic）的策略。经典逻辑原理是逻辑中的一个重要原理，它表明对于任何命题E，要么E成立，要么~E成立，不存在两者都不成立的情况。

在Coq中，`elim (classic E)`是一种方式来引入经典逻辑原理，然后使用这个原理来处理证明中的情况分析。具体地，`elim (classic E)`有以下含义和效果：

1. 它引入了一个名为`(classic E)`的新证明上下文项，表示经典逻辑原理应用于E。这意味着`(classic E)`的类型是`E \/ ~E`，即要么E成立，要么~E成立。
    
2. 接下来，你可以使用`(classic E)`来分析E的真值，以便在证明中执行不同的推理分支。通常，你会使用Coq的`destruct`或`case`等策略来分析`(classic E)`，从而产生两个子目标，一个处理E成立的情况，另一个处理~E成立的情况。
    

以下是一个示例，演示如何使用`elim (classic E)`：
```Coq
Require Import Classical.
Parameter E F: Prop.
Lemma test: ~(E /\ F) ->  ~ E \/ ~ F.
Proof.
  intro.
  elim (classic E).
  intro.
  right.
  intro.
  apply H.
  split.
  exact H0.
  exact H1.
  left.
  exact H0.
Qed.
Print test.
```

## elim
在 Coq 中，`elim` 是一种策略，通常用于处理存在量词（`exists`）的证明分析，即分析存在某个元素满足某个性质的情况。`elim` 策略通常用于从存在性证明中提取实际的元素以进行后续的推理。

具体来说，`elim` 策略的作用是从一个存在量词的假设中提取元素，并生成一个或多个子目标，这些子目标可以用于进一步的证明。

语法：`elim (H : exists x, P x).`

其中，`H` 是存在性证明的假设，`(exists x, P x)` 表示存在某个元素 `x` 满足性质 `P x`。

`elim` 策略通常用于以下情况：

1. 从存在性证明中提取一个特定的元素，使得它满足某个性质。
2. 为了继续对提取的元素进行后续的证明步骤。

在使用 `elim` 策略后，你将会得到一个或多个子目标，其中每个子目标都会包含提取的元素以及相应的性质。这使你能够在这些子目标中进行进一步的推理。
```Coq
Parameter D: Set. 
Parameter x:D. 
Parameter R S :D->Prop. 
Lemma test :(exists y:D, (R y)) -> (forall x:D, (R x)-> (S x)) -> (exists y:D, (S 
y)).
Proof.
intros. 
elim H. 
intros. 
exists x0. 
apply H0. 
exact H1. 
Qed.
Print test.
```
比较绕口，一步一步跑一下程序还是比较容易理解的