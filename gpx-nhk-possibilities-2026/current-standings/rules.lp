% standing_entry(
%     Skater, Nation,
%     TotalPoints,
%     BestRank,         % Tiebreaker 1: Highest placement
%     TotalScoreScaled, % Tiebreaker 2: Combined total score * 100
%     EventsSkated,     % Tiebreaker 3: Number of scored events (1 or 2)
%     TotalFSScaled,    % Tiebreaker 4: Combined Free Skate score * 100
%     BestFSScaled,     % Tiebreaker 5: Highest single Free Skate score * 100
%     TotalSPScaled,    % Tiebreaker 6: Combined Short Program score * 100
%     TotalParticipants % Tiebreaker 7: Sum of field sizes across events skated
% ).
%

% define the rule that ranks any 2 skaters against each other

% The only tie breakers that seem to matter is TotalScoreScaled (TSC) and BestRank (BR).
% Note that best rank has to be negated (-BR), but it's the only value where smaller is better.
key(Skater,(TotalPoints, BR, TSC, ES, TFSS, BFSS, TSPS, TP)) :- standing_entry(Skater, _, TotalPoints, -BR, TSC, ES, TFSS, BFSS, TSPS, TP).
beats(S1, S2) :- key(S1, V1), key(S2, V2), V1 > V2.

% define the rule that counts # of skaters ahead of each skater + 1
pi(S, N + 1) :- key(S, _), N = #count { O : beats(O, S) }.


% THESE ARE ONLY USED FOR DEBUGGING:

mismatch(S, R1, R2) :- oracle(S, R1), pi(S, R2), R1 != R2.
missing_beats_oracle(S1, S2) :- oracle_beats(S1, S2), not beats(S1, S2).
extra_beats(S1, S2) :- beats(S1, S2), not oracle_beats(S1, S2).

total_missing(N) :- N = #count { S1, S2: missing_beats_oracle(S1, S2) }.
total_extra(N) :- N = #count { S1, S2: extra_beats(S1, S2) }.
total_mismatch(N) :- N = #count { S, R1, R2: mismatch(S, R1, R2) }.

#show mismatch/3.
#show missing_beats_oracle/2.
#show extra_beats/2.

#show total_mismatch/1.
#show total_missing/1.
#show total_extra/1.
