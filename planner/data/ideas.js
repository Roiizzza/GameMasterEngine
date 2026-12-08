// Automatisch erzeugt von tools/planner.ps1 - nicht von Hand bearbeiten
window.PLANNER_BUILT = "2026-12-08 23:50";
window.GAME_IDEAS = [
{
  "id": "tiefgang",
  "title": "Tiefgang",
  "tagline": "Grab dich in die Tiefe. Hol die Beute. Komm raus, bevor der Berg dich holt.",
  "status": "neu",
  "created": "2026-12-08",
  "platforms": ["PC"],
  "genre": "Koop-Extraction / Survival",
  "camera": "Third-Person (Schulter)",
  "players": "1-4, Koop online",
  "session_length": "20-30 Min. pro Expedition",
  "target_audience": "Koop-Spieler, die Deep Rock Galactic, Lethal Company oder Valheim mögen",
  "inspirations": ["Deep Rock Galactic", "Lethal Company", "Valheim", "Teardown"],
  "usp": "Das Gelände ist die Waffe. Spieler graben Fallen, lassen Decken auf Gegnerhorden stürzen und schneiden Wege ab. Jeder Tunnel macht die Höhle aber instabiler, und Gier bringt das ganze Team in Gefahr.",
  "pitch": "Eine schöne Vulkaninsel ist das Basislager, darunter liegt ein riesiges, komplett zerstörbares Höhlensystem. Teams graben sich nach unten, finden Erze und Artefakte und müssen vor dem Einsturz wieder oben sein. Die Kreaturen der Tiefe finden über das sich ständig verändernde Tunnelnetz neue Wege. Wer klug gräbt, lenkt sie in Fallen. Wer gierig gräbt, begräbt sich selbst.",
  "scores": { "fun": 8, "originality": 7, "market": 7, "feasibility": 5, "visual_wow": 8 },
  "scope": "L",
  "estimated_weeks": 32,
  "research": {
    "trend_summary": "Koop-Extraction-Spiele mit Freunden (Lethal Company, R.E.P.O., Peak) sind seit 2023 auf Steam sehr erfolgreich. Zerstörbare Umgebungen gelten als starker Social-Media-Moment.",
    "competitors": [
      { "name": "Deep Rock Galactic", "note": "Starkes Graben und Koop, aber kein echter Einsturz und keine Physik-Fallen." },
      { "name": "Lethal Company", "note": "Großartiges Risiko/Gier-Gefühl, aber feste Level ohne Zerstörung." },
      { "name": "Teardown", "note": "Zerstörung als Kern, aber kein Koop-Extraction-Loop." }
    ],
    "market_gap": "Extraction plus systemische Geländezerstörung, bei der die KI auf das veränderte Gelände reagiert.",
    "sources": []
  },
  "gameplay": {
    "core_loop": [
      "Im Basislager Ausrüstung wählen",
      "Durch den Schacht in die Höhle absteigen",
      "Graben, Erze abbauen, Artefakte finden",
      "Kreaturen abwehren, mit Gelände-Fallen und Waffen",
      "Stabilität im Blick behalten und rechtzeitig flüchten",
      "Beute im Lager gegen Upgrades tauschen"
    ],
    "mechanics": [
      { "name": "Voxel-Graben", "description": "Spitzhacke, Bohrer und Sprengladungen tragen Voxel ab. Unterschiedliche Gesteinshärte.", "priority": "muss" },
      { "name": "Stabilitätssystem", "description": "Jeder Hohlraum senkt die Stabilität einer Zone. Bei 0 bricht die Decke ein, die Trümmer werden zu Jolt-Rigidbodies.", "priority": "muss" },
      { "name": "Stützen bauen", "description": "Holzbalken stabilisieren Zonen, kosten aber Ressourcen.", "priority": "muss" },
      { "name": "Dynamische KI-Wege", "description": "Navmesh wird lokal neu gebaut, wenn Voxel sich ändern. Kreaturen suchen neue Wege.", "priority": "muss" },
      { "name": "Loren & Seilwinde", "description": "Schwere Beute per Physik-Lore nach oben schaffen.", "priority": "soll" },
      { "name": "Ping-System", "description": "Erze, Gefahren und Wege für das Team markieren.", "priority": "soll" },
      { "name": "Prozedurale Höhlen", "description": "Jede Expedition hat ein neues Höhlenlayout (VoxelGeneratorGraph).", "priority": "kann" }
    ],
    "progression": "Erze schalten im Lager bessere Werkzeuge, Rüstung und Stützen frei. Artefakte öffnen tiefere Biome.",
    "economy": "Eine Währung (Erz) plus seltene Artefakte für Freischaltungen. Verlorene Beute bei Tod.",
    "win_lose": "Sieg: Quote an Beute zurück ins Lager bringen. Niederlage: ganzes Team tot oder verschüttet.",
    "difficulty": "Tiefere Biome bringen härteres Gestein, instabilere Zonen und aggressivere Kreaturen.",
    "enemies_ai": [
      { "name": "Gräber", "behavior": "Gräbt eigene Tunnel und taucht hinter Spielern auf." },
      { "name": "Schwarm-Krabbler", "behavior": "Große Gruppen folgen dem kürzesten Navmesh-Weg und sind ideal für Einsturzfallen." },
      { "name": "Der Wächter", "behavior": "Bossartig, reagiert auf Lärm (Sprengungen) und blockiert Rückwege." }
    ]
  },
  "controls": {
    "pc": [
      { "input": "WASD", "action": "Laufen" },
      { "input": "Maus", "action": "Kamera" },
      { "input": "Linke Maustaste", "action": "Graben / Angreifen" },
      { "input": "Rechte Maustaste", "action": "Zielen / Platzieren" },
      { "input": "Q", "action": "Ping setzen" },
      { "input": "F", "action": "Lampe" }
    ],
    "mobile": [],
    "gamepad": [
      { "input": "Linker Stick", "action": "Laufen" },
      { "input": "RT", "action": "Graben / Angreifen" },
      { "input": "LT", "action": "Zielen / Platzieren" }
    ]
  },
  "hud": {
    "style": "Diegetisch und minimal: Anzeigen sitzen auf Helm-Visier und Werkzeug, leicht verrauscht wie ein altes Messgerät.",
    "elements": [
      { "name": "Leben & Sauerstoff", "position": "bottom-left", "description": "Zwei schmale Balken" },
      { "name": "Stabilitäts-Anzeige", "position": "top-center", "description": "Seismograph-Linie, die bei Gefahr ausschlägt und rot wird" },
      { "name": "Beute-Gewicht", "position": "bottom-right", "description": "Kilo-Anzeige, mehr Gewicht macht langsamer" },
      { "name": "Team-Status", "position": "top-left", "description": "Namen und Leben der Mitspieler" },
      { "name": "Fadenkreuz", "position": "center", "description": "Zeigt Gesteinshärte beim Anvisieren" },
      { "name": "Tiefenmesser", "position": "top-right", "description": "Meter unter der Oberfläche plus Richtung zum Ausgang" }
    ],
    "menus": ["Hauptmenü", "Lobby", "Basislager-Shop", "Pause", "Einstellungen", "Ergebnis-Screen"],
    "accessibility": ["Untertitel für Gefahrengeräusche", "Farbenblind-Modus", "Kamera-Wackeln abschaltbar"]
  },
  "visuals": {
    "art_style": "Stilisiert-realistisch: echte PBR-Materialien, aber leicht überzeichnete Formen und kräftige Leuchtfarben in der Tiefe.",
    "color_palette": ["#14181f", "#2b3a4a", "#e8a33d", "#4fd1c5", "#c2410c", "#f5f1e6"],
    "lighting": {
      "mood": "Oben warm und offen, unten bedrückend dunkel. Licht ist eine Ressource.",
      "time_of_day": "Oberfläche mit Tag-Nacht-Wechsel, in der Höhle nur Eigenlicht",
      "techniques": ["SDFGI auf der Oberfläche", "Volumetrischer Nebel in der Höhle", "Spotlights der Helmlampen mit Schatten", "Emissive Kristalle als Orientierung"],
      "renderer": "Forward+"
    },
    "post_processing": ["Tonemapping ACES/AgX", "Bloom auf Kristallen", "SSAO", "Staub-Partikel (Effekseer)"],
    "camera_feel": "Kamera-Wackeln bei Einsturz, enger FOV in Tunneln"
  },
  "audio": {
    "music": "Kaum Musik in der Höhle. Dumpfe Drones, die bei Gefahr anschwellen. Im Lager warme Folk-Gitarre.",
    "sfx": ["Knirschendes Gestein als Warnung", "Einsturz", "Spitzhacke je Gesteinsart", "Kreaturen-Klicken"],
    "ambience": "Tropfendes Wasser, ferne Erdbewegungen",
    "sources": ["Freesound (CC0)", "Sonniss GDC Bundle (lizenzfrei)"]
  },
  "world": {
    "setting": "Fiktive Vulkaninsel im Nordatlantik, Gegenwart, Bergbau-Firma mit fragwürdiger Moral",
    "structure": "Feste Oberfläche (Terrain3D) plus prozedurale Höhlen pro Expedition (Voxel Tools)",
    "levels": [
      { "name": "Basislager", "description": "Oberfläche, Shop, Lobby" },
      { "name": "Kalkstein-Gänge", "description": "Einstieg, weiches Gestein" },
      { "name": "Kristallgrotten", "description": "Leuchtend, instabil, wertvoll" },
      { "name": "Magma-Tiefe", "description": "Heiß, hartes Gestein, Wächter" }
    ],
    "story": "Leicht: Funksprüche der Firma, Artefakte erzählen, was in der Tiefe passiert ist."
  },
  "tech": {
    "engine_features": [
      { "feature": "Terrain3D", "use": "Insel-Oberfläche" },
      { "feature": "Voxel Tools", "use": "Zerstörbare Höhlen (VoxelLodTerrain, smooth)" },
      { "feature": "Jolt Physics", "use": "Trümmer, Loren, Ragdolls" },
      { "feature": "Recast / NavigationServer3D", "use": "Lokale Navmesh-Updates nach dem Graben" },
      { "feature": "Effekseer", "use": "Staub, Sprengungen, Kristall-Glühen" },
      { "feature": "ProtonScatter", "use": "Vegetation auf der Insel" }
    ],
    "systems": ["Graben/Voxel-Editierung", "Stabilitätszonen", "Inventar & Gewicht", "Shop & Upgrades", "Gegner-KI (State Machine)", "Netzwerk-Sync", "Speichern"],
    "multiplayer": "Online-Koop über Godot High-Level Multiplayer (ENet); Steam-Integration später über GodotSteam",
    "performance_targets": { "pc": "60 FPS @ GTX 1660 / 1080p" },
    "risks_technical": ["Voxel-Änderungen im Netzwerk synchronisieren", "Navmesh-Rebake-Kosten bei vielen Änderungen"]
  },
  "assets": [
    { "type": "Charakter", "item": "Bergarbeiter", "source": "Mixamo-Charakter + Animationen", "count": 1 },
    { "type": "3D-Modelle", "item": "Werkzeuge, Loren, Balken", "source": "Poly Haven / eigene Blockouts", "count": 12 },
    { "type": "Texturen", "item": "Gesteinsarten", "source": "ambientCG (CC0)", "count": 8 },
    { "type": "Effekte", "item": "Staub, Explosion, Funken", "source": "Effekseer-Beispiele", "count": 6 },
    { "type": "Audio", "item": "SFX & Ambience", "source": "Freesound (CC0)", "count": 40 }
  ],
  "monetization": "Premium, ca. 15 € auf Steam",
  "roadmap": [
    { "milestone": "M1 Graben-Prototyp", "weeks": 4, "goals": ["Voxel-Höhle", "Spieler gräbt", "Trümmer mit Jolt"] },
    { "milestone": "M2 Einsturz & KI", "weeks": 5, "goals": ["Stabilitätssystem", "1 Gegnertyp", "Navmesh-Updates"] },
    { "milestone": "M3 Vertical Slice", "weeks": 6, "goals": ["Kompletter Loop mit Lager", "HUD", "Licht & Sound"] },
    { "milestone": "M4 Koop", "weeks": 8, "goals": ["Online-Koop für 4", "Voxel-Sync"] },
    { "milestone": "M5 Content & Polish", "weeks": 9, "goals": ["3 Biome", "Upgrades", "Steam-Demo"] }
  ],
  "risks": [
    { "risk": "Koop-Netzwerk ist aufwendig", "mitigation": "Erst Singleplayer-Vertical-Slice, Netzwerk ab M4" },
    { "risk": "Asset-Bedarf für AAA-Look", "mitigation": "Stilisiert-realistisch, CC0-Bibliotheken, starke Beleuchtung" }
  ],
  "open_questions": ["Soll es auch Solo-Modus mit Bot-Begleiter geben?", "Feste Insel oder mehrere Inseln?"],
  "review": {
    "verdict": "Starker Hook und gut passend zum Stack. Netzwerk plus Voxel ist das größte Risiko, deshalb Singleplayer zuerst.",
    "strengths": ["Nutzt alle Kern-Bausteine sinnvoll", "Klarer viraler Moment (Einsturz)"],
    "concerns": ["Scope L für Solo-Entwickler", "Voxel-Netzwerk-Sync"]
  },
  "changes": [{ "date": "2026-12-08", "note": "Erstellt als Beispielplan" }]
}
];
