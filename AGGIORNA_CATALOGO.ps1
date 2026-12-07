$out = "C:\TvBox_Build\DIST_WEB_STORE"
$ttps = Get-ChildItem "$out\plugins" -Filter "*.ttp" | Sort-Object Name
$items = @()
foreach ($f in $ttps) {
  $bn = $f.BaseName; $cat = "📺 TV Live & News"; $icon = "📺"; $desc = "Pacchetto ufficiale (.ttp) che aggiunge una sezione tematica pronta all'uso dentro Total Addon."
  if ($bn -match "webcam|cam") { $cat="📹 Webcam & Viaggi"; $icon="📹"; $desc="Guarda centinaia di webcam live in tempo reale da piazze, spiagge, montagne e città." }
  elseif ($bn -match "sport|calcio|motor|f1|gp") { $cat="⚽ Sport & Motori"; $icon="⚽"; $desc="Canali e dirette dedicate a eventi sportivi, calcio, Formula 1 e MotoGP separati dalla lista principale." }
  elseif ($bn -match "radio|music|mtv") { $cat="📻 Radio & Musica"; $icon="📻"; $desc="Emittenti radiofoniche nazionali/internazionali e canali musicali HD." }
  elseif ($bn -match "cinema|film|movie|serie|vod|cineteca") { $cat="🎬 Cinema & VOD"; $icon="🎬"; $desc="Catalogo dedicato a film, classici del cinema, serie TV e contenuti on-demand." }
  elseif ($bn -match "kids|cartoni|bambini") { $cat="🧸 Kids & Famiglia"; $icon="🧸"; $desc="Canali per bambini, cartoni animati e programmi educativi sempre disponibili." }
  elseif ($bn -match "docu|scienza|natura|storia") { $cat="🌍 Documentari"; $icon="🌍"; $desc="Documentari su natura, scienza, spazio, tecnologia e storia." }
  elseif ($bn -match "extractor|video|tool|epg|skin|downloader|control") { $cat="🛠️ Utility & Tool"; $icon="🛠️"; $desc="Strumento avanzato per estrarre flussi video web, scaricare file o potenziare il TV Box." }
  $how = "1. Scrivi in alto l'IP del TV Box (es. 192.168.1.86:8898) e premi '🚀 Installa su TV'.`n2. Sulla TV apri TvBox Total Player -> Total Addon.`n3. Clicca sull'addon installato per avviarlo subito."
  $items += @{ id=$bn.ToLower(); icon=$icon; name=(($bn -replace '^\d+_','') -replace '_',' '); file="plugins/$($f.Name)"; version="1.0.0"; category=$cat; description=$desc; howToUse=$how }
}
@{ store="TvBox Total Free Store"; updated=(Get-Date -Format "yyyy-MM-dd"); plugins=$items } | ConvertTo-Json -Depth 4 | Set-Content "$out\catalog.json" -Encoding UTF8
Write-Host "✅ Catalogo aggiornato: $($items.Count) plugin categorizzati!" -ForegroundColor Green
