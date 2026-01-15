// Agent sample_agent in project main

/* Initial beliefs and rules */

/* Initial goals */

!start.

/* Plans */
+!start : focusing(_,skorg,_,_,_,_)
    <-  .wait(2000);
        .print("started producing orders.");
        !new_order(1);
        .

+!start
   <-   .wait(1000);
        !start.

+!new_order(ID) : ID<2
    <-  .print("new order: n. ", ID);

        ?play(Gov, skGovernor, skgroup);
        .send(Gov, tell, order(ID));

        .wait(3000);
        !new_order(ID+1);
        .

+!new_order(ID)
    <-  .print("stop").

{ include("$jacamo/templates/common-cartago.asl") }
{ include("$jacamo/templates/common-moise.asl") }

// uncomment the include below to have an agent compliant with its organisation
//{ include("$moise/asl/org-obedient.asl") }
