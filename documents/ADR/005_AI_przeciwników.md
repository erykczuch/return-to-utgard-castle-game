# ADR 005: AI przeciwników

## Status
Przyjęty.

## Kontekst
Przeciwnicy potrzebują rozbudowane AI, żeby nie utykali w przeszkodach.

## Decyzja
Jako AI przeciwników wybrany został pathfinding wbudowany w Godot (NavigationAgent2D), 
który odpowiada za wyznaczanie trasy i omijanie przeszkód.

## Ewolucja decyzji
- Wersja 1: proste if‑y.
- Wersja 2: dodano pathfinding.

## Konsekwencje
- przeciwnicy unikają przeszkód,
- przeciwnicy na bieżąco aktualizują lokalizację gracza i idą w jego stronę.