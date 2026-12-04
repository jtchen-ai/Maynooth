//Arrays I
method LinearSearch0<T>(a: array<T>, P: T -> bool)
returns (n: int)
ensures 0 <= n <= a.Length
ensures n == a.Length || P(a[n])
{
    n := 0;
    while n != a.Length
    invariant 0 <= n <= a.Length
    {
        if P(a[n])
        { return; }
        n := n + 1;
    }
        //1. return; jumps to end of method, and you need to prove the postcondition
        //2. with break; – we cant rely on invariant and !Guard being true at end of the loop*/

}


//An alternative implementation that satisfies the spec
method LinearSearch0_alt<T>(a: array<T>, P: T -> bool)
returns (n: int)
ensures 0 <= n <= a.Length
ensures n == a.Length || P(a[n])
//lets strengthen our postcondition - what does it mean to have n == a.Length
//ensures n == a.Length ==> forall i :: 0 <= i < a.Length ==> ! P(a[i])
{
    n := a.Length;
}

//Add the code and loop invariant to prove the postcondition
method LinearSearch1<T>(a: array<T>, P: T -> bool)
returns (n: int)
ensures 0 <= n <= a.Length
ensures n == a.Length || P(a[n])
ensures n == a.Length ==> forall i :: 0 <= i < a.Length ==> ! P(a[i])
{
    n := 0;
    while n != a.Length
    invariant 0 <= n <= a.Length
    invariant forall i :: 0 <= i < n ==> ! P(a[i])
    {
        if P(a[n])
        { return; }
        n := n + 1;
    }
}


//Be more precise e.g. we can promise to return the first occurrence of an element satisfying P. 
// there's no element satisfying P among the first n elements of the array.
method LinearSearch2<T>(a: array<T>, P: T -> bool)
returns (n: int)
ensures 0 <= n <= a.Length
ensures n == a.Length || P(a[n])
ensures forall i :: 0 <= i < n ==> !P(a[i])
{
    //body as before
    n := 0;
    while n != a.Length
    invariant 0 <= n <= a.Length
    invariant forall i :: 0 <= i < n ==> ! P(a[i])
    {
        if P(a[n])
        { return; }
        n := n + 1;
    }
}


// Assume the search item exists. In this case, we use the existential quantifier exists
method LinearSearch3<T>(a: array<T>, P: T -> bool)
returns (n: int)
requires exists i :: 0 <= i < a.Length && P(a[i])
ensures 0 <= n < a.Length && P(a[n])
{

    n := 0;
    while true //simplified since n never reaches a.Length
        invariant 0 <= n < a.Length
        invariant exists i :: n <= i < a.Length && P(a[i])
        decreases a.Length - n
        {
         if P(a[n]) { return; }
         n := n + 1;
        }
}


//Array II
method Min(a: array<int>) returns (m: int)
ensures forall i :: 0 <= i < a.Length ==> m <= a[i]
{
    var n := 0;
    while n != a.Length
    invariant 0 <= n <= a.Length
    invariant forall i :: 0 <= i < n ==> m <= a[i]
    {
        if a[n] < m {
        m := a[n];
        }
        n := n + 1;
    }
}


method Min1(a: array<int>) returns (m: int)
//requires a.Length != 0
ensures forall i :: 0 <= i < a.Length ==> m <= a[i]
//ensures exists i :: 0 <= i < a.Length && m == a[i]
{
    var n := 0;
    //m := a[0];
    while n != a.Length
    invariant 0 <= n <= a.Length
    invariant forall i :: 0 <= i < n ==> m <= a[i]
    //invariant exists i :: 0 <= i < a.Length && m == a[i]
    {
        if a[n] < m {
        m := a[n];
        }
        n := n + 1;
    }
}

/* Given two sorted arrays, a and b, fnd the minimum absolute
diference between an element of a and an element of b. */

function method Dist(x: int, y: int): nat {
if x < y then y - x else x - y
}


method CanyonSearch(a: array<int>, b: array<int>) returns (d: nat)
requires a.Length != 0 && b.Length != 0
requires forall i,j :: 0 <= i < j < a.Length ==> a[i] <= a[j]
requires forall i,j :: 0 <= i < j < b.Length ==> b[i] <= b[j]
ensures exists i,j :: 0 <= i < a.Length &&
0 <= j < b.Length && d == Dist(a[i], b[j])
ensures forall i,j :: 0 <= i < a.Length && 0 <= j < b.Length ==> d <= Dist(a[i], b[j])
{
    d := Dist(a[0], b[0]);
    var n, m := 0, 0;
    while n < a.Length && m < b.Length
    invariant exists i,j :: 0 <= i < a.Length && 0 <= j < b.Length && d == Dist(a[i], b[j])
    invariant forall i,j :: 0 <= i < a.Length && 0 <= j < b.Length ==> d <= Dist(a[i], b[j]) || (n <= i && m <= j)
    invariant 0 <= n <= a.Length && 0 <= m <= b.Length
    decreases a.Length - n + b.Length - m
    {
        if Dist(a[n], b[m]) < d { d := Dist(a[n], b[m]); }
        if a[n] < b[m] {
            n := n + 1;
        } else {
            m := m + 1;
        }
    }
}

