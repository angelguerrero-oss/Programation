SubProceso LlegirDades(n Por Valor, items Por Referencia, notes Por Referencia, pct Por Referencia)
	Definir i Como Entero
	Para i <- 1 Hasta n Hacer
		Escribir "--- Nota ", i, " ---"
	Escribir "Nom de l`ítem (Examen, Pràctica...): "
		Leer items[i]
		Repetir
			Escribir "Nota (0-10): "
			Leer notes[i]
		Hasta Que notes[i] >= 0 Y notes[i] <= 10
		Repetir
			Escribir "Percentatge (%): "
			Leer pct[i]
		Hasta Que pct[i] > 0 Y pct[i] <= 100
	FinPara
FinSubProceso

Funcion total <- SumaPercentatges(n Por Valor, pct Por Referencia)
	Definir total, i Como Real
	total <- 0
	Para i <- 1 Hasta n Hacer
		total <- total + pct[i]
	FinPara
FinFuncion

Funcion mitj <- MitjanaPonderada(n Por Valor, notes Por Referencia, pct Por Referencia)
	Definir mitj, i Como Real
	mitj <- 0
	Para i <- 1 Hasta n Hacer
		mitj <- mitj + notes[i] * pct[i] / 100
	FinPara
FinFuncion

SubProceso MostrarReport(nom Por Valor, n Por Valor, items Por Referencia, notes Por Referencia, pct Por Referencia, mitj Por Valor)
	Definir i Como Entero
	Escribir "=============================="
	Escribir "Estudiant: ", nom
	Para i <- 1 Hasta n Hacer
		Escribir items[i], ": ", notes[i], " (", pct[i], "%)"
	FinPara
	Escribir "Mitjana final: ", Redon(mitj * 100) / 100
	Si mitj >= 5 Entonces
		Escribir "Estat: APROVAT"
	SiNo
		Escribir "Estat: SUSPÈS"
	FinSi
	Escribir "=============================="
FinSubProceso

Algoritmo ReportMitjanaPonderada
	Definir nom Como Cadena
	Definir n Como Entero
	Definir mitj Como Real
	
Escribir "Nom de l´estudiant: "
	Leer nom
	Repetir
		Escribir "Quantes notes té? "
		Leer n
	Hasta Que n > 0
	
	Dimension items[n], notes[n], pct[n]
	Definir items Como Cadena
	Definir notes, pct Como Real
	
	Repetir
		LlegirDades(n, items, notes, pct)
		Si SumaPercentatges(n, pct) <> 100 Entonces
			Escribir "Els percentatges sumen ", SumaPercentatges(n, pct), "%. Han de sumar 100%. Torna-ho a introduir."
		FinSi
	Hasta Que SumaPercentatges(n, pct) = 100
	
	mitj <- MitjanaPonderada(n, notes, pct)
	MostrarReport(nom, n, items, notes, pct, mitj)
FinAlgoritmo

