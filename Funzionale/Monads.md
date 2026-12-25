##Strutture o Monads
contenitore (un wrapper) per un _valore o collezione_. Questo contenitore non si limita a tenere il valore, ma definisce delle regole su come elaborarlo.

**ci sono associate delle funzioni per lavorare sul valore interno: Map, Bind, Match. Solo Task<T> riguarda le operazioni asincrone**

Sono monad
Operazioni Asyncrone :
Task<T>
I nullable
Maybe<T> , Nullable<T>, ....
dove si può applicare la map
Collezioni

# Esempio di funzioni associate
IEnumerable<T> Dove si può applicare .select

.Map
prende un valore all'interno di un contenitore, gli applica una funzione e rimette il risultato in un contenitore dello stesso tipo.

Map: (C<T>, T->R) -> C<R>    dove C<T> indica una struttra generica, t->r una funzione che va dai valori di T a R
.bind
si usa quando la funzione di trasformazione restituisce già un contenitore. Se usassi Map in questo caso, ti ritroveresti con un contenitore dentro un altro contenitore (es. List<List<int>>). Bind applica la funzione e poi "appiattisce" il risultato.
Bind: F<A> -> (A -> F<B>) -> F<B>  //modifica si il contenitore che il valore esterno

Esempio: Ogni utente ha una lista di numeri di telefono. Vuoi un'unica lista di tutti i numeri di telefono di tutti gli utenti.

```csharp
var utenti = new List<Utente> { utente1, utente2 };
// Bind (SelectMany) evita di creare una List<List<string>>
var tuttiITelefoni = utenti.SelectMany(u => u.NumeriDiTelefono);
// Risultato: { "123", "456", "789" } -> Una lista piatta di stringh
```



E' una funzione che può essere associata a una struttura di un singolo valore esempio Option<T> oppure IEnumerable<T>.
Map è una funzione che viene applicata al dominio (valore, Valori> e restitutisce un codomio che contiene i valori f(x).
Select(f(x)) è un sinonimo che vale colo su collezioni, mentre Map può essere associata anche a singoli valori.


Es:
(Option<T>, (T -> R)) -> Option<R>        Map f(x) applicato a Option<T> ha come risultato

None       se Option<T> è none
f(Some)    se Option<T> contiene un valore

Es2:
Caso di una collezione ha funziona equivalentemente a .Select


** Funzione Binding 

prende una funzione che restituisce già un contenitore, la applica al valore interno e non aggiunge un secondo contenitore
Map:  (C<T>, T -> R)    -> C<R>    la funzione restituisce un valore, Map lo rimette nel contenitore
Bind: (C<T>, T -> C<R>) -> C<R>    la funzione restituisce già un contenitore, Bind lo lascia così
Tutte e due restituiscono sempre un contenitore. Per tirare fuori il valore si usa Match o GetOrElse
Esempio di Map: ho una collezione di numeri, gli applico la funzione x => x*2 e ottengo un altra collezione che contiene il doppio dei valori.
Esempio di Bind: Some(6) con una funzione che restituisce Some(3) dà Some(3). Con Map darebbe Some(Some(3)).






Struttura dei contenitori

Funzione Return: prende un (o più valorei) tipo primitivo e lo incapsula dentro un contenitore

Pricipi:
Associativo, se abbiamo una catena di funzioni annidate appplicate a un contenitore, qualunque si l  ordine di easecuzioni il risualtato non cambia
Identita: se metto un valore in un contenitore con Return e poi faccio Bind con f, ottengo f(valore). Se faccio Bind con Return, il contenitore resta uguale

**Librerie**
_LanguageExt_ : contine Option<t> Either<T>
_Option_ : solito
_Monads.net_
Maybe<T>, Either<T>, List<T>

Es:



`#0969DA`
```
Maybe<int> contenitore = Maybe<int>.Some(5);
if (contenitore.HasValue) Console.WriteLine(contenitore.GetOrElse(0));
```

La discussione continua a pagina 95

Aggiunta di altri metodi

**Map**: (C<T>, T -> R) -> C<R>
se c'è un valore gli applica la funzione e rimette il risultato nel contenitore, altrimenti restituisce None
Sulle collezioni IEnumerable si usa Select

**Bind**: (C<T>, T -> C<R>) -> C<R>
se c'è un valore restituisce f(valore), che è già un contenitore, altrimenti restituisce None
Permette la concatenazione di funzioni. Sulle collezioni si usa SelectMany

**GetOrElse**: (C<T>, T) -> T
se c'è un valore lo restituisce, altrimenti restituisce il valore di default

```csharp
public class Maybe<T>
{
    private readonly T _valore;
    public bool HasValue { get; }

    private Maybe(T valore, bool hasValue) { _valore = valore; HasValue = hasValue; }

    public static Maybe<T> Some(T valore) => new(valore, true);
    public static Maybe<T> None => new(default!, false);

    public Maybe<R> Map<R>(Func<T, R> f) =>
        HasValue ? Maybe<R>.Some(f(_valore)) : Maybe<R>.None;

    public Maybe<R> Bind<R>(Func<T, Maybe<R>> f) =>
        HasValue ? f(_valore) : Maybe<R>.None;

    public T GetOrElse(T valoreDefault) =>
        HasValue ? _valore : valoreDefault;
}
```
La differenza fra Map e Bind è il Some: Map scrive Some(f(valore)), Bind scrive solo f(valore)

Esempio di utilizzo delle funzioni del contenitore
```csharp
Maybe<int> Dividi(int a, int b) =>
    b == 0 ? Maybe<int>.None : Maybe<int>.Some(a / b);

Maybe<int> numero = Maybe<int>.Some(5);
Maybe<int> risultato = numero.Map(x => x + 3);
Console.WriteLine(risultato.GetOrElse(10));    // 8

Console.WriteLine(Maybe<int>.Some(20).Bind(x => Dividi(x, 2)).GetOrElse(0));    // 10
Console.WriteLine(Maybe<int>.Some(20).Bind(x => Dividi(x, 0)).GetOrElse(0));    // 0
```
Esempio di funzione che restituisce un Maybe
```
public record Persona(string Nome, int Eta);

Maybe<Persona> Trova(string nome) =>
    nome == "Lucio"
        ? Maybe<Persona>.Some(new Persona("Lucio", 24))
        : Maybe<Persona>.None;
```

Per Result ed Either vedi il file Eithet<t,s>().md nella stessa cartella




Esempio che utilizza tutte le funzioni studiate
string personName="john";
Func<int,int> aggiunge_uno = p => p + 1;

Per Monads composti da collezioni IEnumerable 
si usa la funzione Select() che ha effetto simile al mapping  Esempio: [Funzionale/IEnumerable.md](./IEnumerable.md)  Funzionale/IEnumerable.md

