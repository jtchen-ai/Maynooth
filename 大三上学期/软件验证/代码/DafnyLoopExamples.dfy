//LOOPS:
 method M(n:nat) returns ()
 { var i := 0; //n-i == n-0 == n
   while i < n
      decreases n-i;
      invariant 0 <= i<= n;
   {
      i := i + 1;
      //assert i == n;
   }
   assert i == n;
 }


method Count0(n: nat) returns (r:nat)
requires 0<=n;
ensures r == n;
{
   var i;
   assert 0 <= 0 <= n;
   i:= 0;
   assert 0 <= i <= n;
   while i < n
      decreases n-i
      invariant 0 <= i <= n 
   {  assert 0 <= i <= n  && i<n; //invariant && Guard
      assert 0 <= i+1 <= n ;//wp of assignment 
      i := i + 1;
      assert 0 <= i <= n ;//invariant
   }
   assert 0 <= i <= n  && i >= n; //invariant && !Guard
   assert i == n;
   r := i;
   assert r ==n;
}



method Count(n: nat) returns (r:nat)
ensures r == n;
{
   var i;
   assert 0 <= 0 <= n;
   i:= 0; //by Assignment rule
   assert 0 <= i <= n;
   while i < n
      decreases n-i;
      invariant 0 <= i <= n 
   {   
      assert 0 <= i <= n;
      assert 0 <= i+1 <= n;//invariant with i+1 subbed for i
      
      i := i + 1;  //by Assignment rule

    assert 0 <= i <= n;//invariant
   }
   assert 0 <= i <= n && i==n;//invariant and !Guard
   r := i;
}



method CountAssert(n: nat) returns (r:nat)
ensures r == n;
{
   var i;
   assert 0 <= 0 <= n;
   i:= 0;
   assert 0 <= i <= n;
   while i < n
      invariant 0 <= i <= n 
      decreases  n - i
  {   assert 0 <= i < n;
      assert 0 <= i +1 <= n && i <n;
      assert 0 <= i +1 <= n;
      i := i + 1;
      assert 0 <= i <= n;
   }
   assert 0 <= i <= n && i == n;
   r := i;
   assert 0 <= r <= n && r == n;
}

method IntegerSqRt0(n:nat) returns (r: nat)
{   
	r := 0; 
	while ((r+1)*(r+1) <= n) 
   decreases  n - (r + 1) * (r + 1)
   invariant 0 <= r && r*r <=n;
    {
      r:= r+1;
      assert 0 <= r && r*r <=n; //invariant 
    }
	assert 0 <= r && r*r <= n < (r+1)*(r+1);

}

