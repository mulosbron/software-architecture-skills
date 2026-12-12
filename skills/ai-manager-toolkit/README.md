# AI Manager Toolkit — En İyi %1'in 6 Alışkanlığı (Ajan Kurulum Paketi)

Bu paket, Anthropic'in 235.000 kullanıcı ve 400.000 oturumluk araştırmasından çıkan 6 temel alışkanlığı doğrudan projelerine ve yapay zeka ajanlarına (Claude Code, Cursor, Gemini vb.) takabileceğin çalışır dosyalara dönüştürür.

## Klasör Yapısı

```text
ai-manager-toolkit/
├── AGENTS.md                          # Çekirdek ajan anayasası (<150 satır)
├── CLAUDE.md                          # Claude Code için birebir eşlenik dosya
├── skills/
│   ├── manager-brief/SKILL.md         # Alışkanlık 1: 4 parçalı yönetici komutu
│   ├── rewind-and-feedback/SKILL.md   # Alışkanlık 2: Başa sarma, 3 parçalı geri bildirim, handoff
│   ├── executive-digest/SKILL.md      # Alışkanlık 3: 10 saniyede taranabilir 4 başlıklı çıktı
│   ├── backlog-to-skill/SKILL.md      # Alışkanlık 4: Ertelenmiş işleri skille dönüştürme
│   ├── meeting-to-drafts/SKILL.md     # Alışkanlık 5: Toplantı notundan onaylı taslak üretme
│   └── system-detox/SKILL.md          # Alışkanlık 6: 2 haftalık budama ve temizlik
├── scripts/
│   ├── lint_prompt.sh                 # Komutunu 4 parçalı çerçeveye ve sakin dile göre test eder
│   ├── create_handoff.sh              # Model değiştirirken cache yakmamak için HANDOFF.md üretir
│   ├── meeting_inbox_scan.sh          # Bugünün toplantı notlarından karar + görev ayıklar
│   ├── backlog_picker.sh              # Ertelenmiş iş listesini yönetir ve yeni SKILL.md açar
│   ├── audit_agent_bloat.sh           # Kural şişmesini, token yükünü ve kopyaları raporlar
│   └── six_month_reset.sh             # 6 aylık güvenli yedek + temiz sayfa testi
├── templates/
│   ├── 4-part-prompt.md
│   ├── backlog.md
│   ├── handoff.md
│   └── meeting-note.md
├── hooks/
│   └── claude-settings-example.json   # Concise mod + oturum başı toplantı tarama kancası
└── tools/
    └── mcp-tool-definitions.json      # Function-calling / MCP araç şemaları
```

## Hızlı Başlangıç

```bash
# 1. Betiklere çalıştırma izni ver (zip içinden zaten +x çıkar)
chmod +x scripts/*.sh

# 2. Mevcut kural dosyalarını denetle
./scripts/audit_agent_bloat.sh . detox-report.md

# 3. Bir komutu 4 parçalı yönetici standardına göre test et
./scripts/lint_prompt.sh templates/4-part-prompt.md

# 4. Model değiştirmeden önce temiz devir teslim dosyası oluştur
./scripts/create_handoff.sh "Ödeme akışındaki hata yakalamayı sadeleştir"

# 5. Ertelenmiş bir işi tek komutla yeni skille çevir
./scripts/backlog_picker.sh --scaffold musteri-takip
```
