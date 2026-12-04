# CS357 lab3



## q1

### parta



| Step    | Expression      | Justification                        |
| ------- | --------------- | ------------------------------------ |
| 1.      | P  —>  Q        | Premise                              |
| 2.      | Q  —>  R        | Premise                              |
| 3.      | P               | Premise                              |
| **---** | **-----------** | **-------**                          |
| 4.      | Q               | —>  Elimination (Modus Ponens): 1, 3 |
| 5.      | R               | —> Elimination (Modus Ponens): 2, 4  |

### 



### partb

Require Import Classical.

Parameter P Q R S : Prop.

Lemma question1 : (P -> Q) -> (Q -> R) -> P -> R.
Proof.
  intros H1 H2 H3.
  apply H2.
  apply H1.
  exact H3.
Qed.
Print question1.



![image-20251126144528935](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126144528935.png)





## q2

### parta

### 

| Step | Formula | Rule          |
| ---- | ------- | ------------- |
| 1    | P ∧ Q   | Premise       |
| 2    | Q       | ∧ Elim: 1     |
| 3    | P       | ∧ Elim: 1     |
| 4    | Q ∧ P   | ∧ Intro: 2, 3 |

### partb



Lemma question2 : P /\ Q -> Q /\ P.
Proof.
  intros H.
  destruct H as [HP HQ].
  split.
  exact HQ.
  exact HP.
Qed.
Print question2.

![image-20251126144917957](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126144917957.png)

## q3

### parta

| Step | Formula     | Rule         |
| ---- | ----------- | ------------ |
| 1    | P → (Q ∧ R) | Premise      |
| 2    | \| P        | Assumption   |
| 3    | \| Q ∧ R    | → Elim: 1, 2 |
| 4    | \| Q        | ∧ Elim: 3    |
| 5    | P → Q       | → Intro: 2-4 |

### partb

Lemma question3 : (P -> Q /\ R) -> P -> Q.
Proof.
  intros H HP.
  apply H in HP.
  destruct HP as [HQ HR].
  exact HQ.
Qed.
Print question3.

![image-20251126145023794](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126145023794.png)

## q4

### parta

| Step | Formula     | Rule                |
| ---- | ----------- | ------------------- |
| 1    | P → R       | Premise             |
| 2    | Q → R       | Premise             |
| 3    | \| P ∨ Q    | Assumption          |
| 4    | \| \| P     | Assumption          |
| 5    | \| \| R     | → Elim: 1, 4        |
| 6    | \| \| Q     | Assumption          |
| 7    | \| \| R     | → Elim: 2, 6        |
| 8    | \| R        | ∨ Elim: 3, 4-5, 6-7 |
| 9    | (P ∨ Q) → R | → Intro: 3-8        |

### partb

Lemma question4 : (P -> R) -> (Q -> R) -> (P \/ Q) -> R.
Proof.
  intros HPR HQR HPQ.
  destruct HPQ as [HP | HQ].
  apply HPR.
  exact HP.
  apply HQR.
  exact HQ.
Qed.
Print question4.

![image-20251126145340855](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126145340855.png)



## q5

### parta

| Step | Formula | Rule                |
| ---- | ------- | ------------------- |
| 1    | P ∨ Q   | Premise             |
| 2    | ¬P      | Premise             |
| 3    | \| P    | Assumption          |
| 4    | \| ⊥    | ⊥ Intro: 2, 3       |
| 5    | \| Q    | ⊥ Elim: 4           |
| 6    | \| Q    | Assumption          |
| 7    | \| Q    | Reiteration: 6      |
| 8    | Q       | ∨ Elim: 1, 3-5, 6-7 |

### partb

Lemma question5 : (P \/ Q) -> ~P -> Q.
Proof.
  intros HPQ HnP.
  destruct HPQ as [HP | HQ].
  contradiction.
  exact HQ.
Qed.
Print question5.

![image-20251126145443885](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126145443885.png)

## q6

### parta

| Step | Formula | Rule          |
| ---- | ------- | ------------- |
| 1    | P       | Premise       |
| 2    | Q       | Premise       |
| 3    | P ∧ Q   | ∧ Intro: 1, 2 |

### partb

Lemma question6 : P -> Q -> P /\ Q.
Proof.
  intros HP HQ.
  split.
  exact HP.
  exact HQ.
Qed.
Print question6.

![image-20251126145539420](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126145539420.png)

## q7

### parta

