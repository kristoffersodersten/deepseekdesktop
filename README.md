# DeepSeek Desktop

En Swift-baserad klient för DeepSeek API.

## Komma igång

1. Installera beroenden:
```bash
cd /Users/kristoffersodersten/Programmering/deepseekdesktop
swift package update
```

2. Sätt din API-nyckel:
Öppna `Sources/Utils/Config.swift` och ersätt:
```swift
static let apiKey = "DIN_API_NYCKEL_HÄR"
```

3. Bygg och kör:
```bash
swift run
```

## Funktioner
- Flikbaserad chatt
- Sparad konversationshistorik
- Markdown-stöd i meddelanden
- Mörkt/ljust läge

## Nästa steg
- Implementera filuppladdning
- Lägg till sökning i historik
- Stöd för flera modeller