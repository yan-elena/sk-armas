toSanctionCount(0).    // for measuring the bottleneck of the sanctioning enforce capability
bottleneckThreshold(5).

!start.

+!start : focusing(_,skorg,_,_,_,_)
   <- .print("started.");
      makeArtifact(nb1,"ora4mas.nopl.NormativeBoard",[],AId);
      focus(AId);
      debug(inspector_gui(on));
      .print("load norms...");
      load("src/reg/sk-regulative.npl");

      for (play(Ag, Role, Group)) {
          addFact(play(Ag, Role, Group));
          .print("add fact", play(Ag, Role, Group));
      }
    .

+!start
   <-   .wait(1000);
        !start.


+order(Id)
    <-  .print("received order: ", Id);
        addFact(order(Id));
        .print("add fact", order(Id)).


+assembledSk(Id)
    <-  .print("add fact", assembledSk(Id));
        addFact(assembledSk(Id));
        .


+obligation(Ag,Norm,What,Deadline) : .my_name(Ag)
   <-   .print("I am obliged to ",What).


+obligation(Ag,Norm,What,Deadline)
   <-   .print(Ag, " is obliged to ", What);
        .send(Ag, achieve, What, Deadline);
        .



+sanction(Norm,unfulfilled,gov,report(Ag))
   <-   .print("sanctioning.. report unfulfillment of ", Norm);
        ?toSanctionCount(C1);
        -+toSanctionCount(C1+1);
        !!updateReport(Ag);
        .print("sanctioning.. report unfulfillment of ", Norm, " done");
        .

+!updateReport(Ag) : report(unfulfilled, Ag, X)
   <-   .wait(3000);
        -+report(unfulfilled, Ag, X+1);
        ?toSanctionCount(C2);
        -+toSanctionCount(C2-1);
        .

+!updateReport(Ag)
   <-   .wait(3000);
        +report(unfulfilled, Ag, 1);
        .

+toSanctionCount(C) : not bottleneck & bottleneckThreshold(T) & C>=T & .my_name(Me)
    <-  +bottleneck;
        .print("BOTTLENECK!!!");
        .send(rmHandler, tell, bottleneck(enforce, Me));
        .

+toSanctionCount(C) : bottleneck & bottleneckThreshold(T) & C<T
    <-  -bottleneck;
        .print("bottleneck solved!!!");
        .

// Logs for an update of the normative state



+oblUnfulfilled(O) <- .print("Unfulfilled ",O).

+sanction(Norm,Status,Subject,Content)
   <- .print("sanction ", sanction(Norm,Status,Subject,Content)).


{ include("$jacamo/templates/common-cartago.asl") }
{ include("$jacamo/templates/common-moise.asl") }

// uncomment the include below to have an agent compliant with its organisation
//{ include("$moise/asl/org-obedient.asl") }

