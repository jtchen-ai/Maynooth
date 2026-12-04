---
tags:
  - CS357
---

FZU：
MU：

Q1-1
```coq
Parameter A B C : Prop.
Lemma l1 : (A -> B) -> (B -> C) -> (A -> C).
Proof.
 intros HA HAB HBC.
 apply HAB.
 apply HA.
 exact HBC.
Qed.
```
Q1-2
```coq
Parameter A B C : Prop.
Lemma l1 : A -> A.
Proof.
 intros HA.
 exact HA.
Qed.
```
Q1-3
```coq
Parameter A B C : Prop.
Lemma l1 : A -> (B -> A).
Proof.
 intros HA HB.
 exact HA.
Qed.
```
Q2-1
```coq
Parameter P Q R : Prop.
Lemma l1 : (P -> Q -> R) -> Q -> P -> R.
Proof.
 intros HPQR HQ HP.
 apply HPQR.
 exact HP.
 exact HQ.
Qed.
```
Q2-2
```coq
Parameter P Q R : Prop.
Lemma l1 : (P -> R) -> P -> Q -> R.
Proof.
 intros HPR HP HQ.
 apply HPR.
 exact HP.
Qed.
```
Q2-3
```coq
Parameter P Q R : Prop.
Lemma l1 : (P -> P -> Q) -> P -> Q.
Proof.
 intros HPPQ HP.
 apply HPPQ.
 exact HP.
 exact HP.
Qed.
```
Q2-4
```coq
Parameter P Q R : Prop.
Lemma l1 : (P -> Q) -> P -> P -> Q.
Proof.
 intros HPQ HP1 HP2.
 apply HPQ.
 exact HP1.
Qed.
```


Q2-5
```coq
Parameter P Q R S: Prop.
Lemma l1 : (P -> Q) -> (P -> R) -> (Q -> R -> S) -> P -> S.
Proof.
 intros HPQ HPR HQRS HP.
 apply HQRS.
 apply HPQ.
 exact HP.
 apply HPR.
 exact HP.
Qed.
```
Q2-6
```coq
Parameter P Q R S: Prop.
Lemma l1 : ((((P -> Q) -> P) -> P) -> Q) -> Q.
Proof.
 intros H.
 apply H.
 intros H1.
 apply H1.
 intros H2.
 apply H.
 intro H3.
 apply H2.
Qed.
```


在Coq中，`apply` 和 `exact` 是两个用于证明的不同策略，它们有以下区别：

1. `apply` 策略：
    
    - `apply` 策略用于将一个定理（或前提条件）的结论应用到当前证明目标上，从而将目标转化为证明该定理（或前提条件）的子目标。
    - 它允许你使用某个已知的命题或定理来证明当前的目标，前提是目标与该命题或定理的结论匹配。
    - `apply` 具有更多的灵活性，因为它可以用于应用定理的结论中的部分条件，从而将目标转化为更小的子目标。这在复杂的证明中非常有用。
2. `exact` 策略：
    
    - `exact` 策略用于直接证明目标，前提条件必须与目标完全匹配。
    - 它要求你提供一个与当前目标完全相同的命题，然后Coq会直接接受这个命题作为证明，前提是它确实是一个正确的证明。
    - `exact` 在只有目标和前提完全相同的情况下才能使用，因此它的使用范围相对较窄。

总结起来，`apply` 用于将定理或前提的结论应用于目标并生成子目标，而 `exact` 用于直接证明目标，前提条件必须与目标完全匹配。通常情况下，`apply` 更常用，因为它具有更大的灵活性，可以处理更复杂的证明情况。