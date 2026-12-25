## Discriminated Union
Un tipo che può essere uno solo tra più casi, mai due insieme.
Record = questo **e** quello. Union = questo **oppure** quello.
È simile a `number | string` di TypeScript, ma ogni caso ha un nome.

```fsharp
type Valore =
    | Numero of int
    | Testo of string
    | Vuoto
```
`of` vuol dire "con dentro": Numero porta con sé un int. Vuoto non porta niente.

## Creare un valore
```fsharp
let a = Numero 7
let b = Testo "ciao"
let c = Vuoto
```

## Leggere un valore: match
```fsharp
let descrivi v =
    match v with
    | Numero n -> sprintf "Numero: %d" n
    | Testo s -> sprintf "Testo: %s" s
    | Vuoto -> "Niente"

descrivi a    // "Numero: 7"
```
Se si dimentica un caso, il compilatore dà un avviso.

## Più valori in un caso
```fsharp
type Forma =
    | Cerchio of raggio: float
    | Rettangolo of larghezza: float * altezza: float

let area forma =
    match forma with
    | Cerchio r -> System.Math.PI * r * r
    | Rettangolo (l, h) -> l * h

area (Rettangolo (2.0, 3.0))    // 6.0
```

## Option e Result sono Discriminated Union
Sono già pronti in F#:
```fsharp
type Option<'T> =
    | None
    | Some of 'T

type Result<'T, 'TError> =
    | Ok of 'T
    | Error of 'TError
```
