method Triple(x: int) returns (r: int)
 requires x % 2 == 0
 ensures r == 3*x
{
 var y;
 assert 6*(x/2) == 3*x; // by assign rule and composition rule
 y:= x / 2;
 assert 6*y == 3*x; // by assign rule
 r := 6*y;
 assert r == 3*x;
}


method Triple1(x: int) returns (r: int)
 requires x % 2 == 0
 ensures r == 3*x
{ 
 if x == 0 { 
    r := 0; 
 } 
 else { 
    var y;
    y := 2*x;  
    r := x + y;    
 }
}

method Triple2(x: int) returns (r: int)
 requires x % 2 == 0
 ensures r == 3*x
{
  assert x % 2 == 0;
  assert x == 0 || x !=0;  
 if x == 0 { 
    assert x ==0; // B Guard X==0
    assert 0 == 3*x;
    r := 0; //C1
    assert r == 3*x;
 } 
 else { //C2
    assert x!=0; // ! Guard
    var y;
    assert x + (2*x) == 3*x;  // using assign rule and composition
    y := 2*x; 
    assert x + y == 3*x; // using assign rule 
    r := x + y;
    assert r == 3*x;
 }
 assert r == 3*x;
}

method Index(n: int) returns (i: int)
  requires 1 <= n
  ensures 0 <= i < n
{
  i := n / 2;
  //i := 0;
}


method TripleN(x: int) returns (r: int)
  ensures r == 3*x
{
  var y := 2*x;
  r := x + y;
  ghost var a, b := DoubleQuadruple(x);
  assert a <= r <= b || b <= r <= a;

}
ghost method DoubleQuadruple(x: int) returns (a: int, b: int)
  ensures a == 2*x && b == 4*x
{
  a := 2*x;
  b := 2*a;
}

function Average(a: int, b: int): int {
  (a + b) / 2
}

// To compile Ctrl + Shift+B
// To compile and run F5

method Main() {
 var t := Triple(10);
 assert t==3*10;
 print "The value is ", t, "\n";
 //var x := Index(50);
 //var y := Index(50);
 //assert x == y;
}


