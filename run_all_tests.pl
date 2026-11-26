:- initialization(main, main).

run_test(Label, Goal) :-
    format("~n--- ~w ---~n", [Label]),
    ( call(Goal) -> true ; format("FAILED or no solution~n") ).

main :-
    %% ===== PRACTICAL 1: Family Tree =====
    format("~n========== PRACTICAL 1: Family Tree ==========~n"),
    consult('practical_01_family_tree.pl'),
    run_test("father(X, bob)", (father(X1, bob), format("father(~w, bob)~n", [X1]))),
    run_test("mother(X, bob)", (mother(X2, bob), format("mother(~w, bob)~n", [X2]))),
    run_test("grandparent(X, john)", (grandparent(X3, john), format("grandparent(~w, john)~n", [X3]), fail ; true)),
    run_test("sibling(bob, liz)", (sibling(bob, liz) -> write("true") ; write("false"))),
    run_test("uncle(bob, peter)", (uncle(bob, peter) -> write("true") ; write("false"))),

    %% ===== PRACTICAL 2: Concatenation =====
    format("~n========== PRACTICAL 2: Concatenation ==========~n"),
    consult('practical_02_concatenation.pl'),
    run_test("conc([1,2],[3,4],R)", (conc([1,2],[3,4],R2), format("R = ~w~n",[R2]))),
    run_test("conc([],[a,b],R)", (conc([],[a,b],R2b), format("R = ~w~n",[R2b]))),
    run_test("conc([x,y],[z],R)", (conc([x,y],[z],R2c), format("R = ~w~n",[R2c]))),

    %% ===== PRACTICAL 3: Reverse =====
    format("~n========== PRACTICAL 3: Reverse ==========~n"),
    consult('practical_03_reverse.pl'),
    run_test("reverse_list([1,2,3,4],R)", (reverse_list([1,2,3,4],R3), format("R = ~w~n",[R3]))),
    run_test("reverse_list([],R)", (reverse_list([],R3b), format("R = ~w~n",[R3b]))),
    run_test("reverse_list([a],R)", (reverse_list([a],R3c), format("R = ~w~n",[R3c]))),

    %% ===== PRACTICAL 4: Sum =====
    format("~n========== PRACTICAL 4: Sum of Two Numbers ==========~n"),
    consult('practical_04_sum.pl'),
    run_test("add(3,5,S)", (add(3,5,S4), format("S = ~w~n",[S4]))),
    run_test("add(-4,10,S)", (add(-4,10,S4b), format("S = ~w~n",[S4b]))),
    run_test("add(2.5,3.5,S)", (add(2.5,3.5,S4c), format("S = ~w~n",[S4c]))),

    %% ===== PRACTICAL 5: Maximum of Two =====
    format("~n========== PRACTICAL 5: Max of Two ==========~n"),
    consult('practical_05_maximum.pl'),
    run_test("max(10,20,M)", (max(10,20,M5), format("M = ~w~n",[M5]))),
    run_test("max(50,30,M)", (max(50,30,M5b), format("M = ~w~n",[M5b]))),
    run_test("max(7,7,M)", (max(7,7,M5c), format("M = ~w~n",[M5c]))),

    %% ===== PRACTICAL 6: Factorial =====
    format("~n========== PRACTICAL 6: Factorial ==========~n"),
    consult('practical_06_factorial.pl'),
    run_test("factorial(0,F)", (factorial(0,F6), format("F = ~w~n",[F6]))),
    run_test("factorial(5,F)", (factorial(5,F6b), format("F = ~w~n",[F6b]))),
    run_test("factorial(10,F)", (factorial(10,F6c), format("F = ~w~n",[F6c]))),

    %% ===== PRACTICAL 7: Fibonacci =====
    format("~n========== PRACTICAL 7: Fibonacci ==========~n"),
    consult('practical_07_fibonacci.pl'),
    run_test("generate_fib(0,T)", (generate_fib(0,T7), format("T = ~w~n",[T7]))),
    run_test("generate_fib(1,T)", (generate_fib(1,T7b), format("T = ~w~n",[T7b]))),
    run_test("generate_fib(7,T)", (generate_fib(7,T7c), format("T = ~w~n",[T7c]))),

    %% ===== PRACTICAL 8: Power =====
    format("~n========== PRACTICAL 8: Power ==========~n"),
    consult('practical_08_power.pl'),
    run_test("power(2,0,A)", (power(2,0,A8), format("A = ~w~n",[A8]))),
    run_test("power(2,10,A)", (power(2,10,A8b), format("A = ~w~n",[A8b]))),
    run_test("power(3,4,A)", (power(3,4,A8c), format("A = ~w~n",[A8c]))),

    %% ===== PRACTICAL 9: Multiplication =====
    format("~n========== PRACTICAL 9: Multiplication ==========~n"),
    consult('practical_09_multiplication.pl'),
    run_test("multi(4,5,R)", (multi(4,5,R9), format("R = ~w~n",[R9]))),
    run_test("multi(0,7,R)", (multi(0,7,R9b), format("R = ~w~n",[R9b]))),
    run_test("multi(6,1,R)", (multi(6,1,R9c), format("R = ~w~n",[R9c]))),

    %% ===== PRACTICAL 10: Membership =====
    format("~n========== PRACTICAL 10: List Membership ==========~n"),
    consult('practical_10_membership.pl'),
    run_test("memb(3,[1,2,3,4])", (memb(3,[1,2,3,4]) -> write("true") ; write("false"))),
    run_test("memb(5,[1,2,3,4])", (memb(5,[1,2,3,4]) -> write("true") ; write("false"))),
    run_test("memb(a,[a,b,c])", (memb(a,[a,b,c]) -> write("true") ; write("false"))),

    %% ===== PRACTICAL 11: Sum of List =====
    format("~n========== PRACTICAL 11: Sum of List ==========~n"),
    consult('practical_11_sum_list.pl'),
    run_test("sumlist([1,2,3,4,5],S)", (sumlist([1,2,3,4,5],S11), format("S = ~w~n",[S11]))),
    run_test("sumlist([],S)", (sumlist([],S11b), format("S = ~w~n",[S11b]))),
    run_test("sumlist([10,-3,7],S)", (sumlist([10,-3,7],S11c), format("S = ~w~n",[S11c]))),

    %% ===== PRACTICAL 12: Even/Odd Length =====
    format("~n========== PRACTICAL 12: Even/Odd Length ==========~n"),
    consult('practical_12_list_length.pl'),
    run_test("evenlength([1,2,3,4])", (evenlength([1,2,3,4]) -> write("true") ; write("false"))),
    run_test("evenlength([])", (evenlength([]) -> write("true") ; write("false"))),
    run_test("oddlength([1,2,3])", (oddlength([1,2,3]) -> write("true") ; write("false"))),
    run_test("oddlength([a])", (oddlength([a]) -> write("true") ; write("false"))),

    %% ===== PRACTICAL 13: Max of List =====
    format("~n========== PRACTICAL 13: Max of List ==========~n"),
    consult('practical_13_maximum_list.pl'),
    run_test("maxlist([3,1,4,1,5,9,2,6],M)", (maxlist([3,1,4,1,5,9,2,6],M13), format("M = ~w~n",[M13]))),
    run_test("maxlist([7],M)", (maxlist([7],M13b), format("M = ~w~n",[M13b]))),
    run_test("maxlist([-5,-1,-8],M)", (maxlist([-5,-1,-8],M13c), format("M = ~w~n",[M13c]))),

    %% ===== PRACTICAL 14: Insertion =====
    format("~n========== PRACTICAL 14: Insertion ==========~n"),
    consult('practical_14_insertion.pl'),
    run_test("insert(9,1,[1,2,3,4],R)", (insert(9,1,[1,2,3,4],R14), format("R = ~w~n",[R14]))),
    run_test("insert(9,2,[1,2,3,4],R)", (insert(9,2,[1,2,3,4],R14b), format("R = ~w~n",[R14b]))),
    run_test("insert(9,5,[1,2,3,4],R)", (insert(9,5,[1,2,3,4],R14c), format("R = ~w~n",[R14c]))),

    %% ===== PRACTICAL 15: Deletion =====
    format("~n========== PRACTICAL 15: Deletion ==========~n"),
    consult('practical_15_deletion.pl'),
    run_test("delete_at(1,[10,20,30,40],R)", (delete_at(1,[10,20,30,40],R15), format("R = ~w~n",[R15]))),
    run_test("delete_at(2,[10,20,30,40],R)", (delete_at(2,[10,20,30,40],R15b), format("R = ~w~n",[R15b]))),
    run_test("delete_at(4,[10,20,30,40],R)", (delete_at(4,[10,20,30,40],R15c), format("R = ~w~n",[R15c]))),

    format("~n========== ALL TESTS COMPLETE ==========~n"),
    halt.

