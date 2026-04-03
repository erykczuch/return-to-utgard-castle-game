# ADR 004: Moment zapisu gry

## Status
Przyjęty

## Kontekst
Projekt wymaga konkretnego momentu, kiedy wykonać zapis postępu

## Decyzja
Gra zapisuje postęp gracza lokalnie (w kodzie) w momencie wyjścia do menu. 
Zapis do pliku następuje podczas przelogowania na inne konto, 
wylogowania się z obecnego lub podczas całkowitego wyjścia z gry

## Konsekwencje
- nie zapisuje danych do pliku, gdy nie jest to potrzebne,
- zapewnia brak utraty danych podczas zmiany kont lub wyjścia z gry.