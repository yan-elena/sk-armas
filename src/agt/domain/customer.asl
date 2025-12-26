// Agent sample_agent in project main

/* Initial beliefs and rules */

/* Initial goals */

!start.

/* Plans */
+!start
    <-  .wait(2000);
        .print("started producing orders.");
        !new_order(1);
        .

+!new_order(ID)
    <-  .print("new order: n. ", ID);

        .send(gov, tell, order(ID)); //todo: role gov

        .wait(15000);
        !new_order(ID+1);
        .

{ include("$jacamo/templates/common-cartago.asl") }
{ include("$jacamo/templates/common-moise.asl") }

// uncomment the include below to have an agent compliant with its organisation
//{ include("$moise/asl/org-obedient.asl") }
