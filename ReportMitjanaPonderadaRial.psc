SubProceso LlegirItem(i Por Valor, items Por Referencia, notes Por Referencia, pct Por Referencia)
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
FinSubProceso

SubProceso LlegirDades(n Por Valor, items Por Referencia, notes Por Referencia, pct Por Referencia)
	Definir i Como Entero
	Para i <- 1 Hasta n Hacer
		LlegirItem(i, items, notes, pct)
	FinPara
FinSubProceso

SubProceso LlegirPercentatge(i Por Valor, items Por Referencia, pct Por Referencia)
	Repetir
		Escribir "Nou percentatge per a ", items[i], " (%): "
		Leer pct[i]
	Hasta Que pct[i] > 0 Y pct[i] <= 100
FinSubProceso

SubProceso MostrarPercentatges(n Por Valor, items Por Referencia, pct Por Referencia)
	Definir i Como Entero
	Para i <- 1 Hasta n Hacer
		Escribir i, ". ", items[i], ": ", pct[i], "%"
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
	Definir n, opcio, triat Como Entero
	Definir mitj Como Real
	Definir continuar Como Logico
	
	Escribir "Nom de l´estudiant: "
	Leer nom
	Repetir
		Escribir "Quantes notes té? "
		Leer n
	Hasta Que n > 0
	
	Dimension items[n], notes[n], pct[n]
	Definir items Como Cadena
	Definir notes, pct Como Real
	
	// Primera lectura de totes les dades
	LlegirDades(n, items, notes, pct)
	
	// Si els percentatges no sumen 100, es poden corregir un per un
	continuar <- Abs(SumaPercentatges(n, pct) - 100) > 0.001
	Mientras continuar Hacer
		Escribir ""
		Escribir "Els percentatges sumen ", SumaPercentatges(n, pct), "%. Han de sumar 100%."
		Escribir "Quin percentatge vols canviar?"
		MostrarPercentatges(n, items, pct)
		Repetir
			Escribir "Tria un número (1-", n, "): "
			Leer triat
		Hasta Que triat >= 1 Y triat <= n
		LlegirPercentatge(triat, items, pct)
		
		Escribir ""
		Escribir "Ara els percentatges sumen ", SumaPercentatges(n, pct), "%."
		Escribir "1. Canviar un altre percentatge"
		Escribir "2. Calcular la mitjana"
		Repetir
			Escribir "Tria una opció (1-2): "
			Leer opcio
		Hasta Que opcio = 1 O opcio = 2
		Si opcio = 2 Entonces
			Si Abs(SumaPercentatges(n, pct) - 100) > 0.001 Entonces
				Escribir "No es pot calcular la mitjana: els percentatges han de sumar 100%."
			SiNo
				continuar <- Falso
			FinSi
		FinSi
	FinMientras
	
	mitj <- MitjanaPonderada(n, notes, pct)
	MostrarReport(nom, n, items, notes, pct, mitj)
FinAlgoritmo
