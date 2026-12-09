// Notatki prelegenta zgrane 1:1 ze slajdami prezka.html (21 slajdów)
// Źródło kontekstu: docs/kompendium/playlink-kompendium.tex

#let c-ink      = rgb("#1E1B16")
#let c-muted    = rgb("#635B4E")
#let c-gold     = rgb("#8A6D3B")
#let c-darkgold = rgb("#5A4A2A")
#let c-border   = rgb("#E2D9C5")
#let c-card     = rgb("#FCFBF7")
#let c-eu       = rgb("#2B6CB0")
#let c-us       = rgb("#B7791F")
#let c-obs      = rgb("#2F855A")
#let c-warn     = rgb("#C53030")

#set document(
  title: "PlayLink Multi-Region — Notatki prelegenta",
  author: "Zespół PlayLink (IOAD 2026/2027)",
)

#set page(
  paper: "a4",
  margin: (top: 1.35cm, bottom: 1.35cm, left: 1.35cm, right: 1.35cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 7.5pt, fill: c-muted)
      #grid(
        columns: (1fr, auto),
        [*PlayLink Multi-Region* — notatki do `prezka.html` (21 slajdów)],
        [Kompendium: Cz. I Wizja · Cz. II Realizacja · Cz. III Dokumentacja],
      )
      #v(-4pt)
      #line(length: 100%, stroke: 0.4pt + c-border)
    ]
  },
  footer: context {
    set text(size: 7.5pt, fill: c-muted)
    line(length: 100%, stroke: 0.4pt + c-border)
    v(-3pt)
    grid(
      columns: (1fr, auto),
      [Projekt kompetencyjny IOAD 2026/2027 · stan na 18.11.2026],
      [Strona #counter(page).display("1 / 1", both: true)],
    )
  },
)

#set text(
  font: ("Segoe UI", "Calibri", "Arial"),
  size: 9.3pt,
  fill: c-ink,
  lang: "pl",
)

#set par(leading: 0.56em, justify: false)

#show raw: set text(
  font: ("Cascadia Mono", "Consolas"),
  size: 8.4pt,
  fill: c-darkgold,
)

#let badge(label, col) = box(
  fill: col.lighten(88%),
  stroke: 0.5pt + col.lighten(45%),
  radius: 3pt,
  inset: (x: 4.5pt, y: 1.6pt),
  baseline: 0.5pt,
  text(size: 7pt, weight: "bold", fill: col, label),
)

#let slide(num, title, tag: none, tag-col: c-gold, time: "", visual: none, body) = {
  block(
    breakable: false,
    width: 100%,
    fill: c-card,
    stroke: (left: 2.5pt + tag-col, rest: 0.5pt + c-border),
    radius: (right: 4pt, left: 1.5pt),
    inset: (x: 9pt, y: 6.8pt),
    below: 7pt,
  )[
    #grid(
      columns: (auto, 1fr, auto),
      column-gutter: 6pt,
      align: horizon,
      box(
        fill: c-darkgold,
        radius: 3pt,
        inset: (x: 5.5pt, y: 2pt),
        text(size: 8pt, weight: "bold", fill: white, num),
      ),
      [
        #text(size: 10pt, weight: "bold", fill: c-darkgold, title)
        #if tag != none [ #h(3pt) #badge(tag, tag-col) ]
        #if visual != none [ #h(4pt) #text(size: 7.8pt, style: "italic", fill: c-muted, "(" + visual + ")") ]
      ],
      if time != "" { text(size: 7.8pt, fill: c-muted, weight: "semibold", time) },
    )
    #v(3pt)
    #set list(indent: 2pt, body-indent: 4.5pt, spacing: 3.5pt, marker: text(fill: tag-col, [▪]))
    #body
  ]
}

