extends Node2D

# ############################################################
# Klasa wirnika
class Wirnik:
	var tablica: Array

	func _init(wartosci: Array):
		tablica = wartosci.duplicate()

	func pobierz(indeks: int) -> String:
		var zapetlony = indeks % tablica.size()
		if zapetlony < 0:
			zapetlony += tablica.size()
		return tablica[zapetlony]

# ############################################################
# Alfabet
var alfab := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
var alfab_m := "abcdefghijklmnopqrstuvwxyz"

# ############################################################
# Wirniki DUŻE
var tab_I =     ["E","K","M","F","L","G","D","Q","V","Z","N","T","O","W","Y","H","X","U","S","P","A","I","B","R","C","J"]
var tab_II =    ["A","J","D","K","S","I","R","U","X","B","L","H","W","T","M","C","Q","G","Z","N","P","Y","F","V","O","E"]
var tab_III =   ["B","D","F","H","J","L","C","P","R","T","X","V","Z","N","Y","E","I","W","G","A","K","M","U","S","Q","O"]
var tab_gamma = ["F","S","O","K","A","N","U","E","R","H","M","B","T","I","Y","C","W","L","Q","P","Z","X","V","G","J","D"]
var tab_B =     ["E","N","K","Q","A","U","Y","W","J","I","C","O","P","B","L","M","D","X","Z","V","F","T","H","R","G","S"]

var rot1 = Wirnik.new(tab_I)
var rot2 = Wirnik.new(tab_II)
var rot3 = Wirnik.new(tab_III)
var rot4 = Wirnik.new(tab_gamma)
var UKW  = Wirnik.new(tab_B)

# ############################################################
# Wirniki małe
var tab_I_m =     ["e","k","m","f","l","g","d","q","v","z","n","t","o","w","y","h","x","u","s","p","a","i","b","r","c","j"]
var tab_II_m =    ["a","j","d","k","s","i","r","u","x","b","l","h","w","t","m","c","q","g","z","n","p","y","f","v","o","e"]
var tab_III_m =   ["b","d","f","h","j","l","c","p","r","t","x","v","z","n","y","e","i","w","g","a","k","m","u","s","q","o"]
var tab_gamma_m = ["f","s","o","k","a","n","u","e","r","h","m","b","t","i","y","c","w","l","q","p","z","x","v","g","j","d"]
var tab_B_m =     ["e","n","k","q","a","u","y","w","j","i","c","o","p","b","l","m","d","x","z","v","f","t","h","r","g","s"]

var rot1_m = Wirnik.new(tab_I_m)
var rot2_m = Wirnik.new(tab_II_m)
var rot3_m = Wirnik.new(tab_III_m)
var rot4_m = Wirnik.new(tab_gamma_m)
var UKW_m  = Wirnik.new(tab_B_m)

# ############################################################
# Przód
func przod(op: String, lis: Wirnik, alf: String, wir: int) -> String:
	var n = op.unicode_at(0)
	var m = alf.unicode_at(0)
	return lis.pobierz(n - m + wir)

# Tył
func tyl(op: String, lis: Wirnik, alf: String, wir: int) -> String:
	var zap := 0
	for i in range(26):
		if op == lis.pobierz(i + wir):
			zap = i
			break
	return alf[zap]

# ############################################################
# Enigma
func enigma(text: String, klucz: String) -> String:
	var wynik := ""

	var wir1 = abs("A".unicode_at(0) - klucz.unicode_at(0))
	var wir2 = abs("A".unicode_at(0) - klucz.unicode_at(1))
	var wir3 = abs("A".unicode_at(0) - klucz.unicode_at(2))
	var wir4 = abs("A".unicode_at(0) - klucz.unicode_at(3))

	for i in text.length():
		wir4 += 1
		var znak := text[i]
		var lit := String(znak)

		if znak >= "a" and znak <= "z":
			lit = przod(lit, rot1_m, alfab_m, wir4)
			lit = przod(lit, rot2_m, alfab_m, wir3)
			lit = przod(lit, rot3_m, alfab_m, wir2)
			lit = przod(lit, rot4_m, alfab_m, wir1)
			lit = tyl(lit, UKW_m, alfab_m, 0)
			lit = tyl(lit, rot4_m, alfab_m, wir1)
			lit = tyl(lit, rot3_m, alfab_m, wir2)
			lit = tyl(lit, rot2_m, alfab_m, wir3)
			lit = tyl(lit, rot1_m, alfab_m, wir4)
			wynik += lit

		elif znak >= "A" and znak <= "Z":
			lit = przod(lit, rot1, alfab, wir4)
			lit = przod(lit, rot2, alfab, wir3)
			lit = przod(lit, rot3, alfab, wir2)
			lit = przod(lit, rot4, alfab, wir1)
			lit = tyl(lit, UKW, alfab, 0)
			lit = tyl(lit, rot4, alfab, wir1)
			lit = tyl(lit, rot3, alfab, wir2)
			lit = tyl(lit, rot2, alfab, wir3)
			lit = tyl(lit, rot1, alfab, wir4)
			wynik += lit

		else:
			wynik += lit

	return wynik
