// Agent sample_agent in project main

/* Initial beliefs and rules */

/* Initial goals */

!start.

/* Plans */

/*
+!start :  focusing(RegArt,_,"ora4mas.nopl.NormativeBoard",_,skorg,_)
    <-  .print("I have access to the regulation in the normative board artifact");
        +accessed(REG, RegArt);
        .

 +!start
     <-  .wait(focusing(RegArt,_,"ora4mas.nopl.NormativeBoard",_,skorg,_));
         !start.



//domain goals
+!trunkInstalled[scheme(S)]
    <-  .random(X);
        T = X*10000;
        .print("wait ", T);
        .wait(T);
        installTrunk;
        .print("installed ");
        .

+!wheelAssembled[scheme(S)]
    <-  assemblyWheel;
        .

+!trunkTorqued[scheme(S)]
    <-  torqueTrunk;
        .
*/

+!assemblySk(Id)
    <-  .print("assemblySk id: ", Id);
        ?play(Ag, wkHandler, skgroup);
        .send(Ag, achieve, assemblySk);
        .


+!managed(REG,enforce)
    <-  .print("I hold the enforce capability");
        +cap(enforce);
        .send(arcHandler, tell, managed(REG,enforce)).

+!realized(enforce)
    <-  .print("I realized the enforce capability");
        .send(arcHandler, tell, realized(enforce)).

// plans to handle obligations
// obligation to commit to a mission
+obligation(Ag,Norm,committed(Ag,Mission,Scheme),Deadline)[artifact_id(ArtId),workspace(_,W)]
    : .my_name(Ag)
   <- .print("I am obliged to commit to ",Mission," on ",Scheme,"... doing so");
      commitMission(Mission)[artifact_name(Scheme), wid(W)]  //unfulfillment
      .

// obligation to achieve a goal
+obligation(Ag,Norm,What,Deadline)[artifact_id(ArtId),norm(_,Un)]
    : .my_name(Ag) & (satisfied(Scheme,Goal)=What | done(Scheme,Goal,Ag)=What)
   <- .member(["M",Mission],Un);
      .print(" ---> working to achieve ",Goal," in scheme ",Scheme," mission ",Mission);
      !fulfill_obligation(Scheme,Goal,ArtId,Mission);
      .print(" <--- done");
   .

+!fulfill_obligation(Scheme,Goal,ArtId,Mission)
  <- !Goal[scheme(Scheme)];
     goalAchieved(Goal)[artifact_id(ArtId)].

+obligation(Ag,Norm,What,DeadLine) : .my_name(Ag)
    <- .print("I'm obliged to ", What);
        !What;
        .

// an unknown type of obligation was received
-!obligation(Ag,Norm,What,DeadLine)
   : .my_name(Ag)
   <- .print("I am obliged to ",What,", but I don't know what to do!").

// drop intentions for obligations that are not active anymore
-obligation(Ag,_,What,_)
   :  .my_name(Ag) & (satisfied(Scheme,Goal)=What | done(Scheme,Goal,Ag)=What) &
      .intend(Goal)
   <- .print("I am not obliged to achieve ",Goal," for scheme ",Scheme," anymore, dropping the intention.");
      .drop_intention(Goal[scheme(Scheme)]).


{ include("$jacamo/templates/common-cartago.asl") }
{ include("$jacamo/templates/common-moise.asl") }

// uncomment the include below to have an agent compliant with its organisation
//{ include("$moise/asl/org-obedient.asl") }