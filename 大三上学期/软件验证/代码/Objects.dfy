//Objects.dfy


/* Example 5: Classes

Demonstrates object invariants ( written as the predicate Valid(), which 
must be established by the constructor, and be preserved by methods ( i.e. true before a method call 
and true after a method call). 

Object invariants relate abstract ( specififcation) data which the client thinks in terms of, 
to the concrete (implementation) data that the  programmer thinks in terms of. This allows proof 
that the implementaion satisfies the specification even though these two views are often written in terms of 
different types.

A class ChecksumMachine, whose objects compute a checksum for some data follows.  
Clients can provide the  data in pieces, rather than having to supply all the data to be 
checksummed at once. 

What we show the client: 

class ChecksumMachine{
  ghost var data: string //the data is a sequence of characters

  // the object invariant
  predicate Valid() 
    reads this  // can access data in the object to which it belongs

  // constructors establish the object invariant and initialise the fields
  constructor () 
    ensures Valid() && data == ""

  // Methods perserve the object invariant Valid() so they are part of each methods pre and post
  //Append concatenates the string d to existing data
  method Append(d: string)
    requires Valid() 
    modifies this // can modify data in the object to which it belongs
    ensures Valid() && data == old(data) + d   // old refers to the pre-state 


  // function methods can be used in a specififcation, as well as in code
  function method Checksum(): int
    requires Valid()
    reads this
    
    ensures Checksum() == Hash(data) // checksum will be a simple hash code

*/

// note Hash and Checksum are defined below
class ChecksumMachine {
  ghost var data: string   //the data is a sequence of characters(spec only)
  var cs: int  // a field which stores the checksum-so-far. 


/* 
Valid() describes an invariant of each object 

What makes this predicate an object invariant comes down to how we use it: 
as a postcondition of the constructor, and as a pre- and postcondition of every method. 
In other words, the constructor establishes Valid() initially, and all methods 
maintain it. */

  predicate Valid()
    reads this /* If a function/predicate accesses the fields of an object o, 
    its specification must include reads o. */
  {
    cs == Hash(data) //design decision to maintain the relation between abstract and concrete data
    
  }

 /* A constructor is allowed to assign to the fields of the object being 
 constructed, this, without mentioning this in the modifies clause. */
  constructor ()
    ensures Valid() && data == ""
  {
    data, cs := "", 0;
  }

/* Method Append can be implemented by a loop that processes 
one character of parameter d at a time:  */

  method Append(d: string)
    requires Valid()
    modifies this
    ensures Valid() && data == old(data) + d
{    var i := 0;
    while i != |d|
      invariant 0 <= i <= |d|
      invariant Valid()
      invariant data == old(data) + d[..i]
    {
      cs := (cs + d[i] as int) % 137;
      data := data + [d[i]];
      i := i + 1;
    }
  }

  function method Checksum(): int
    requires Valid()
    reads this
    ensures Checksum() == Hash(data)
    ensures Valid() 
    {   
            cs // cs is a field storing the checksum-so-far.
    }

  
}
// To compile Ctrl+Shift+B
// To compile and run F5
method Main() {
  var m := new ChecksumMachine();
  m.Append("green");
  m.Append("grass");
  var c := m.Checksum();
  print "Checksum is ", c, "\n";
}




/* The checksum will be a simple hash code: add up the integer 
values of the characters in the string and then take the remainder 
after dividing by 137.
*/

function method Hash(s: string): int {
  SumChars(s) % 137
}

function method SumChars(s: string): int 
decreases  s
 {
  if |s| == 0 then 0 else
    var last := |s| - 1;
    SumChars(s[..last]) + s[last] as int   // as converts char to int
}







