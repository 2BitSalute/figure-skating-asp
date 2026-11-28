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

% Helpful selector rules.
competed_in_events(S, N) :- standing_entry(S, _, _, _, _, N, _, _, _, _).
total_score_scaled(S, N) :- standing_entry(S, _, _, _, N, _, _, _, _, _).

% define the rule that ranks any 2 skaters against each other

% The only tie breakers that seem to matter is TotalScoreScaled (TSC) and BestRank (BR).
% Note that best rank has to be negated (-BR), but it's the only value where smaller is better.
key(Skater,(TotalPoints, BR, TSC, ES, TFSS, BFSS, TSPS, TP)) :- standing_entry(Skater, _, TotalPoints, -BR, TSC, ES, TFSS, BFSS, TSPS, TP).
beats(S1, S2) :- key(S1, V1), key(S2, V2), V1 > V2.

% define the rule that counts # of skaters ahead of each skater + 1
pi(S, N + 1) :- key(S, _), N = #count { O : beats(O, S) }.

% ==========================================
% NHK Trophy Competitors (Event 6)
% ==========================================
% nhk_competitor(Skater, Nation, NumAssignments, PriorRank, PriorPoints, PriorScoreScaled).
% Note: PriorRank = 99 and PriorPoints = 0 indicate no prior event (1-assignment skaters).

total_nhk_competitors(N) :- N = #count { S : nhk_competitor(S, _, _, _, _, _) }.
total_available_nhk_ranks(N) :- N = #count { R: available_nhk_rank(R) }.

1 { nhk_rank(S, R) : available_nhk_rank(R) } 1 :- nhk_competitor(S, _, _, _, _, _).
:- available_nhk_rank(R), #count { S : nhk_rank(S,R) } != 1.

% Sanity check...
total_nhk_ranks(N) :- N = #count { S,R : nhk_rank(S, R) }.

% NHK points based on assigned rank
nhk_points(S, P) :- nhk_rank(S, R), gp_points(R, P).