// =========================================================================
// NAGŁÓWEK DOKUMENTU
// =========================================================================
#block(
  width: 100%,
  fill: rgb("#F6F1E5"),
  stroke: 0.7pt + c-gold.lighten(40%),
  radius: 5pt,
  inset: (x: 11pt, y: 8pt),
  below: 8pt,
)[
  #grid(
    columns: (1fr, auto),
    align: (left, right + horizon),
    [
      #text(size: 14pt, weight: "bold", fill: c-darkgold)[PlayLink Multi-Region — Notatki prelegenta]
      #linebreak()
      #text(size: 8.2pt, fill: c-muted)[
        Zgrane 1:1 z `prezka.html` (slajdy 01–21 · tempo docelowe *12–15 min*).
        Zawierają wyłącznie kontekst *ponad treść slajdów*.
      ]
    ],
    box(
      fill: white,
      stroke: 0.5pt + c-border,
      radius: 3.5pt,
      inset: (x: 7pt, y: 4pt),
      text(size: 7.5pt, fill: c-darkgold)[
        *Struktura kompendium:*\
        Cz. I: Wizja (filary, koszty, ryzyka)\
        Cz. II: Realizacja (F1–F7, dziennik)\
        Cz. III: Architektura, API, FE, Operacje
      ],
    ),
  )
]

// =========================================================================
// SLAJDY 01–21
// =========================================================================

#slide("01", "PlayLink Multi-Region", tag: "Start", tag-col: c-darkgold, time: "~20 s", visual: "globus 3D")[
  - *Kontynuacja etapu 1:* wcześniej zbudowaliśmy bazową aplikację LFG (1 serwer, FastAPI + SvelteKit + PostgreSQL, logowanie BIP39) — teraz dołożyliśmy warstwę wieloregionową, automatyzację wdrożeń, obserwowalność i MCP.
  - *Zasada prezentacji:* pokazujemy wyłącznie to, co faktycznie wdrożone i sprawdzone na 18.11 (wszystko udokumentowane w jednym kompendium PDF).
]

#slide("02", "Po co dwa regiony", tag: "Kontekst", tag-col: c-darkgold, time: "~35 s", visual: "scena 3D")[
  - *Problem z jednym serwerem:* gracz za oceanem płacił RTT przez Atlantyk, a awaria jednej maszyny gasiła całą platformę.
  - *Cele z dokumentu wizji:* utrzymać *p95 < 200 ms* dla API i *< 1 s* dla zdarzeń realtime oraz przeżyć awarię regionu.
  - *Świadoma decyzja:* brak trzeciego serwera-routera pośrodku — byłby nowym wąskim gardłem i pojedynczym punktem awarii (SPOF).
]

#slide("03", "Co działa dziś", tag: "Przegląd", tag-col: c-darkgold, time: "~40 s", visual: "tabela F1–F7")[
  - *Skąd numery filarów?* Odpowiadają strukturze wizji (Cz. I kompendium): F1–F3 to budowa, F4–F6 to część badawcza, a F7 (obserwowalność + MCP) dopięliśmy jako siódmy filar.
  - *Gdzie F5 i F6?* Scenariusze awarii (*F5*) są gotowe w runbooku i failoverze F2; końcowa analiza kosztów (*F6*) domknie się po pomiarach F4 na publicznych regionach.
]

#slide("04", "Każdy region ma własne lobby", tag: "F1", tag-col: c-eu, time: "~40 s", visual: "lobby 3D")[
  - *Baza w kontenerze:* zwykły PostgreSQL 18 w Compose zamiast płatnej usługi Azure Database — zero osobnego rachunku i prostszy przepis.
  - *Brak replikacji pokoi:* świadomy kompromis (ryzyko R1: podział społeczności łagodzimy ręcznym przełącznikiem); stan WebSocketów siedzi w pamięci procesu (1 instancja/region).
]

#slide("05", "Zero otwartych portów", tag: "F1", tag-col: c-eu, time: "~40 s", visual: "architektura 3D")[
  - *100% darmowy Cloudflare:* `cloudflared` otwiera tunel *wychodzący* — na VM nie ma nawet portu SSH dla CI; dostajemy TLS, HTTP/3 i ochronę DDoS bez płatnego Load Balancera czy Argo.
  - *Czysty pomiar:* statyki (JS/CSS) idą z cache brzegowego, ale `/healthz`, API i WebSocket mają regułę obejścia cache, a *0-RTT* jest wyłączone, by nie zaniżać powtórnej sondy.
]

