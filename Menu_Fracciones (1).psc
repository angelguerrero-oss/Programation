Funcion resultat <- calcular_mcd(a, b)
	Definir resultat, residu Como Entero
	a <- Abs(a)
	b <- Abs(b)
	
	Mientras b <> 0 Hacer
		residu <- a MOD b
		a <- b
		b <- residu
	Fin Mientras
	
	resultat <- a
Fin Funcion

SubProceso Simplificar_fraccion(n Por Referencia, d Por Referencia)
	Definir mcd Como Entero
	
	Si d < 0 Entonces
		n <- -n
		d <- -d
	FinSi
	
	mcd <- calcular_mcd(n, d)
	
	Si mcd <> 0 Entonces
		n <- Trunc(n / mcd)
		d <- Trunc(d / mcd)
	FinSi
FinSubProceso

SubProceso Llegir_fraccio(n Por Referencia, d Por Referencia)
	Escribir "Numerador: "
	Leer n
	Escribir "Denominador: "
	Leer d
	
	Mientras d = 0 Hacer
		Escribir "El denominador no puede ser 0. Introduce otro valor: "
		Leer d
	Fin Mientras
	
	Simplificar_fraccion(n, d)
FinSubProceso

SubProceso Escriure_fraccio(n, d)
	Si d = 1 Entonces
		Escribir n
	Sino
		Escribir n, "/", d
	FinSi
FinSubProceso

SubProceso Llegir_format(tipus Por Referencia)
	Escribir "En quin format vols el resultat?"
	Escribir "1. Fraccio"
	Escribir "2. Decimal"
	Leer tipus
	
	Mientras tipus <> 1 Y tipus <> 2 Hacer
		Escribir "Opcio no valida. Tria 1 (fraccio) o 2 (decimal): "
		Leer tipus
	Fin Mientras
FinSubProceso

SubProceso Escriure_resultat(n, d, tipus)
	Definir valor Como Real
	
	Si tipus = 1 Entonces
		Escriure_fraccio(n, d)
	Sino
		valor <- Redon((n / d) * 100) / 100
		Escribir valor
	FinSi
FinSubProceso

SubProceso Sumar_fraccions(n1, d1, n2, d2, n Por Referencia, d Por Referencia)
	n <- n1 * d2 + d1 * n2
	d <- d1 * d2
	Simplificar_fraccion(n, d)
FinSubProceso

SubProceso Restar_fraccions(n1, d1, n2, d2, n Por Referencia, d Por Referencia)
	n <- n1 * d2 - d1 * n2
	d <- d1 * d2
	Simplificar_fraccion(n, d)
FinSubProceso

SubProceso Multiplicar_fraccions(n1, d1, n2, d2, n Por Referencia, d Por Referencia)
	n <- n1 * n2
	d <- d1 * d2
	Simplificar_fraccion(n, d)
FinSubProceso

SubProceso Dividir_fraccions(n1, d1, n2, d2, n Por Referencia, d Por Referencia)
	n <- n1 * d2
	d <- d1 * n2
	Simplificar_fraccion(n, d)
FinSubProceso

Algoritmo Menu_Fracciones
	Definir opcio, tipus, n1, d1, n2, d2, n, d Como Entero
	
	Repetir
		Escribir ""
		Escribir "===== MENU ====="
		Escribir "1. Sumar dues fraccions"
		Escribir "2. Restar dues fraccions"
		Escribir "3. Multiplicar dues fraccions"
		Escribir "4. Dividir dues fraccions"
		Escribir "5. Sortir"
		Escribir "Tria una opcio: "
		Leer opcio
		
		Segun opcio Hacer
			1:
				Escribir "--- Primera fraccio ---"
				Llegir_fraccio(n1, d1)
				Escribir "--- Segona fraccio ---"
				Llegir_fraccio(n2, d2)
				Llegir_format(tipus)
				Sumar_fraccions(n1, d1, n2, d2, n, d)
				Escribir Sin Saltar "Resultat de la suma: "
				Escriure_resultat(n, d, tipus)
			2:
				Escribir "--- Primera fraccio ---"
				Llegir_fraccio(n1, d1)
				Escribir "--- Segona fraccio ---"
				Llegir_fraccio(n2, d2)
				Llegir_format(tipus)
				Restar_fraccions(n1, d1, n2, d2, n, d)
				Escribir Sin Saltar "Resultat de la resta: "
				Escriure_resultat(n, d, tipus)
			3:
				Escribir "--- Primera fraccio ---"
				Llegir_fraccio(n1, d1)
				Escribir "--- Segona fraccio ---"
				Llegir_fraccio(n2, d2)
				Llegir_format(tipus)
				Multiplicar_fraccions(n1, d1, n2, d2, n, d)
				Escribir Sin Saltar "Resultat del producte: "
				Escriure_resultat(n, d, tipus)
			4:
				Escribir "--- Primera fraccio ---"
				Llegir_fraccio(n1, d1)
				Escribir "--- Segona fraccio ---"
				Llegir_fraccio(n2, d2)
				Si n2 = 0 Entonces
					Escribir "No es pot dividir per una fraccio amb numerador 0."
				Sino
					Llegir_format(tipus)
					Dividir_fraccions(n1, d1, n2, d2, n, d)
					Escribir Sin Saltar "Resultat del quocient: "
					Escriure_resultat(n, d, tipus)
				FinSi
			5:
				Escribir "Adeu!"
			De Otro Modo:
				Escribir "Opcio no valida."
		FinSegun
	Hasta Que opcio = 5
FinAlgoritmo