//MinArray: find minimum in array

method MinArray(a: array<int>) returns (m: int) 
	requires a.Length != 0
	ensures forall i :: 0 <= i < a.Length ==> m <= a[i]
    ensures exists i :: 0 <= i < a.Length && m == a[i] 

	{ 
		var n := 0; 
        m:=a[0];
		while n != a.Length 
			invariant 0 <= n <= a.Length 
			invariant forall i :: 0 <= i < n ==> m <= a[i]
            invariant exists i :: 0 <= i < a.Length && m == a[i]
		{ 
			if a[n] < m { 
				m := a[n];
			}
			n := n + 1;
		}
	}

    //modifies
    method SetEndPoints(a: array<int>, left: int, right: int) 			
	requires a.Length != 0 
	modifies a  //remove this to see the  premission error
	{  
		    a[0] := left; 
		    a[a.Length - 1] := right;  
	}

    //arrays are references
    method Aliases(a: array<int>, b: array<int>) 
	requires 100 <= a.Length 
	modifies a //remove this to see the  premission error
		{ 
			a[0] := 10; 
			var c := a; 
			if b == a { 
				b[10] := b[0] + 1;   // ok since b == a
			} 
			c[20] := a[14] + 2;   //ok since c == a
		}

    //The expression old(E) denotes the value of E on entry to 	the enclosing method. 	
	method UpdateElements(a: array<int>) 
	requires a.Length == 10 
	modifies a 
	ensures old(a[4]) < a[4] 
	ensures a[6] <= old(a[6]) 
	ensures a[8] == old(a[8]) 
	{ 
			a[4], a[8] := a[4] + 3, a[8] + 1; 
			a[7], a[8] := 516, a[8] - 1; 
	}

//Allocatnng new arrays
    method NewArray() returns (a: array<int>) 
	ensures fresh (a) 
    ensures a.Length == 20 
		{ 
			a := new int[20]; 
			var b := new int[30]; 
			a[6] := 216; 
			b[7] := 343; 
		} 		
    method Caller() { 
        var a := NewArray();
        a[8] := 512;     // possible error: modification of a not allowed - must include fresh(a) above
    }

    //Initialising an array
    method InitArray<T>(a: array<T>, d: T) 
	modifies a 
	ensures forall i :: 0 <= i < a.Length ==> a[i] == d
	{ 
		var n := 0; 
		while n != a.Length 
			invariant 0 <= n <= a.Length 
			invariant forall i :: 0 <= i < n ==> a[i] == d
	 	{ 
			a[n] := d; 
			n := n + 1; 
		}
	}
    //Incrementing an array's values
    method IncrementArray(a: array<int>) 
		modifies a 
		ensures forall i :: 0 <= i < a.Length ==> a[i] == old(a[i]) + 1
		 { 
			var n := 0; 
			while n != a.Length 
				invariant 0 <= n <= a.Length 
				invariant forall i :: 0 <= i < n ==> a[i] == old(a[i]) + 1
                invariant forall i :: n <= i < a.Length ==> a[i] == old(a[i]) //strengthen by adding this invariant
			{ 
				a[n] := a[n] + 1; 
				n := n + 1; 
			}  // error: second loop invariant not maintained
	}

    //Copy Arrays
    method CopyArray(src: array, dst: array) 
	requires src.Length == dst.Length 
	modifies dst 
	ensures forall i :: 0 <= i < src.Length ==> dst[i] == old(src[i])
	{ 
		 var n := 0; 
		 while n != src.Length 
			  invariant 0 <= n <= src.Length 
			  invariant forall i :: 0 <= i < n ==> dst[i] == old(src[i]) 
			  invariant forall i :: 
					         0 <= i < src.Length ==> src[i] == old(src[i]) 
		{   dst[n] := src[n]; n := n + 1;  }
	}

    //SelectionSort - nested loops
    method SelectionSort(a: array<int>) 
	modifies a 
	ensures forall i,j :: 0 <= i < j < a.Length ==> a[i] <= a[j] 
    ensures multiset(a[..]) == old(multiset(a[..]))
    { 
		    var n := 0; 
		    while n != a.Length 
			invariant 0 <= n <= a.Length 
			invariant forall i,j :: 0 <= i < j < n ==> a[i] <= a[j] 
			invariant multiset(a[..]) == old(multiset(a[..])) 
            invariant forall i,j :: 0 <= i < n <= j < a.Length ==> a[i] <= a[j]
	        {
		        var mindex, m := n, n + 1; 
		        while m != a.Length 
			    invariant n <= mindex < m <= a.Length 
			    invariant forall i :: n <= i < m ==> a[mindex] <= a[i] 			
                { 
			        if a[m] < a[mindex] { mindex := m; } 
			        m := m + 1; 
		        }
		        a[n], a[mindex] := a[mindex], a[n];
		        assert forall i,j :: 0 <= i < j < n ==> a[i] <= a[j];  // ok
		        n := n + 1;
	        }	
    }									
