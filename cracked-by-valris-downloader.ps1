# ============================================================
#  Downloader - Cracked by Valris
#  Télécharge un fichier depuis une URL et le renomme en
#  "cracked-by-valris.zip"
# ============================================================

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "       DOWNLOADER - Cracked by Valris       " -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# --- Demande du lien ---
$url = Read-Host "Entrez le lien de téléchargement"

if ([string]::IsNullOrWhiteSpace($url)) {
    Write-Host "[ERREUR] Aucun lien fourni. Script terminé." -ForegroundColor Red
    exit 1
}

# --- Dossier de destination (Bureau de l'utilisateur courant) ---
$destination = [System.IO.Path]::Combine($env:USERPROFILE, "Desktop", "cracked-by-valris.zip")

Write-Host ""
Write-Host "[INFO] Lien          : $url" -ForegroundColor Yellow
Write-Host "[INFO] Destination   : $destination" -ForegroundColor Yellow
Write-Host ""

# --- Téléchargement ---
try {
    Write-Host "[...] Téléchargement en cours..." -ForegroundColor Cyan

    $webClient = New-Object System.Net.WebClient

    # Suivi de la progression
    $webClient.DownloadProgressChanged += {
        param($sender, $e)
        Write-Progress -Activity "Téléchargement" `
                       -Status "$($e.ProgressPercentage)% - $([math]::Round($e.BytesReceived / 1MB, 2)) MB / $([math]::Round($e.TotalBytesToReceive / 1MB, 2)) MB" `
                       -PercentComplete $e.ProgressPercentage
    }

    # Téléchargement synchrone avec un wrapper async
    $task = $webClient.DownloadFileTaskAsync([Uri]$url, $destination)
    $task.Wait()

    Write-Progress -Activity "Téléchargement" -Completed

    if (Test-Path $destination) {
        $sizeMB = [math]::Round((Get-Item $destination).Length / 1MB, 2)
        Write-Host ""
        Write-Host "[OK] Téléchargement terminé !" -ForegroundColor Green
        Write-Host "[OK] Fichier sauvegardé : $destination ($sizeMB MB)" -ForegroundColor Green
    } else {
        Write-Host "[ERREUR] Le fichier n'a pas été créé malgré le téléchargement." -ForegroundColor Red
        exit 1
    }

} catch {
    Write-Host ""
    Write-Host "[ERREUR] Le téléchargement a échoué." -ForegroundColor Red
    Write-Host "[DETAIL] $($_.Exception.Message)" -ForegroundColor Red
    exit 1
} finally {
    if ($webClient) { $webClient.Dispose() }
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Terminé. Profite bien ! - Valris          " -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
