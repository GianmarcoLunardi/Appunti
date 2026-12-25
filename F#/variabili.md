# Variabili e funzioni

## Dichiarazione di immutabili

```fsharp
// Sintassi: let nomeVariabile : tipo = valore
let numero : int = 10
let testo : string = "Ciao Gemini"
let piGreco : float = 3.14
```
## Dichiarazione di mutabili

```fsharp
// Variabile tipata mutabile
let mutable contatore : int = 0
contatore <- 1  // Si usa l'operatore <- per l'assegnazione
```

## Tuple, array ecc.
```fsharp
let mioArray = [| "F#"; "C#"; "VB.NET" |]
// 1. Accesso tramite indice
let primoLinguaggio = mioArray.[0]
let secondoLinguaggio = mioArray.[1]
let tupla = (1,2,3)
```

## Funzioni anonime o lamda

```fsharp
fun()->printf
fun x->x+1
fun x y ->x+y
```

## Funzioni con nome

```fsharp
let  somma (a) = a+3
// oppure
let somma = fun a -> a + 3
// dichiarare una funzione che orende due paramentri poi li stampa con l interpolation strin
let scrivi (a:int) (b:int) : string =
    $"{a} e {b}"

```
## Option
restitutisce due valorei o some oppure none 
```fsharp
let divisioneSicura (dividendo: float) (divisore: float) =
    if divisore = 0.0 then
        None // Non possiamo dividere per zero, restituiamo la "scatola vuota"
    else
        Some (dividendo / divisore)
```
## utilizzo della piper line , una sequenza di funzioni , una seguita dall altra
```fsharp
let calcoloComplesso =
    divisioneSicura 100.0 2.0          // Risultato: Some(50.0)
    |> Option.bind (fun x -> divisioneSicura x 0.0) // Prova a dividere per zero
```

in questo laso la piperline restitutisce None in quanto una funzione restituisce None
