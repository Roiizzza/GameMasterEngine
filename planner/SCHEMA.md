# Spielplan-Schema (planner/ideas/<id>.json)

Jede Spielidee ist **eine JSON-Datei** in `planner/ideas/`. Dateiname = `id` (nur a-z, 0-9, Bindestrich).
Die HTML-Übersicht (`planner/index.html`) liest diese Felder. Alle Texte auf Deutsch.
Vorbild mit allen Feldern: `planner/ideas/tiefgang.json`.

```jsonc
{
  "id": "tiefgang",                       // eindeutig, = Dateiname
  "title": "Tiefgang",
  "tagline": "Ein Satz, der Lust macht",
  "status": "neu",                        // neu | favorit | ausgewählt | in-arbeit | verworfen
  "created": "2026-12-08",
  "platforms": ["PC"],                    // PC | Mobile | Konsole (beliebig kombiniert)
  "genre": "Koop-Extraction / Survival",
  "camera": "Third-Person",
  "players": "1-4 Koop online",
  "session_length": "20-30 Min. pro Runde",
  "target_audience": "Wer es mag ...",
  "inspirations": ["Deep Rock Galactic", "Lethal Company"],
  "usp": "Was das Spiel einzigartig macht (2-3 Sätze)",
  "pitch": "Ausführlicher Pitch (4-6 Sätze)",

  "scores": {                             // 1-10, ehrlich bewertet (tech-reviewer prüft)
    "fun": 8, "originality": 7, "market": 7, "feasibility": 6, "visual_wow": 8
  },
  "scope": "M",                           // S (<2 Monate) | M (2-6) | L (6-12) | XL (>12) für Solo + Claude
  "estimated_weeks": 16,

  "research": {
    "trend_summary": "Welche Trends das Spiel nutzt",
    "competitors": [{ "name": "Spiel", "note": "Was es gut macht / was fehlt" }],
    "market_gap": "Welche Lücke wir füllen",
    "sources": [{ "title": "Quelle", "url": "https://..." }]
  },

  "gameplay": {
    "core_loop": ["Schritt 1", "Schritt 2", "Schritt 3"],   // der Kreislauf in 3-6 Schritten
    "mechanics": [{ "name": "Graben", "description": "...", "priority": "muss" }],  // muss | soll | kann
    "progression": "Wie man stärker wird / was freigeschaltet wird",
    "economy": "Währungen, Ressourcen, Balancing-Idee",
    "win_lose": "Sieg- und Niederlagebedingungen",
    "difficulty": "Schwierigkeitskurve",
    "enemies_ai": [{ "name": "Gegner", "behavior": "Verhalten" }]
  },

  "controls": {
    "pc": [{ "input": "WASD", "action": "Laufen" }],
    "mobile": [{ "input": "Linker Daumen-Stick", "action": "Laufen" }],
    "gamepad": [{ "input": "Linker Stick", "action": "Laufen" }]
  },

  "hud": {
    "style": "Stil des Interfaces",
    "elements": [
      // position: top-left | top-center | top-right | center-left | center | center-right | bottom-left | bottom-center | bottom-right
      { "name": "Lebensbalken", "position": "bottom-left", "description": "..." }
    ],
    "menus": ["Hauptmenü", "Pause", "Einstellungen"],
    "accessibility": ["Untertitel", "Farbenblind-Modus"]
  },

  "visuals": {
    "art_style": "Kunststil in 2-3 Sätzen",
    "color_palette": ["#1b2a3a", "#e8a33d"],     // 4-6 Hex-Farben
    "lighting": {
      "mood": "Stimmung",
      "time_of_day": "Tageszeit / Wechsel",
      "techniques": ["SDFGI", "Volumetrischer Nebel", "Taschenlampen-Spotlights"],
      "renderer": "Forward+ (PC) / Mobile"
    },
    "post_processing": ["Bloom", "SSAO", "Tonemapping ACES"],
    "camera_feel": "Kamera-Wackeln, FOV usw."
  },

  "audio": {
    "music": "Musikstil und Einsatz",
    "sfx": ["Wichtige Sounds"],
    "ambience": "Hintergrundatmosphäre",
    "sources": ["Freesound (CC0)", "..."]
  },

  "world": {
    "setting": "Wo und wann",
    "structure": "Offene Welt / Level / prozedural",
    "levels": [{ "name": "Level", "description": "..." }],
    "story": "Story in wenigen Sätzen (oder 'keine Story')"
  },

  "tech": {
    "engine_features": [{ "feature": "Voxel Tools", "use": "Wofür" }],   // Bausteine aus CLAUDE.md
    "systems": ["Liste der Code-Systeme: Inventar, Save, ..."],
    "multiplayer": "keiner | lokal | online (wie)",
    "performance_targets": { "pc": "60 FPS @ GTX 1660", "mobile": "30 FPS @ Mittelklasse" },
    "risks_technical": ["..."]
  },

  "assets": [
    { "type": "3D-Modell", "item": "Spielfigur", "source": "Mixamo / Platzhalter", "count": 1 }
  ],

  "monetization": "Premium / Free-to-Play / keine",

  "roadmap": [
    { "milestone": "M1 Prototyp", "weeks": 3, "goals": ["...", "..."] }
  ],

  "risks": [{ "risk": "...", "mitigation": "..." }],
  "open_questions": ["Was vor dem Bau geklärt werden sollte"],

  "review": {                              // füllt der tech-reviewer
    "verdict": "Kurzfazit",
    "strengths": ["..."],
    "concerns": ["..."]
  },
  "changes": [                             // Änderungsverlauf (neueste zuerst)
    { "date": "2026-12-08", "note": "Erstellt" }
  ]
}
```
