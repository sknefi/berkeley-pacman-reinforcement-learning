# Berkeley Pacman – Reinforcement Learning

Projekt pre predmet 4IZ435. Vychádza z oficiálneho štartovacieho balíka Berkeley CS 188, Summer 2026.

[Project 3: Reinforcement Learning](https://inst.eecs.berkeley.edu/~cs188/su26/projects/proj3/)

## Prehľad úloh

| Otázka | Úloha | Súbor |
| --- | --- | --- |
| Q1 | Implementovať value iteration pre Gridworld. | `valueIterationAgents.py` |
| Q2–Q3 | Nastaviť parametre tak, aby agent volil požadovanú trasu a správanie. | `analysis.py` |
| Q4 | Implementovať prioritized sweeping (bonus). | `valueIterationAgents.py` |
| Q5–Q6 | Implementovať Q-learning a výber akcií pomocou epsilon-greedy. | `qlearningAgents.py` |
| Q7 | Preskúmať učenie prechodu cez most v Gridworlde. | `analysis.py` |
| Q8 | Otestovať natrénovaného Q-learning agenta v Pacmanovi na mape `smallGrid`. | `qlearningAgents.py` |
| Q9 | Implementovať aproximovaný Q-learning s dodanými príznakmi. | `qlearningAgents.py` |

## Spustenie a testovanie

Príkazy spúšťame z koreňa repozitára `reinforcement/`. Make pri prvom spustení vytvorí virtuálne prostredie. Ak je v `.venv-runtime/` dostupný lokálny Python s Tkinterom, použije ho na vytvorenie `.venv-tk`. Pri bežnom `python3` používa `.venv`.

```sh
make setup       # Pripraví prostredie podľa requirements.txt
make pacman      # Ukážka Pacmana v termináli
make gui         # Pacman v grafickom okne, ovládanie šípkami
make gui-demo    # Automatická hra Pacmana v grafickom okne
make gridworld   # Jedna epizóda v Gridworlde
make q1          # Test prvej otázky
make q2          # Test prechodu cez most
make q3          # Testy piatich stratégií na DiscountGrid
make q4          # Bonusový test prioritized sweeping
make q5          # Test Q-learningu z pozorovaných ťahov
make q6          # Test výberu akcie pomocou epsilon-greedy
make q7          # Test odpovede k učeniu prechodu cez most
make q8          # Tréning a test agenta na mape smallGrid
make q9          # Test aproximovaného Q-learningu
make test        # Celý autograder
```

Grafický režim potrebuje Python s podporou Tkinter. Pri Homebrew Pythone 3.15 ju pridáva `brew install python-tk@3.15`. Inú inštaláciu Pythonu môžeš vybrať napríklad cez `make gui PYTHON=python3.14 VENV=.venv-gui`. [Tkinter v dokumentácii Pythonu](https://docs.python.org/3/library/tkinter.html)

## Odovzdanie a opis zmien

Odovzdáva sa archív so zdrojovými súbormi celého projektu a stručným opisom vykonaných zmien.

- Pripravený štartovací projekt Berkeley, Summer 2026.
- Overené spustenie Gridworldu a autogradera.
- Q1 – doplnená dávková iterácia hodnôt, výpočet skóre akcie a výber najlepšej akcie. Autograder potvrdil 5/5 bodov.
- Q2 – pri diskonte 0,9 a šume 0,0 agent zvolí cestu cez most. Autograder potvrdil 1/1 bod.
- Q3 – nastavené štyri trasy k blízkemu alebo vzdialenému východu a stratégia, pri ktorej agent pokračuje v hre. Autograder potvrdil 6/6 bodov.
- Q4 – doplnená prioritná aktualizácia hodnôt cez predchodcov a prioritný rad. Autograder potvrdil 1 bonusový bod.
- Q5 – doplnené ukladanie a aktualizácia Q-hodnôt po pozorovanom ťahu aj výber akcie s najvyššou Q-hodnotou. Autograder potvrdil 5/5 bodov.
- Q6 – doplnený výber akcie pomocou epsilon-greedy. Agent počas tréningu občas skúsi náhodnú povolenú akciu. Autograder potvrdil 2/2 bodov.
- Q7 – zodpovedaná otázka o spoľahlivosti učenia prechodu cez most za 50 epizód. Autograder potvrdil 1/1 bod.
- Q8 – existujúci Q-learning agent po 2 000 tréningových hrách na mape `smallGrid` vyhral 100 zo 100 testovacích hier. Autograder potvrdil 1/1 bod.
- Q9 – doplnený výpočet Q-hodnôt z vážených príznakov a aktualizácia ich váh. Autograder potvrdil 4/4 bodov. Na `mediumGrid` agent po 50 tréningových hrách vyhral 10 z 10 testovacích hier.
