toSanctionCount(0).    // for measuring the bottleneck of the sanctioning enforce capability

!start.

+!start : formationStatus(ok)
   <-   .print("started.");
        makeArtifact(nb1,"ora4mas.nopl.NormativeBoard",[],AId);
        focus(AId);
        debug(inspector_gui(on));
        .print("load norms...");
        load("src/reg/sk-regulative.npl");
        .

+!start
   <-   .wait(1000);
        !start.


+play(Ag, skHandler, skgroup)[artifact_name(skgroup)]
    <-  if (focusing(_,_,"ora4mas.nopl.NormativeBoard",_,_,_)) {
            addFact(play(Ag, skHandler, skgroup));
            .print("initialize sanction evaluation");
            +sanctionHistory(Ag, 0);
            +evaluatedSanction(Ag, 0);
        }  else {
            .wait(focusing(_,_,"ora4mas.nopl.NormativeBoard",_,_,_));
            addFact(play(Ag, skHandler, skgroup));
            +sanctionHistory(Ag, 0);
            +evaluatedSanction(Ag, 0);
            .print("initialize sanction evaluation ", sanctionHistory(Ag, 0), "  ", evaluatedSanction(Ag, 0));
        }
        .

+play(Ag, Role, Group)[artifact_name(Group)]
    <-  if (focusing(_,_,"ora4mas.nopl.NormativeBoard",_,_,_)) {
            addFact(play(Ag, Role, Group));
        }  else {
            .wait(focusing(_,_,"ora4mas.nopl.NormativeBoard",_,_,_));
            addFact(play(Ag, Role, Group));
        }
        .


+nticks(T) : focusing(_,_,"ora4mas.nopl.NormativeBoard",_,_,_)
    <-  .print("tick: ", T);
        addFact(nticks(T));
        .

+order(Id, D)
    <-  .print("received order: ", Id, "D=", D);
        addFact(order(Id, D));
        .print("add fact", order(Id, D)).


+assembledSk(Id)
    <-  .print("add fact", assembledSk(Id));
        addFact(assembledSk(Id));
        .


+obligation(Ag,Norm,send(Ag, fine),Deadline) : .my_name(Ag)
   <-   .print("I am obliged to ",send(Ag, fine));
        .


+obligation(Ag,Norm,What,Deadline)
   <-   .print(Ag, " is obliged to ", What);
        .send(Ag, achieve, What, Deadline);
        .

+sanction(n1, unfulfilled, Ag, fine(Id))
    <-    ?toSanctionCount(C1);
          ?bottleneckThreshold(T);
          T2 = T / 2;
          .my_name(Me);
          if (C1 >= T2 & managed(enforce)[source(Src)] & Src \== Me) {
               .print("forwarding sanction ", fine(Id), " for: ", Src);
               .send(Src, achieve, enforce(Ag, fine(Id)));
          } else {
              -+toSanctionCount(C1+1);
              .print("start enforce for: ", Ag, " fine id: ", Id);
              !!enforce(Ag, fine(Id));
          }
          .

+!enforce(Ag, fine(Id))
    <-    ?proc(EnfProc, enforce);
          if (.member(evaluate,EnfProc)) {
            .print("evaluate sanction for ", Ag);
            !evaluateSanction(Ag, fine(Id));
          }

          if (.member(execute,EnfProc)) {
            .print("execute sanction for ", Ag);
            !executeSanction(Ag, fine(Id));
          }
         .

+!evaluateSanction(Ag, S)
   <-   .print("start evaluating sanction: ", S);
         ?sanctionHistory(Ag, Count);
        .wait(2000);
        Amount = Count * 10;
        -+evaluatedSanction(Ag, Amount);
        .print("sanction evaluated for Ag: ", Ag, " fine amount: ", Amount);
        .


+!executeSanction(Ag, fine(Id)) : evaluatedSanction(Ag, Amount)
   <-   .print("start executing sanction: ", Fine);
        .wait(2000);
        ?sanctionHistory(Ag, Count);
        -+sanctionHistory(Ag, Count+1);
        ?toSanctionCount(C2);
        -+toSanctionCount(C2-1);
        .send(Ag, tell, fine(Amount));
        .print("sanction executed: ", fine(Amount));
        .

// Plan to adapt the regulation process
+!managed(ProcNew, enforce) : proc(ProcOld, enforce)
    <-   .print("ADAPTING THE ENFORCE PROCESS FROM ", ProcOld, " TO ", ProcNew, "...");
         -+proc(ProcNew, enforce);
         ?play(Ag, rmController, skgroup);
         .send(Ag, tell, proc(ProcNew, enforce));
         .send(Ag, tell, managed(ProcNew, enforce));
         .print("PROCESS ADAPTATION DONE ");
         .

+toSanctionCount(C) : not bottleneck & bottleneckThreshold(T) & C>=T & .my_name(Me)
    <-  +bottleneck;
        .print("BOTTLENECK!!!");
        ?play(Ag, rmController, skgroup);
        .send(Ag, tell, bottleneck);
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

