% ==========================================
% NB: Input is partially prepared by Gemini
% ==========================================

% ==========================================
% Grand Prix Points & Tiebreaker Constants
% ==========================================

available_nhk_rank(1..12).

% gp_points(Rank, Points).
gp_points(1, 15).
gp_points(2, 13).
gp_points(3, 11).
gp_points(4, 9).
gp_points(5, 7).
gp_points(6, 5).
gp_points(7, 4).
gp_points(8, 3).
gp_points(9..12, 0).

% Number of spots available in the Grand Prix Final
final_spots(6).

% ==========================================
% Skaters Who Have Completed Both Events
% ==========================================

completed_skater(kao_miura, jpn, 1, 2, 28, 54121).
completed_skater(mihhail_selevko, est, 1, 3, 26, 50365).
completed_skater(adam_siao_him_fa, fra, 1, 4, 24, 51478).
completed_skater(kazuki_tomono, jpn, 3, 6, 16, 46060).
completed_skater(minkyu_seo, kor, 3, 7, 15, 49404).
completed_skater(aleksandr_selevko, est, 4, 8, 12, 46066).
completed_skater(stephen_gogolev, can, 4, 8, 12, 44933).
completed_skater(tamir_kuperman, isr, 3, 9, 11, 46094).
completed_skater(sota_yamamoto, jpn, 5, 7, 11, 45558).
completed_skater(kyrylo_marsak, ukr, 5, 7, 11, 44645).
completed_skater(nika_egadze, geo, 5, 8, 10, 47561).
completed_skater(mikhail_shaidorov, kaz, 5, 9, 7, 47004).

% ==========================================
% NHK Trophy Competitors (Event 6)
% ==========================================
% nhk_competitor(Skater, Nation, NumAssignments, PriorRank, PriorPoints, PriorScoreScaled).
% Note: PriorRank = 99 and PriorPoints = 0 indicate no prior event (1-assignment skaters).

nhk_competitor(ilia_malinin, usa, 2, 1, 15, 28431).
nhk_competitor(kevin_aymoz, fra, 2, 1, 15, 25843).
nhk_competitor(vladislav_dikidzhi, ain, 2, 2, 13, 28244).
nhk_competitor(daniel_grassl, ita, 2, 2, 13, 27473).
nhk_competitor(rio_nakata, jpn, 2, 2, 13, 24925).
nhk_competitor(shun_sato, jpn, 2, 4, 9, 27720).
nhk_competitor(jason_brown, usa, 2, 4, 9, 24573).
nhk_competitor(vladimir_samoilov, pol, 2, 6, 5, 25239).
nhk_competitor(lukas_britschgi, sui, 2, 6, 5, 23159).
nhk_competitor(francois_pitot, fra, 2, 7, 4, 22123).
nhk_competitor(petr_gumennik, ain, 1, 99, 0, 0).
nhk_competitor(nozomu_yoshioka, jpn, 1, 99, 0, 0).


% ==========================================
% Full 2026/27 Men's GP Standings Input Data (After 5 of 6 Events)
% Based on https://results.isu.org/events/gp2026/gpsmen.htm dated 21.11.2026 17:19 UTC
% ==========================================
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

