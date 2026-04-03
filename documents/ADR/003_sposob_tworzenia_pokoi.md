# ADR 003: Sposób tworzenia poszczególnych pokoi

## Status
Przyjęty

## Kontekst
Projekt wymaga łatwego i szybkiego sposobu na tworzenie wcześniej przygotowanych pokoi, które będą się od siebie różniły

## Decyzja
Ułożenia pokoi zostały zapisane w plikach .txt, osobno dla ułożenia tilesów, przeciwników i itemów. 
Gra wczytuje je podczas przechodzenia z jednego pokoju do drugiego.

## Konsekwencje
- łatwa organizacja poszczególnych elementów pokoi,
- szybkie i łatwe tworzenie nowych pokoi,
- możliwość modyfikowania pokoi bez edycji kodu gry.