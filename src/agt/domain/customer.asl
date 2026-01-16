// Agent sample_agent in project main

/* Initial beliefs and rules */

/* Initial goals */

!start.
!sim_time_critical.
!sim_high_load.

/* Plans */
+!start : focusing(_,skorg,_,_,_,_)
    <-  .wait(2000);
        .print("started producing orders.");
        !init_clock;
        !new_order(1);
        .

+!start
   <-   .wait(1000);
        !start.

//start the clock artifact
+!init_clock <-
    setFrequency(1);
    start; //start the clock
.

+!sim_time_critical : time_critical
   <-   -time_critical;
        .broadcast(untell, time_critical);
        .print("stop time critical!");
        !!sim_time_critical.

+!sim_time_critical
   <-   .print("time critical!");
        +time_critical;
        .broadcast(tell, time_critical);
        .random(R);
        .wait(R * 20000);
        !!sim_time_critical.

+!sim_high_load : high_load
   <-   -high_load;
        .broadcast(untell, high_load);
        .print("stop high load!");
        !!sim_high_load.

+!sim_high_load
   <-   .print("high load!");
        +high_load;
        .broadcast(tell, high_load);
        .random(R);
        .wait(R * 20000);
        !!sim_high_load.

+!new_order(ID)
    <-  .print("new order: n. ", ID);

        ?play(Gov, skGovernor, skgroup);
        ?nticks(Time);
        if (time_critical) {
            Deadline = Time + 2000;
            .send(Gov, tell, order(ID, nticks(Deadline)));
        } else {
            Deadline = Time + 5000;
            .send(Gov, tell, order(ID, nticks(Deadline)));
        }

        if (high_load) {
            .wait(1000);
        } else {
            .wait(3000);
        }
        !new_order(ID+1);
        .

+!new_order(ID)
    <-  .print("stop").

{ include("$jacamo/templates/common-cartago.asl") }
{ include("$jacamo/templates/common-moise.asl") }

// uncomment the include below to have an agent compliant with its organisation
//{ include("$moise/asl/org-obedient.asl") }
