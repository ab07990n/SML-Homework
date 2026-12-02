(* CS361 SML Homework *)

(* Original slide examples: map and function f *)
fun f(x) = if x = 0 then 1 else 5;

val map_test = map f [1, 2, 4];

(* Original slide examples: BinaryTree datatype *)
datatype 'a BinaryTree = btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

(* Empty tree *)
val empty_tree = btempty;

(* Original slide examples: tree values *)
val t1 = bt(1, btempty, btempty);

val t2 = bt(2,
            bt(3, btempty, btempty),
            bt(4, btempty, btempty));

(* Modification: count the number of nodes in a tree *)
fun countNodes(btempty) = 0
  | countNodes(bt(value, left, right)) =
      1 + countNodes(left) + countNodes(right);

(* Three tests *)
val test1 = countNodes(btempty);
val test2 = countNodes(t1);
val test3 = countNodes(t2);