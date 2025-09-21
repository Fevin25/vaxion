#!/usr/bin/env pwsh

# Auto-handle Django migrations with automatic responses
Write-Host "Starting automatic Django migrations..." -ForegroundColor Green

# Function to run makemigrations with automatic responses
function Run-MakeMigrations {
    $process = Start-Process -FilePath "python" -ArgumentList "manage.py", "makemigrations" -PassThru -NoNewWindow -RedirectStandardInput -RedirectStandardOutput -RedirectStandardError
    
    # Send automatic responses
    $process.StandardInput.WriteLine("1")  # For unique field handling
    $process.StandardInput.WriteLine("1")  # For one-off default
    $process.StandardInput.WriteLine("")   # Press Enter for timezone.now
    $process.StandardInput.Close()
    
    $process.WaitForExit()
    return $process.ExitCode
}

# Function to run migrate
function Run-Migrate {
    $result = & python manage.py migrate 2>&1
    return $LASTEXITCODE
}

# Try makemigrations
Write-Host "Running makemigrations..." -ForegroundColor Yellow
$makeResult = Run-MakeMigrations

if ($makeResult -eq 0) {
    Write-Host "Makemigrations successful!" -ForegroundColor Green
    
    # Try migrate
    Write-Host "Running migrate..." -ForegroundColor Yellow
    $migrateResult = Run-Migrate
    
    if ($migrateResult -eq 0) {
        Write-Host "Migration successful!" -ForegroundColor Green
    } else {
        Write-Host "Migration failed!" -ForegroundColor Red
    }
} else {
    Write-Host "Makemigrations failed!" -ForegroundColor Red
}

Write-Host "Migration process completed." -ForegroundColor Blue