standing_entry(adam_siao_him_fa, fra, 24, 1, 51478, 2, 34069, 18178, 17409, 23).
standing_entry(aleksa_rakic, can, 0, 10, 20714, 1, 13822, 13822, 6892, 12).
standing_entry(aleksandr_selevko, est, 12, 4, 46066, 2, 29415, 14966, 16651, 23).
standing_entry(andreas_nordeback, swe, 13, 2, 24094, 1, 15886, 15886, 8208, 12).
standing_entry(arlet_levandi, est, 5, 6, 22837, 1, 14989, 14989, 7848, 12).
standing_entry(daniel_grassl, ita, 13, 2, 27473, 1, 18825, 18825, 8648, 12).
standing_entry(daniel_martynov, usa, 0, 9, 22096, 1, 13679, 13679, 8417, 12).
standing_entry(david_bondar, can, 0, 9, 21461, 1, 13713, 13713, 7748, 12).
standing_entry(donovan_carrillo, mex, 7, 5, 24038, 1, 15389, 15389, 8649, 12).
standing_entry(evgeni_semenenko, ain, 11, 3, 28162, 1, 18190, 18190, 9972, 12).
standing_entry(francois_pitot, fra, 4, 7, 22123, 1, 14177, 14177, 7946, 11).
standing_entry(genrikh_gartung, ger, 3, 8, 42811, 2, 28848, 14903, 13963, 24).
standing_entry(georgii_reshtenko, cze, 4, 7, 42320, 2, 28100, 14051, 14220, 24).
standing_entry(hyungyeom_kim, kor, 0, 11, 19919, 1, 12143, 12143, 7776, 12).
standing_entry(ilia_malinin, usa, 15, 1, 28431, 1, 18757, 18757, 9674, 12).
standing_entry(jacob_sanchez, usa, 3, 8, 41699, 2, 25791, 13297, 15908, 23).
standing_entry(jason_brown, usa, 9, 4, 24573, 1, 16173, 16173, 8400, 12).
standing_entry(jimmy_ma, usa, 5, 6, 22144, 1, 14433, 14433, 7711, 11).
standing_entry(kao_miura, jpn, 28, 1, 54121, 2, 36564, 19035, 17557, 23).
standing_entry(kazuki_tomono, jpn, 16, 3, 46060, 2, 29584, 15830, 16476, 24).
standing_entry(kevin_aymoz, fra, 15, 1, 25843, 1, 16817, 16817, 9026, 12).
standing_entry(kyrylo_marsak, ukr, 11, 5, 44645, 2, 29068, 14795, 15577, 24).
standing_entry(liam_kapeikis, usa, 0, 12, 18901, 1, 11894, 11894, 7007, 12).
standing_entry(lucius_kazanecki, usa, 0, 12, 18411, 1, 12095, 12095, 6316, 12).
standing_entry(lukas_britschgi, sui, 5, 6, 23159, 1, 15071, 15071, 8088, 12).
standing_entry(matias_lindfors, fin, 0, 9, 21567, 1, 13893, 13893, 7674, 12).
standing_entry(mihhail_selevko, est, 26, 1, 50365, 2, 33906, 16998, 16459, 24).
standing_entry(mikhail_shaidorov, kaz, 7, 5, 47004, 2, 29492, 16862, 17512, 23).
standing_entry(minkyu_seo, kor, 15, 3, 49404, 2, 33044, 16937, 16360, 23).
standing_entry(nika_egadze, geo, 10, 5, 47561, 2, 30849, 15894, 16712, 24).
standing_entry(nikolaj_memola, ita, 0, 9, 41585, 2, 28285, 14194, 13300, 23).
standing_entry(rio_nakata, jpn, 13, 2, 24925, 1, 15661, 15661, 9264, 12).
standing_entry(samy_hammi, fra, 0, 11, 19513, 1, 12960, 12960, 6553, 11).
standing_entry(shun_sato, jpn, 9, 4, 27720, 1, 17523, 17523, 10197, 12).
standing_entry(sota_yamamoto, jpn, 11, 5, 45558, 2, 28727, 14722, 16831, 23).
standing_entry(stephen_gogolev, can, 12, 4, 44933, 2, 30572, 16599, 14361, 24).
standing_entry(tamir_kuperman, isr, 11, 3, 46094, 2, 30199, 16542, 15895, 24).
standing_entry(vladimir_samoilov, pol, 5, 6, 25239, 1, 16418, 16418, 8821, 12).
standing_entry(vladislav_dikidzhi, ain, 13, 2, 28244, 1, 18358, 18358, 9886, 12).
standing_entry(wesley_chiu, can, 0, 10, 20094, 1, 12707, 12707, 7387, 12).
standing_entry(yudong_chen, chn, 0, 9, 42996, 2, 26634, 14818, 16362, 24).
standing_entry(zhiming_peng, chn, 0, 10, 22040, 1, 13275, 13275, 8765, 12).