| Step | Formula | Rule          |
| ---- | ------- | ------------- |
| 1    | P → Q   | Premise       |
| 2    | R → S   | Premise       |
| 3    | P ∧ R   | Premise       |
| 4    | P       | ∧ Elim: 3     |
| 5    | R       | ∧ Elim: 3     |
| 6    | Q       | → Elim: 1, 4  |
| 7    | S       | → Elim: 2, 5  |
| 8    | Q ∧ S   | ∧ Intro: 6, 7 |

### partb

Lemma question7 : (P -> Q) -> (R -> S) -> (P /\ R) -> Q /\ S.
Proof.
  intros HPQ HRS HPR.
  destruct HPR as [HP HR].
  split.
  apply HPQ.
  exact HP.
  apply HRS.
  exact HR.
Qed.
Print question7.

![image-20251126145604221](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126145604221.png)



## q8

### parta

| Step | Formula  | Rule                |
| ---- | -------- | ------------------- |
| 1    | ¬P ∨ Q   | Premise             |
| 2    | \| P     | Assumption          |
| 3    | \| \| ¬P | Assumption          |
| 4    | \| \| ⊥  | ⊥ Intro: 2, 3       |
| 5    | \| \| Q  | ⊥ Elim: 4           |
| 6    | \| \| Q  | Assumption          |
| 7    | \| \| Q  | Reiteration: 6      |
| 8    | \| Q     | ∨ Elim: 1, 3-5, 6-7 |
| 9    | P → Q    | → Intro: 2-8        |

### partb

Lemma question8 : ~P \/ Q -> P -> Q.
Proof.
  intros H HP.
  destruct H as [HnP | HQ].
  contradiction.
  exact HQ.
Qed.
Print question8.

![image-20251126145654356](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126145654356.png)

## q9

### parta

| Step | Formula           | Rule         |
| ---- | ----------------- | ------------ |
| 1    | (P → Q) ∧ (Q → R) | Premise      |
| 2    | \| P              | Assumption   |
| 3    | \| P → Q          | ∧ Elim: 1    |
| 4    | \| Q → R          | ∧ Elim: 1    |
| 5    | \| Q              | → Elim: 3, 2 |
| 6    | \| R              | → Elim: 4, 5 |
| 7    | P → R             | → Intro: 2-6 |

### partb

Lemma question9 : (P -> Q) /\ (Q -> R) -> P -> R.
Proof.
  intros H HP.
  destruct H as [HPQ HQR].
  apply HQR.
  apply HPQ.
  exact HP.
Qed.
Print question9.

![image-20251126145731148](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126145731148.png)

## q10

### parta

| Step | Formula              | Rule                |
| ---- | -------------------- | ------------------- |
| 1    | P ∧ (Q ∨ R)          | Premise             |
| 2    | P                    | ∧ Elim: 1           |
| 3    | Q ∨ R                | ∧ Elim: 1           |
| 4    | \| Q                 | Assumption          |
| 5    | \| P ∧ Q             | ∧ Intro: 2, 4       |
| 6    | \| (P ∧ Q) ∨ (P ∧ R) | ∨ Intro: 5          |
| 7    | \| R                 | Assumption          |
| 8    | \| P ∧ R             | ∧ Intro: 2, 7       |
| 9    | \| (P ∧ Q) ∨ (P ∧ R) | ∨ Intro: 8          |
| 10   | (P ∧ Q) ∨ (P ∧ R)    | ∨ Elim: 3, 4-6, 7-9 |

### partb

Lemma question10 : P /\ (Q \/ R) -> (P /\ Q) \/ (P /\ R).
Proof.
  intros H.
  destruct H as [HP HQR].
  destruct HQR as [HQ | HR].
  left.
  split.
  exact HP.
  exact HQ.
  right.
  split.
  exact HP.
  exact HR.
Qed.
Print question10.

![image-20251126145816261](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126145816261.png)

## q11



### parta

| Step | Formula     | Rule         |
| ---- | ----------- | ------------ |
| 1    | P → (Q → R) | Premise      |
| 2    | P ∧ Q       | Premise      |
| 3    | P           | ∧ Elim: 2    |
| 4    | Q           | ∧ Elim: 2    |
| 5    | Q → R       | → Elim: 1, 3 |
| 6    | R           | → Elim: 5, 4 |

### partb

Lemma question11 : (P -> (Q -> R)) -> P /\ Q -> R.
Proof.
  intros H H2.
  destruct H2 as [HP HQ].
  apply H.
  exact HP.
  exact HQ.
