I started this little script, my first in Clingo that's not an exercise, to find out which NHK Trophy placement scenarios would result in Adam Siao Him Fa not making it into the Grand Prix Finals.

One interesting observation is that all the scenarios where Adam Siao Him Fa doesn't end up in the finals have Ilia Malinin and Kevin Aymoz getting bronze or pewter.

Anyway, as of today, the day after the competition, we see that Ilia got 1st, Kevin got 2nd, and so, Adam is 5th in the rankings and is going to the Grand Prix finals in China.
Good luck, Adam!

Run this with --project, to collapse all the cases where non-shown atoms are different but shown atoms are the same.

To reduce the number of useless outputs, I'm only looking at the top 4 finishes at NHK.

The output I got:

```
clingo version 5.8.3
Reading from ...sp/gpx-nhk-possibilities-2026/rules.lp ...
Solving...
Answer: 1 (Time: 0.067s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(vladislav_dikidzhi,1) nhk_podium_or_4th(daniel_grassl,2)
Answer: 2 (Time: 0.068s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(vladislav_dikidzhi,1) nhk_podium_or_4th(daniel_grassl,2)
Answer: 3 (Time: 0.070s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(vladislav_dikidzhi,1) nhk_podium_or_4th(rio_nakata,2)
Answer: 4 (Time: 0.070s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(vladislav_dikidzhi,1) nhk_podium_or_4th(rio_nakata,2)
Answer: 5 (Time: 0.073s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(vladislav_dikidzhi,2) nhk_podium_or_4th(shun_sato,1)
Answer: 6 (Time: 0.074s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(vladislav_dikidzhi,2) nhk_podium_or_4th(rio_nakata,1)
Answer: 7 (Time: 0.075s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(vladislav_dikidzhi,2) nhk_podium_or_4th(jason_brown,1)
Answer: 8 (Time: 0.076s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(daniel_grassl,2) nhk_podium_or_4th(jason_brown,1)
Answer: 9 (Time: 0.077s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(daniel_grassl,2) nhk_podium_or_4th(rio_nakata,1)
Answer: 10 (Time: 0.077s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(daniel_grassl,2) nhk_podium_or_4th(shun_sato,1)
Answer: 11 (Time: 0.078s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(vladislav_dikidzhi,2) nhk_podium_or_4th(daniel_grassl,1)
Answer: 12 (Time: 0.082s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(vladislav_dikidzhi,2) nhk_podium_or_4th(jason_brown,1)
Answer: 13 (Time: 0.083s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(vladislav_dikidzhi,2) nhk_podium_or_4th(shun_sato,1)
Answer: 14 (Time: 0.084s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(vladislav_dikidzhi,2) nhk_podium_or_4th(rio_nakata,1)
Answer: 15 (Time: 0.085s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(daniel_grassl,2) nhk_podium_or_4th(shun_sato,1)
Answer: 16 (Time: 0.086s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(daniel_grassl,2) nhk_podium_or_4th(rio_nakata,1)
Answer: 17 (Time: 0.087s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(daniel_grassl,2) nhk_podium_or_4th(jason_brown,1)
Answer: 18 (Time: 0.087s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(vladislav_dikidzhi,2) nhk_podium_or_4th(daniel_grassl,1)
Answer: 19 (Time: 0.096s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(rio_nakata,2) nhk_podium_or_4th(shun_sato,1)
Answer: 20 (Time: 0.097s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(rio_nakata,2) nhk_podium_or_4th(jason_brown,1)
Answer: 21 (Time: 0.097s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(rio_nakata,2) nhk_podium_or_4th(jason_brown,1)
Answer: 22 (Time: 0.098s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(rio_nakata,2) nhk_podium_or_4th(shun_sato,1)
Answer: 23 (Time: 0.101s)
nhk_podium_or_4th(ilia_malinin,4) nhk_podium_or_4th(kevin_aymoz,3) nhk_podium_or_4th(daniel_grassl,1) nhk_podium_or_4th(rio_nakata,2)
Answer: 24 (Time: 0.103s)
nhk_podium_or_4th(ilia_malinin,3) nhk_podium_or_4th(kevin_aymoz,4) nhk_podium_or_4th(daniel_grassl,1) nhk_podium_or_4th(rio_nakata,2)
SATISFIABLE

Models       : 24
Calls        : 1
Time         : 0.103s (Solving: 0.04s 1st Model: 0.01s Unsat: 0.00s)
CPU Time     : 0.101s
```
