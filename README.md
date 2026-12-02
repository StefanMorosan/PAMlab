# Laboratoare PAM (Flutter)

Moroșan Ștefan, grupa TI-232, UTM.

| Lab | Temă | Folder |
|-----|------|--------|
| 1 | UI controls simple și evenimente: calculator consum combustibil | `lab1` |
| 2 | Interfață statică după designul din Figma (ecranele Home și Fitness), navigare între ecrane | `lab2` |
| 3 | State management (Cubit), JSON local, căutare/filtrare/sortare/favorite, pagină de detalii | `lab3` |
| 4 | Servicii web REST (HTTP), serializare JSON, Clean Architecture | `lab4` |

Laboratoarele 2, 3 și 4 implementează varianta **V3 – Fitness** din Figma (ecranele „Home v2” și „Fitness”).

## Rulare

```powershell
cd lab4            # sau lab1, lab2, lab3
flutter pub get
flutter run -d chrome
```

## Lab 2 – structura

```
lib/
├── core/        culori și temă
├── models/      clase simple (Feed, Workout, GymDetails, ...)
├── data/        mock_data.dart: datele scrise direct în cod
├── widgets/     componente UI (HomeHeader, ChallengeCard, WorkoutCard, ...)
└── screens/     HomeScreen ("Home v2") și DetailsScreen ("Fitness")
```

Interacțiuni: selectarea filtrului (setState), „Start Now”, apăsarea pe un card deschide detaliile, „Read more”, „Reserve”.

## Lab 3 – structura

```
lib/
├── core/            culori, temă, opțiuni de sortare
├── models/          modele + fromJson
├── data/            FitnessRepository: citește assets/data/fitness.json asincron
└── presentation/
    ├── cubit/       HomeCubit, DetailsCubit + stările lor
    ├── screens/     HomeScreen, DetailsScreen
    └── widgets/     componente reutilizabile (WorkoutCard, FilterChipsBar, ...)
```

Stări: **Loading** (spinner), **Success** (listă), **Empty** (nicio potrivire), **Error** (mesaj + „Încearcă din nou”).

## Lab 4 – Clean Architecture

```
lib/
├── core/                 config API, excepții, Failure, temă
├── domain/               (nu știe nimic despre HTTP sau JSON)
│   ├── entities/         Feed, Workout, GymDetails, ...
│   ├── repositories/     contractul abstract FitnessRepository
│   └── usecases/         GetFeed, GetGymDetails
├── data/
│   ├── models/           FeedModel, GymDetailsModel... (fromJson / toJson)
│   ├── datasources/      FitnessRemoteDataSource (http GET)
│   └── repositories/     FitnessRepositoryImpl (excepții -> Failure)
└── presentation/         cubit, ecrane, widgets (aceleași ca în lab 3)
```

API: `https://test-api-jlbn.onrender.com/lab2026/v3/feed` și `/feed/details`.

### Fluxul datelor (de explicat la prezentare)

1. `HomeScreen` se deschide, `HomeCubit.load()` emite **Loading** → se vede spinner-ul.
2. Cubit-ul apelează use case-ul `GetFeed`.
3. `GetFeed` cere datele de la `FitnessRepository` (contract din domain).
4. `FitnessRepositoryImpl` apelează `FitnessRemoteDataSource`.
5. Data source-ul trimite `GET /feed` cu pachetul `http`, verifică codul 200 și decodează JSON-ul.
6. `FeedModel.fromJson` transformă JSON-ul în obiecte Dart (deserializare).
7. Repository-ul întoarce entitatea `Feed`; orice eroare devine `Failure`.
8. Cubit-ul emite **Success/Empty** cu datele sau **Error** cu mesajul.
9. `BlocBuilder` redesenează ecranul.

Pagina de detalii urmează același drum cu `GetGymDetails` și `GET /feed/details`.
