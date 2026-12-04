---
tags:
  - CS357
---
# 重点
## \*Natural Deduction Proof Rules: OR AND……
[[自然演绎法]]
[[Coq]]
# 为什么要logic
自然语言是模糊的（有歧义）
逻辑是unambiguous的

# COQ中的证明策略
Introduction: The tactic intro takes a goal of the form P -> Q and makes P a hypothesis, and makes Q the new goal.
当你面对形式为 P→Q 的目标（goal）时，可以使用 `intro` 策略。这个策略会将 P 变成一个假设（hypothesis），并将 Q 设置为新的目标。
Elimination: If you have some hypothesis H of the form P -> Q then the tactic apply H implements implies-elimination, transforming agoal Q into the goal P.
如果你有形式为P→Q 的假设H，那么可以使用 `apply H` 策略。这实现了蕴含的消除，将目标 Q 转化为新的目标P。

# LEM
这里有个LEM，没很懂，晚点回来看