#slide("06", "Ta sama aplikacja, osobne pokoje", tag: "F1", tag-col: c-eu, time: "~45 s", visual: "zrzuty EU / US")[
  - *Wspólna tożsamość bez synchronizacji baz:* 12-słowny mnemonik *BIP39* nigdy nie opuszcza przeglądarki; logowanie to challenge-response *ECDSA* (jednorazowy nonce, w bazie tylko skrót SHA-256, TTL 5 min), a wiadomości czatu też są podpisywane (EIP-191).
  - *Osobne sesje per host:* BFF ustawia `httpOnly` cookie per domena regionu — po przełączeniu z EU na US logujemy się tą samą frazą (wspólny `JWT_SECRET`, bez przenoszenia sesji).
]

#slide("07", "Przeglądarka wybiera region sama", tag: "F2", tag-col: c-eu, time: "~35 s", visual: "animacja ping")[
  - *Jak mierzy sonda?* `probeAll()` równolegle odpytuje `/healthz` obu regionów (*2 próbki*, `cache: no-store`, timeout *2,5 s*) i bierze lepszy czas; błąd lub timeout odrzuca kandydata.
  - *Bezpieczne przekierowanie:* `window.location.replace` zachowuje ścieżkę i query, ale origin jest przypięty z konfiguracji (ochrona przed open redirect i pętlą przekierowań).
]

#slide("08", "Trzy przypadki przy wejściu", tag: "F2", tag-col: c-eu, time: "~40 s", visual: "drzewo decyzji 3D")[
  - *Złota reguła:* szybszy drugi region *nigdy* nie przerzuca gracza samoczynnie — nie chcemy wyrwać go ze znajomego lobby.
  - *Próg propozycji:* baner pojawia się dopiero, gdy inny region jest szybszy o *≥ 25 ms* lub ma *≤ 85%* czasu bazy (na `localhost` próg obniżony do 5 ms / 0,98 dla dema).
  - *Kiedy automat?* Wyłącznie gdy zapisany region milczy (failover na najszybszy żywy).
]

#slide("09", "Propozycja, nie przymus", tag: "F2", tag-col: c-eu, time: "~35 s", visual: "zrzut choosera")[
  - *Pamięć i wygoda:* cookie `playlink.region` trwa rok (`SameSite=Lax`, `Secure`), a odrzucenie banera (`Keep current`) trafia do `sessionStorage` na czas karty, więc nie wyskakuje ponownie.
  - *Tryb testowy i WS:* URL obsługuje `?region=eu|us` (wymuszenie) oraz `?propose=1` (wymuszenie banera jak na zrzucie); heartbeat WS co 30 s jest niezbędny, bo Cloudflare zamyka bezczynne połączenia.
]

#slide("10", "Wydanie samo dochodzi do regionów", tag: "F3", tag-col: c-us, time: "~35 s", visual: "animacja release")[
  - *Dlaczego pull-based?* Zero sekretów produkcyjnych i kluczy SSH w GitHub Actions — sekrety (`JWT_SECRET`, hasła, `OBS_PASSWORD`) leżą wyłącznie lokalnie w `deploy/site.env` na VM.
  - *Skalowalność przepisu:* dodanie trzeciego regionu (np. prawdziwego East US) to wyłącznie nowy plik parametrów i nowy wpis na liście frontendu — bez zmiany architektury.
]

#slide("11", "Kto, kiedy i co sprawdza", tag: "F3", tag-col: c-us, time: "~45 s", visual: "swimlane SVG")[
  - *Mechanizm ochrony:* timer `systemd` co 2 min odpala `deploy/update.sh`. Gdy `up --wait` (sprawdzający `/healthz` i #box[`/readyz`]) zawiedzie na EU, `deploy.sh` cofa poprzedni tag i zapisuje felerny w `.run/eu.failed` (brak pętli restartów), a US w ogóle go nie pobiera.
  - *Ważny niuans migracji:* backend uruchamia `alembic upgrade head` przy starcie, więc migracje muszą być wstecznie zgodne, aby automatyczny rollback zadziałał bez ręcznego `alembic downgrade`.
]

