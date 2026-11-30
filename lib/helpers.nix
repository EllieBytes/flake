{ lib, ... }:

{
  satisfied = lib.all (x: x);

  enumIs = val: cand: cand == val;
  enumInList = val: cand: builtins.elem cand val;
}
