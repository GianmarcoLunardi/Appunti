## Funzioni
sintassi di una funzione 

```fsharp
// dichiarazione di una funzione raddoppia con un parametro di input
let raddoppia (x:int) : int = x * 2
// per i parametri del dominio , il compilatore riconosce il tipo di dato e non inporta dichiararlo
// i parametri di input non vengono racchiusi fra parentesi
// let raddoppia x = x * 2
```

il corpo dellla funzione si utilizza l indentazione, non viene usatio le graffe {}
non viene mai usato il return, è l ultima riga

```fsharp
let calculateTotal (customer:Customer) (spend:decimal) : decimal =
    let discount =
        if customer.IsEligible && spend >= 100.0M
        then (spend * 0.1M) else 0.0M
    let total = spend - discount
    total    //esegue la funzione return
```

dichiarazione di una funzione con ritorno Unit equivalente Void

```fsharp
let calculateTotal () =
    printfn "[ERRORE] %s" msg
```


## Unit
Il tipo unit indica l'assenza di un valore specifico
Possiede un unico valore possibile, scritto come una coppia di parentesi tonde: ()
Nelle firme delle funzioni, viene indicato con il nome del tipo: unit
Nel codice, viene utilizzato il valore letterale: ()


r delineare il proprio scope

Si può esereude ul composto di due funzioni 
f|>g  l esecuzione delle funzione f viene usato come dominio della funzione g
E' possibile cereare una nuva funzione h(s) = f(g(x) senza però valutarla per qualche valore
```fsharp
let h = f >> g
```