#slide("12", "Jedno polecenie na region", tag: "F3", tag-col: c-us, time: "~35 s", visual: "komendy + 3.11")[
  - *Spójność local ↔ prod:* ten sam `compose.yaml` i skrypt działają na laptopie (`scripts/local-up.sh --both`) i na Azure.
  - *Oszczędność kredytu:* `azure.sh stop` dealokuje VM (nie lecą godziny compute), a baza PostgreSQL przetrwa zatrzymanie na dysku systemowym.
  - *Realna próba 3.11:* wydanie `v0.2.0-rc.2` (PR 91–102) przeszło pełny rollout pull-based: najpierw EU, potem automatycznie US.
]

#slide("13", "Jeden region kontra dwa", tag: "F4", tag-col: c-us, time: "~50 s", visual: "wykres p95 A vs B")[
  - *Uczciwa interpretacja:* to *dry-run lokalny* z flagą `--lab-limits` (domyślny rate limit 10/min zablokowałby generator). B wygrał tylko przez podział obciążenia na dwa backendy na jednym hoście.
  - *Po co ten przebieg?* Potwierdził działanie asynchronicznego runnera (`httpx` + `asyncio`: auth ECDSA, REST, WS, raporty JSON/MD) z 0% błędów.
  - *Co dalej?* Hipotezy *H1* (zysk dla USA) i *H2* (brak regresji dla EU) rozstrzygnie dopiero ten sam runner odpalony z dwóch lokalizacji na publicznych regionach.
]

#slide("14", "Test obciążeniowy, wersja manualna", tag: "F4 Bonus", tag-col: c-warn, time: "~30 s", visual: "wojfer87 3D")[
  - *Krótki przerywnik z dystansem* — ale ilustruje realny scenariusz awarii z naszego runbooka (*F5*): przeciążenie lub stop `backend`/`db`/`cloudflared` na `playlink-eu` powoduje automatyczny failover na `playlink-us`.
  - *Znane ograniczenie:* host wejściowy opiera się na EU, więc przy pełnym padzie maszyny EU zapasowym wejściem jest bezpośredni adres `playlink-us.<domena>` (udokumentowane w runbooku).
]

#slide("15", "Logi i metryki w jednym miejscu", tag: "F7", tag-col: c-obs, time: "~40 s", visual: "obserwowalność 3D")[
  - *Dlaczego VictoriaLogs + VictoriaMetrics?* Są wielokrotnie lżejsze niż ELK czy Prometheus+Loki — mieszczą się na 1~GB RAM.
  - *Odporność i prywatność:* gdy `playlink-ops` nie działa, Vector buforuje do *256 MB* logów na dysku i dosyła je po powrocie. Endpoint `/metrics` zwraca *404* dla ruchu przez Cloudflare (wykrywa `CF-Connecting-IP`).
]

#slide("16", "Dashboard PlayLink regions", tag: "F7", tag-col: c-obs, time: "~40 s", visual: "zrzut Grafany")[
  - *Rozbicie RAM (pomiary):* region = \~90 MB backend, \~30 MB DB, \~13 MB FE, \~65 MB Vector, \~15 MB cAdvisor; ops = \~200 MB Grafana, \~100 MB VictoriaMetrics, \~12 MB VictoriaLogs (retencja 14 dni).
  - *Bezpieczeństwo logów:* adresy portfeli są skracane (`0x1234…abcd`), zero tokenów i treści wiadomości; endpoint błędów przeglądarki ma limit *1,5 KB* stosu i *20 req/min*.
]

#slide("17", "Asystent AI widzi produkcję", tag: "F7 · MCP", tag-col: c-obs, time: "~45 s", visual: "MCP 3D + wyniki")[
  - *Tylko odczyt, zero dostępu do VM:* serwer MCP działa lokalnie (Claude/Cursor) przez publiczne API i ma *6 narzędzi* (`list_games`, `list_rooms`, `get_room_details`, `check_platform_health`, `search_logs` LogsQL, `query_metrics` PromQL); regiony wykrywa dynamicznie.
  - *Realny wynik z Azure:* 127 ms (Polska) vs 176 ms (Dania) przez Cloudflare; narzędzia logów i metryk zadziałały na żywych danych. Uwaga z dziennika: wspólne `OBS_PASSWORD` po oddaniu do rotacji.
]