Qed.
Print question11.

![image-20251126145905780](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126145905780.png)

## q12



### parta

| Step | Formula           | Rule                 |
| ---- | ----------------- | -------------------- |
| 1    | (P → Q) ∧ (R → S) | Premise              |
| 2    | P ∨ R             | Premise              |
| 3    | P → Q             | ∧ Elim: 1            |
| 4    | R → S             | ∧ Elim: 1            |
| 5    | \| P              | Assumption           |
| 6    | \| Q              | → Elim: 3, 5         |
| 7    | \| Q ∨ S          | ∨ Intro: 6           |
| 8    | \| R              | Assumption           |
| 9    | \| S              | → Elim: 4, 8         |
| 10   | \| Q ∨ S          | ∨ Intro: 9           |
| 11   | Q ∨ S             | ∨ Elim: 2, 5-7, 8-10 |

### partb

Lemma question12 : (P -> Q) /\ (R -> S) -> (P \/ R) -> Q \/ S.
Proof.
  intros H1 H2.
  destruct H1 as [HPQ HRS].
  destruct H2 as [HP | HR].
  left.
  apply HPQ.
  exact HP.
  right.
  apply HRS.
  exact HR.
Qed.
Print question12.

![image-20251126145932861](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126145932861.png)

## q13



### parta

| Step | Formula | Rule          |
| ---- | ------- | ------------- |
| 1    | ¬P → Q  | Premise       |
| 2    | ¬Q      | Premise       |
| 3    | \| ¬P   | Assumption    |
| 4    | \| Q    | → Elim: 1, 3  |
| 5    | \| ⊥    | ⊥ Intro: 2, 4 |
| 6    | ¬¬P     | ¬ Intro: 3-5  |
| 7    | P       | ¬¬ Elim: 6    |

### partb

Lemma question13 : (~P -> Q) -> ~Q -> P.
Proof.
  intros H1 H2.
  apply NNPP.
  intro HnP.
  apply H2.
  apply H1.
  exact HnP.
Qed.
Print question13.

![image-20251126150009325](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126150009325.png)

## q14



### parta

| Step | Formula       | Rule                            |
| ---- | ------------- | ------------------------------- |
| 1    | ¬(P ∧ Q)      | Premise                         |
| 2    | \| ¬(¬P ∨ ¬Q) | Assumption                      |
| 3    | \| \| ¬P      | Assumption                      |
| 4    | \| \| ¬P ∨ ¬Q | ∨ Intro: 3                      |
| 5    | \| \| ⊥       | ⊥ Intro: 2, 4                   |
| 6    | \| P          | RAA (Reductio Ad Absurdum): 3-5 |
| 7    | \| \| ¬Q      | Assumption                      |
| 8    | \| \| ¬P ∨ ¬Q | ∨ Intro: 7                      |
| 9    | \| \| ⊥       | ⊥ Intro: 2, 8                   |
| 10   | \| Q          | RAA: 7-9                        |
| 11   | \| P ∧ Q      | ∧ Intro: 6, 10                  |
| 12   | \| ⊥          | ⊥ Intro: 1, 11                  |
| 13   | ¬¬(¬P ∨ ¬Q)   | ¬ Intro: 2-12                   |
| 14   | ¬P ∨ ¬Q       | ¬¬ Elim: 13                     |

### partb

Lemma question14 : ~ (P /\ Q) -> ~P \/ ~Q.
Proof.
  intros H.
  destruct (classic P) as [HP | HnP].
  right.
  intro HQ.
  apply H.
  split.
  exact HP.
  exact HQ.
  left.
  exact HnP.
Qed.
Print question14.

![image-20251126150035981](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126150035981.png)

## q15



### parta

| Step | Formula | Rule          |
| ---- | ------- | ------------- |
| 1    | ¬Q      | Premise       |
| 2    | P → Q   | Premise       |
| 3    | \| P    | Assumption    |
| 4    | \| Q    | → Elim: 2, 3  |
| 5    | \| ⊥    | ⊥ Intro: 1, 4 |
| 6    | ¬P      | ¬ Intro: 3-5  |

### partb



Lemma question15 : ~Q -> (P -> Q) -> ~P.
Proof.
  intros HnQ HPQ HP.
  apply HnQ.
  apply HPQ.
  exact HP.
Qed.
Print question15.

![image-20251126150056421](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251126150056421.png)