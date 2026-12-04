// Example 1: Introducing variant functions

method QuotientModulus() returns (x: nat, y :nat)
ensures  x == 191 / 7 && y == 191 % 7;
{
  x, y := 0, 191; 
	while !(y < 7) 
  	invariant 0 <= y && 7 * x + y == 191 
    decreases y; // variant function (used to prove termination)
	{
		 y := y -7;
		 x := x + 1;
	}
	
}


// we can simulate the variant function using ghost variables 
method QuotientModulusVariant() returns (x: nat, y :nat)
ensures  x == 191 / 7 && y == 191 % 7;
{
  	x, y := 0, 191; 
	while !(y < 7) 
      	decreases y; // variant function
	invariant 0 <= y && 7 * x + y == 191 
	{
		 ghost var d:= y; //simulates variant function y 
		 y := y -7;
		 x := x + 1;
		 assert d > y; // simulates variant function - i.e. this is what must be proved to show that the variant function is decreasing
	}
}


//note if we change the loop body,  the spec stays 
//the same as the software clients view hasn't changed

method QuotientModulusQB() returns (x: nat, y :nat)ensures  x == 191 / 7 && y == 191 % 7;
ensures  x == 191 / 7 && y == 191 % 7;
{
  x, y := 0, 191; 
	while !(y < 7) 
    	decreases y; // variant function
	invariant 0 <= y && 7 * x + y == 191 
	{
		 //ghost var d:= y; //simulates variant function y 
		 x,y:= 27,2;
		 //assert d > y; // simulates variant function - decreasing
	}
}



/* Dafny automatically suggests variant functions 
(decreases clauses) when it can. */

//Example 2: Variant functions must be bounded below 
method ComputingSums_variant() returns (s: nat)
//requires true;
ensures s ==33 * (33 - 1) / 2;
{
    var n;
    s, n := 0, 0;
    while n != 33 
    invariant s == n * (n - 1) / 2 
    decreases 33-n; // correct as n == 33 at end of loop
    //decreases n-33; // incorrect - must be bounded below
    //decreases  if n <= 33 then 33 - n else n - 33 // suggested by Dafny
   {
     s := s + n;
     n := n + 1;
    }
    
}

//Example 3: Variant functions are typically derived from the guard 
method IntegerSqRt1(n:nat) returns (r: nat)
ensures r*r <= n;
ensures n < (r+1)*(r+1); 
{   
	r := 0; 
	while (r+1)*(r+1) <= n 
	invariant 0 <= r && r*r <= n 
   	decreases  n - (r + 1)*(r + 1) //upperbound - loop variable expression
  	{
     	 r:= r +1;
    	}
	assert 0 <= r && r*r <= n && n < (r+1)*(r+1); // Invariant && !Guard
  //i.e. the invariant is 0 <= r && r*r <= n 
}

/* Invariants are related to the postcondition (Invariant && ! Guard)
Invariants describe a snapshot of the loop computation so they
describe properties of variables changed in the loop. E.g. If we add an extra variable 
s to hold the value of (r+1)*(r+1) we then strengthen the invariant by adding in this 
equality s == (r+1)*(r+1). Otherwise the verifier will not be able to prove that the loop 
body (which refers to s) satisfies the invariant proof obligations.*/

method IntegerSqRt2(n:nat) returns (r: nat, s:nat)
ensures r*r <= n;
ensures n < (r+1)*(r+1); 
{   
	r := 0; 
  	s:= 1;
	while s <= n 
	invariant 0 <= r && r*r <= n 
   	invariant s == (r+1)*(r+1) //added  variable s to store (r+1)*(r+1)- comment out to see the error
   	decreases  n-s;
  	{
      		s:= s+2*r + 3;
      		r:= r +1;
    	}
	assert 0 <= r && r*r <= n && n < (r+1)*(r+1); // Invariant && !Guard
	
}

//Linear search on a sequence of integers to find 
//the index of the first element where predicate P is true. 
//Arrays are implemented as sequences in Dafny

/* Example 4:Working with containers such as sequence and arrays

Methods can be brought together in classes. Also demonstrates sequences and arrays in Dafny
quantifier notation, generic type <T>,  and use of predicates in specifications and code.
*/

class LSArray
{
      /* This method looks for the first element in a sequence a which 
      has the property P and it resurns the index of that element*/

      method LinearSearch<T>(a: seq<T>, P: T -> bool)
      returns (n: int)
      requires exists i :: 0 <= i < |a| && P(a[i])
      ensures 0 <= n < |a| && P(a[n])
      {
          n := 0;
         while true
         invariant 0 <= n < |a|
         invariant exists i :: n <= i < |a| && P(a[i])
         decreases |a| - n
         // decreases  if n <= |a| then |a| - n else n - |a|
         {
              if P(a[n]) {
               return; // prove the postcondition holds
               }
               n := n + 1;
         }
      }
     
      predicate P(x:int) { x%2 ==0}
      predicate IsOdd(x:int) { x%2 !=0}
      
      
     

/*Repeating the example above by replacing sequences by arrays and 
predicate P with predicate IsOdd and type T by int*/

      method LinearSearcha<T>(a: array<int>, IsOdd: int -> bool)
      returns (n: int)
      requires exists i :: 0 <= i < a.Length && IsOdd(a[i])
      ensures 0 <= n < a.Length && IsOdd(a[n])
      {
          n := 0;
         while true
         invariant 0 <= n < a.Length
         invariant exists i :: n <= i < a.Length && IsOdd(a[i])
         decreases  if n <= a.Length then a.Length - n else n -a.Length
         {
              if IsOdd(a[n]) {
               return; // prove the postcondition holds
               }
               n := n + 1;
         }
      }

/* If we are not guaranteed that such an element exists i.e. the precondition
 requires exists i :: 0 <= i < a.Length && IsOdd(a[i]) is not provided then we need to consider
 reaching the end of the search space without finding an element where IsOdd holds 
 */
      method LinearSearch1<T>(a: array<T>, IsOdd: T -> bool)
      returns (n: int)
      ensures 0 <= n <= a.Length // allowed range for n
      ensures n == a.Length || IsOdd(a[n]) // we dont find an element or we do find an element
      ensures n == a.Length ==> forall i :: 0 <= i < a.Length ==> !IsOdd(a[i]); // if n == a.length then no elment exists in the search space with the property IsOdd
      {
         n:= 0;

         while (n!=a.Length) 
         invariant 0<= n && n <= a.Length
         invariant forall i :: 0 <= i < n ==> !IsOdd(a[i]);
         decreases  if n <= a.Length then a.Length - n else n - a.Length
   	 {
               if IsOdd(a[n]) {
               return;} // prove the postcondition holds
               n := n + 1;
            }
      	}

}



//Example 5: Recursion
/* Two examples below do not terminate.
method BadDouble(x: int) returns (d: int)
ensures d == 2 * x
{
   var y := BadDouble(x - 1);
   d := y + 2;
}

method PwrtwlId(x: int) returns (y: int)
ensures y == x
decreases x;
{
if x % 2 == 0 { y := x; } else { y := PwrtwlId(x); }
}
 */

//Example 6: decreases clauses record termination metrics for recursive definitions 
function Fib(n: nat): nat
decreases n
{
        if n < 2 then n else Fib(n - 2) + Fib(n - 1)
}

function SeqSum(s: seq<int>, lo: int, hi: int): int
requires 0 <= lo <= hi <= |s|
decreases hi-lo;
{
        if lo == hi then 0 else s[lo] + SeqSum(s, lo+1, hi)
}