#slide("18", "Trzy małe maszyny na Azure", tag: "Infra", tag-col: c-darkgold, time: "~40 s", visual: "racks 3D")[
  - *Ekonomia kredytu:* Azure for Students (bez karty, 100 USD kredytu + *750 darmowych godz./mies.* `B2ats_v2`). 1 VM 24/7 mieści się w puli darmowej, kolejne kosztują \~7–8 USD/mies. + \~3–4 USD public IP (dyski 64 GB SSD darmowe) — dlatego po testach wyłączamy VM.
  - *Czemu nie Cloudflare Containers / D1?* Containers są płatne i usypiają proces (złe dla WebSocketów), a D1 to SQLite, co wymagałoby przepisania warstwy danych z PostgreSQL.
]

#slide("19", "Każda zmiana przechodzi CI", tag: "Jakość", tag-col: c-darkgold, time: "~35 s", visual: "159 / 69 + PR 91–102")[
  - *Rygor jakości:* praca w Kanbanie, branch protection, obowiązkowy PR + zielony CI (bramka pokrycia backendu *≥ 80%* z etapu 1) i migracje testowane na prawdziwym PostgreSQL.
  - *Efekt review PR 99:* utwardzono endpoint błędów klienta i oddzielono start agentów obserwowalności od bramki zdrowia — awaria Vectora nigdy nie zablokuje wdrożenia aplikacji.
]

#slide("20", "Wnioski", tag: "Podsumowanie", tag-col: c-darkgold, time: "~35 s", visual: "4 kafelki")[
  - *Główna lekcja:* dwa niezależne regiony + centralna obserwowalność mieszczą się na najmniejszych VM (1 GB RAM) i darmowym Cloudflare — bez płatnego routingu ani otwartych portów.
  - *Co zostaje jako kolejny krok:* pełny pomiar F4 z dwóch kontynentów dla hipotez H1/H2 i raportu kosztów F6, opcjonalny podgląd listy pokoi drugiego regionu oraz rotacja `OBS_PASSWORD`.
]

#slide("21", "Dziękujemy", tag: "Finał / Demo", tag-col: c-obs, time: "Q&A + demo", visual: "outro 3D")[
  - *Plan krótkiego pokazu na żywo (jeśli wystarczy czasu):* (1) ekran wyboru regionu z `?propose=1` i przełączenie EU ↔ US, (2) dashboard Grafany `PlayLink regions`, (3) zapytanie przez MCP (`check_platform_health` / `search_logs`).
  - *Szybkie komendy:* `bash deploy/azure.sh status` (produkcja) lub `bash scripts/local-up.sh --both` (lokalnie, chooser na `:3000`).
]

// =========================================================================
// ŚCIĄGA NA PYTANIA (Q&A)
// =========================================================================
#v(3pt)
#block(
  breakable: false,
  width: 100%,
  fill: rgb("#F6F1E5"),
  stroke: 0.6pt + c-gold.lighten(35%),
  radius: 4pt,
  inset: (x: 10pt, y: 7.5pt),
)[
  #text(size: 9.5pt, weight: "bold", fill: c-darkgold)[Szybkie Q&A — najczęstsze pytania komisji]
  #v(3.5pt)
  #set text(size: 8.5pt)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 14pt,
    row-gutter: 7pt,
    [*Czemu „US” stoi w Danii?* Azure for Students blokuje regiony USA (`polandcentral` + `denmarkeast`); architektura i przepis są identyczne — przeniesienie do `eastus` to zmiana parametru.],
    [*Czemu nie Azure Traffic Manager?* Podmienia tylko DNS (nie chroni VM przed DDoS) i mógłby przerzucić gracza w trakcie sesji pod tym samym adresem URL.],
    [*Co przy padzie EU?* Failover kieruje na US; ponieważ host wejściowy wisi na EU, bezpośrednim adresem awaryjnym jest #box[`playlink-us.<domena>`].],
    [*RODO a dane w USA?* Przechowujemy wyłącznie publiczny adres portfela i nick — brak haseł, e-maili i danych osobowych.],
  )
]