% Final GP points table (don't forget to negate best rank later in the "beats" calculation.

% NHK competitors who have prior standing entry:
hypo_entry(Skater, P + TotalPoints, BR) :-
    nhk_points(Skater, P),
    nhk_rank(Skater, NhkRank),
    standing_entry(Skater, _, TotalPoints, BR, _, ES, _, _, _, _),
    ES > 0,
    BR < NhkRank.

hypo_entry(Skater, P + TotalPoints, NhkRank) :-
    nhk_points(Skater, P),
    nhk_rank(Skater, NhkRank),
    standing_entry(Skater, _, TotalPoints, BR, _, ES, _, _, _, _),
    ES == 1,
    BR >= NhkRank.

% Non-NHK skaters
hypo_entry(Skater, TotalPoints, BR) :-
    standing_entry(Skater, _, TotalPoints, BR, _, ES, _, _, _, _),
    ES == 2.

total_hypo_entries(N) :- N = #count { S : hypo_entry(S, _, _) }.

% standing_entry(
%     Skater, Nation,
%     TotalPoints,
%     BestRank,         % Tiebreaker 1: Highest placement
%     TotalScoreScaled, % Tiebreaker 2: Combined total score * 100
%     EventsSkated,     % Tiebreaker 3: Number of scored events (1 or 2)

final_key(Skater,(TotalPoints, BR)) :- hypo_entry(Skater, TotalPoints, -BR).
final_beats(S1, S2) :- final_key(S1, V1), final_key(S2, V2), V1 > V2.

need_tiebreaker(S1, S2) :-
    hypo_entry(S1, TotalPoints1, BR1),
    hypo_entry(S2, TotalPoints2, BR2),
    S1 != S2,
    TotalPoints1 == TotalPoints2,
    BR1 == BR2.

% Easiest case: the already-completed skaters.
final_beats(S1, S2) :-
    need_tiebreaker(S1, S2),
    standing_entry(S1, _, _, _, TSS1, 2, _, _, _, _),
    standing_entry(S2, _, _, _, TSS2, 2, _, _, _, _),
    TSS1 > TSS2.

% Next case: one of the skaters skated at NHK.

threshold(S1, S2, T) :-
    need_tiebreaker(S1, S2),
    standing_entry(S1, _, _, _, PSS1, 1, _, _, _, _),
    standing_entry(S2,_ ,_ ,_ , TSS2, 2, _, _, _, _),
    T = TSS2 - PSS1.

% Choose whether a threshold is exceeded.
{ exceeds_nhk_score(S, T) } :- threshold(S,_,T), T > 0.

final_beats(S1,S2) :- threshold(S1, S2, T), T <= 0.
final_beats(S1,S2) :- threshold(S1, S2, T), T > 0, exceeds_nhk_score(S1, T).
final_beats(S2,S1) :- threshold(S1, S2, T), T > 0, not exceeds_nhk_score(S1, T).

% One skater is
final_beats(S1, S2) :-
    need_tiebreaker(S1, S2),
    competed_in_events(S1, 1),
    competed_in_events(S2, 2),
    total_score_scaled(S1, PSS1),
    total_score_scaled(S2, TSS2),
    PSS1 > TSS2.

% Both skaters competed at NHK (ES1 == 1, ES2 == 1)
beats_rank_at_nhk(S1, S2, PSS1, PSS2) :-
    need_tiebreaker(S1, S2),
    competed_in_events(S1, 1),
    competed_in_events(S2, 1),
    total_score_scaled(S1, PSS1),
    total_score_scaled(S2, PSS2),
    nhk_rank(S1, R1),
    nhk_rank(S2, R2),
    R1 < R2.

% Higher NHK finisher also had >= Event 1 score means a guaranteed win
final_beats(S1, S2) :-
    beats_rank_at_nhk(S1, S2, PSS1, PSS2),
    PSS1 >= PSS2.

nhk_rank_up_prior_score_down(S1, S2) :-
    beats_rank_at_nhk(S1, S2, PSS1, PSS2),
    PSS1 < PSS2.

% Higher NHK finisher that has a lower Event 1 score; either can win, so choose one
{ beats_score_at_nhk(S1, S2) } :- nhk_rank_up_prior_score_down(S1, S2).

final_beats(S1, S2) :- beats_score_at_nhk(S1, S2).
final_beats(S2, S1) :- not beats_score_at_nhk(S1, S2), nhk_rank_up_prior_score_down(S1, S2).

% SANITY CHECKS
:- final_beats(S1, S2), final_beats(S2, S1).
:- final_beats(S1, S2), final_beats(S2, S3), final_beats(S3, S1).

% Ensure we don't have any more ties
ties_left(S1, S2) :-
    hypo_entry(S1, _, _),
    hypo_entry(S2, _, _),
    S1 != S2,
    not final_beats(S1, S2),
    not final_beats(S2, S1).

:- ties_left(_, _).

% FINALLY
% define the rule that counts # of skaters ahead of each skater + 1
final_pi(S, N + 1) :- hypo_entry(S, _, _), N = #count { O : final_beats(O, S) }.

in_finals(S, N) :- final_pi(S, N), N <=6.

nhk_podium_or_4th(S, R) :- nhk_rank(S, R), R <= 4.

% And Adam is in the finals
adam_in_finals(N) :- in_finals(adam_siao_him_fa, N).

% Basically, if Ilia Malinin wins NHK, there are no chances of Adam missing the finals.
% Comment out to see UNSATISFIABLE for the case where Ilia gets worse than 1st place.
% :- nhk_rank(ilia_malinin, N), N > 1.

% And Adam misses the finals. Comment out to find when he doesn't make the finals.
:- adam_in_finals(_).

% #show total_nhk_competitors/1.
% #show total_available_nhk_ranks/1.
% #show total_nhk_ranks/1.
% #show total_hypo_entries/1.

% #show nhk_rank/2.
% #show nhk_points/2.
% #show hypo_entry/3.
% #show exceeds_nhk_score/2.
% #show need_tiebreaker/2.
% #show final_pi/2.
% #show in_finals/2.
#show adam_in_finals/1.
#show nhk_podium_or_4th/2.
