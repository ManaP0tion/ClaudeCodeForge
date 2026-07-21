# Load Assemblies
Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName PresentationCore
Add-Type -AssemblyName WindowsBase
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Windows.Forms

# Helper function to force UI updates in single thread
function Update-UI {
    [System.Windows.Threading.DispatcherFrame]$frame = New-Object System.Windows.Threading.DispatcherFrame
    [System.Windows.Threading.Dispatcher]::CurrentDispatcher.BeginInvoke(
        [System.Windows.Threading.DispatcherPriority]::Background,
        [Action[System.Windows.Threading.DispatcherFrame]]{ param($f) $f.Continue = $false },
        $frame
    )
    [System.Windows.Threading.Dispatcher]::PushFrame($frame)
}

# Define WPF XAML UI (Fluent/Dark Theme, English Default)
[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Claude Code One-Click Installer" Height="580" Width="520"
        Background="#121212" WindowStartupLocation="CenterScreen" ResizeMode="NoResize">
    <Window.Resources>
        <Style x:Key="ModernButton" TargetType="Button">
            <Setter Property="Background" Value="#7C3AED"/>
            <Setter Property="Foreground" Value="White"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="FontSize" Value="14"/>
            <Setter Property="FontWeight" Value="Bold"/>
            <Setter Property="Padding" Value="15,10"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border Background="{TemplateBinding Background}" CornerRadius="6">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>
        <Style x:Key="ModernTextBox" TargetType="TextBox">
            <Setter Property="Background" Value="#1E1E1E"/>
            <Setter Property="Foreground" Value="#E4E4E7"/>
            <Setter Property="BorderBrush" Value="#3F3F46"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="Padding" Value="8,5"/>
            <Setter Property="FontSize" Value="13"/>
            <Setter Property="CaretBrush" Value="White"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="TextBox">
                        <Border Background="{TemplateBinding Background}" 
                                BorderBrush="{TemplateBinding BorderBrush}" 
                                BorderThickness="{TemplateBinding BorderThickness}" 
                                CornerRadius="4">
                            <ScrollViewer x:Name="PART_ContentHost" />
                        </Border>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>
    </Window.Resources>

    <Grid Margin="20">
        <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/> 
            <RowDefinition Height="Auto"/> 
            <RowDefinition Height="Auto"/> 
            <RowDefinition Height="*"/>    
            <RowDefinition Height="Auto"/> 
        </Grid.RowDefinitions>

        <!-- 1. Header -->
        <StackPanel Grid.Row="0" Margin="0,0,0,15">
            <TextBlock Text="Claude Code Installer" FontSize="22" FontWeight="Bold" Foreground="#F4F4F5"/>
            <TextBlock Text="Automatically diagnoses and installs Claude Code on Windows." FontSize="12" Foreground="#A1A1AA" Margin="0,5,0,0"/>
        </StackPanel>

        <!-- 2. Diagnostic Card -->
        <Border Grid.Row="1" Background="#1E1E1E" BorderBrush="#27272A" BorderThickness="1" CornerRadius="8" Padding="15" Margin="0,0,0,15">
            <StackPanel>
                <TextBlock Text="System Diagnostics" FontSize="14" FontWeight="Bold" Foreground="#F4F4F5" Margin="0,0,0,10"/>
                <Grid Margin="0,3">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition Width="140"/>
                        <ColumnDefinition Width="*"/>
                    </Grid.ColumnDefinitions>
                    <TextBlock Text="Git for Windows" Foreground="#D4D4D8" FontSize="13"/>
                    <TextBlock x:Name="txtGitStatus" Grid.Column="1" Text="Diagnosing..." Foreground="#F59E0B" FontWeight="SemiBold" FontSize="13"/>
                </Grid>
                <Grid Margin="0,3">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition Width="140"/>
                        <ColumnDefinition Width="*"/>
                    </Grid.ColumnDefinitions>
                    <TextBlock Text="Node.js" Foreground="#D4D4D8" FontSize="13"/>
                    <TextBlock x:Name="txtNodeStatus" Grid.Column="1" Text="Diagnosing..." Foreground="#F59E0B" FontWeight="SemiBold" FontSize="13"/>
                </Grid>
                <Grid Margin="0,3">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition Width="140"/>
                        <ColumnDefinition Width="*"/>
                    </Grid.ColumnDefinitions>
                    <TextBlock Text="Claude Code CLI" Foreground="#D4D4D8" FontSize="13"/>
                    <TextBlock x:Name="txtClaudeStatus" Grid.Column="1" Text="Diagnosing..." Foreground="#F59E0B" FontWeight="SemiBold" FontSize="13"/>
                </Grid>
            </StackPanel>
        </Border>

        <!-- 3. API Key Input Card -->
        <Border Grid.Row="2" Background="#1E1E1E" BorderBrush="#27272A" BorderThickness="1" CornerRadius="8" Padding="15" Margin="0,0,0,15">
            <StackPanel>
                <TextBlock Text="Anthropic API Key Setup (Optional)" FontSize="14" FontWeight="Bold" Foreground="#F4F4F5" Margin="0,0,0,5"/>
                <TextBlock Text="Saves to ANTHROPIC_API_KEY user variable. Leave blank to use Web Login." FontSize="11" Foreground="#A1A1AA" Margin="0,0,0,8"/>
                <TextBox x:Name="txtApiKey" Style="{StaticResource ModernTextBox}" Height="30" Margin="0,0,0,3"/>
            </StackPanel>
        </Border>

        <!-- 4. Log Console -->
        <TextBox x:Name="txtLog" Grid.Row="3" Background="#09090B" Foreground="#3FEE90" 
                 BorderBrush="#27272A" BorderThickness="1" FontFamily="Consolas" FontSize="11" 
                 IsReadOnly="True" VerticalScrollBarVisibility="Auto" AcceptsReturn="True"
                 Padding="10" Margin="0,0,0,15">
            <TextBox.Resources>
                <Style TargetType="Border">
                    <Setter Property="CornerRadius" Value="6"/>
                </Style>
            </TextBox.Resources>
        </TextBox>

        <!-- 5. Progress and Install Button -->
        <Grid Grid.Row="4">
            <Grid.ColumnDefinitions>
                <ColumnDefinition Width="*"/>
                <ColumnDefinition Width="120"/>
            </Grid.ColumnDefinitions>
            <StackPanel VerticalAlignment="Center" Margin="0,0,15,0">
                <ProgressBar x:Name="progBar" Height="10" Background="#27272A" Foreground="#7C3AED" BorderThickness="0">
                    <ProgressBar.Resources>
                        <Style TargetType="Border">
                            <Setter Property="CornerRadius" Value="5"/>
                        </Style>
                    </ProgressBar.Resources>
                </ProgressBar>
                <TextBlock x:Name="txtProgress" Text="Ready to install" FontSize="11" Foreground="#A1A1AA" Margin="0,5,0,0"/>
            </StackPanel>
            <Button x:Name="btnInstall" Grid.Column="1" Content="Install" Style="{StaticResource ModernButton}" Height="38"/>
        </Grid>
    </Grid>
</Window>
"@

# Load XML to Window Object
$reader = New-Object System.Xml.XmlNodeReader $xaml
$window = [Windows.Markup.XamlReader]::Load($reader)

# Control Bindings
$txtGitStatus = $window.FindName("txtGitStatus")
$txtNodeStatus = $window.FindName("txtNodeStatus")
$txtClaudeStatus = $window.FindName("txtClaudeStatus")
$txtApiKey = $window.FindName("txtApiKey")
$txtLog = $window.FindName("txtLog")
$progBar = $window.FindName("progBar")
$txtProgress = $window.FindName("txtProgress")
$btnInstall = $window.FindName("btnInstall")

# Log Helper Function
function Write-Log {
    param([string]$message)
    $txtLog.AppendText("[$((Get-Date).ToString('HH:mm:ss'))] $message`r`n")
    $txtLog.ScrollToEnd()
    Update-UI
}

# Environment Path Refresh Function
function Refresh-EnvPath {
    $userProfile = [System.Environment]::GetEnvironmentVariable("USERPROFILE")
    if ($null -eq $userProfile) {
        $userProfile = [System.Environment]::GetFolderPath("UserProfile")
    }
    $localBinPath = Join-Path $userProfile ".local\bin"
    
    # 1. Update User Environment Path permanently
    $userPath = [System.Environment]::GetEnvironmentVariable("Path", "User")
    $dirty = $false
    
    if ($userPath -notlike "*$localBinPath*") {
        if ($userPath.EndsWith(";")) {
            $userPath += $localBinPath
        } else {
            $userPath += ";$localBinPath"
        }
        [System.Environment]::SetEnvironmentVariable("Path", $userPath, "User")
        $dirty = $true
    }
    
    # 2. Update current session PATH immediately
    $machinePath = [System.Environment]::GetEnvironmentVariable("Path", "Machine")
    $newPath = "$userPath;$machinePath"
    
    if ($newPath -notlike "*C:\Program Files\Git\cmd*") {
        $newPath += ";C:\Program Files\Git\cmd"
    }
    if ($newPath -notlike "*C:\Program Files\nodejs*") {
        $newPath += ";C:\Program Files\nodejs"
    }
    
    $env:Path = $newPath
    
    if ($dirty) {
        Write-Log "Success: Added Claude binary path ($localBinPath) to user environment variable PATH."
    }
}

# Dependency Check Functions
function Test-Git {
    $git = Get-Command git -ErrorAction SilentlyContinue
    if ($null -ne $git) { return $true }
    if (Test-Path "C:\Program Files\Git\cmd\git.exe") { return $true }
    return $false
}

function Test-Node {
    $node = Get-Command node -ErrorAction SilentlyContinue
    if ($null -ne $node) { return $true }
    if (Test-Path "C:\Program Files\nodejs\node.exe") { return $true }
    return $false
}

function Test-Claude {
    $claude = Get-Command claude -ErrorAction SilentlyContinue
    if ($null -ne $claude) { return $true }
    $userProfile = [System.Environment]::GetFolderPath("UserProfile")
    if (Test-Path "$userProfile\.local\bin\claude.exe") { return $true }
    return $false
}

# Initial Diagnostics
function Run-InitialDiagnostics {
    Write-Log "Starting system diagnostics..."
    
    # Check Git
    if (Test-Git) {
        $txtGitStatus.Text = "Detected"
        $txtGitStatus.Foreground = "#10B981"
        Write-Log "Git detected."
    } else {
        $txtGitStatus.Text = "Not Found (Will install)"
        $txtGitStatus.Foreground = "#EF4444"
        Write-Log "Git is not installed."
    }

    # Check Node
    if (Test-Node) {
        $nodeVer = & node -v 2>$null
        $txtNodeStatus.Text = "Detected ($($nodeVer.Trim()))"
        $txtNodeStatus.Foreground = "#10B981"
        Write-Log "Node.js detected: $nodeVer"
    } else {
        $txtNodeStatus.Text = "Not Found (Will install)"
        $txtNodeStatus.Foreground = "#EF4444"
        Write-Log "Node.js is not installed."
    }

    # Check Claude
    if (Test-Claude) {
        $txtClaudeStatus.Text = "Detected"
        $txtClaudeStatus.Foreground = "#10B981"
        Write-Log "Claude Code CLI is already installed."
    } else {
        $txtClaudeStatus.Text = "Not Found (Will install)"
        $txtClaudeStatus.Foreground = "#F59E0B"
        Write-Log "Claude Code CLI is not installed."
    }
}

# Install Main Logic
$btnInstall.Add_Click({
    $btnInstall.IsEnabled = $false
    $txtApiKey.IsEnabled = $false
    
    $progBar.Value = 5
    $txtProgress.Text = "Initializing installation..."
    Write-Log "============================================"
    Write-Log "Starting Claude Code One-Click Installation"
    Write-Log "============================================"

    # Check Winget
    $progBar.Value = 10
    $txtProgress.Text = "Checking package manager..."
    Write-Log "Checking Windows Package Manager (winget)..."
    $hasWinget = Get-Command winget -ErrorAction SilentlyContinue
    if ($null -eq $hasWinget) {
        Write-Log "Error: winget (Windows Package Manager) is not found."
        Write-Log "Please install or update Windows App Installer from the Microsoft Store."
        $btnInstall.IsEnabled = $true
        return
    }
    Write-Log "winget is available."

    # 1. Install Git
    $progBar.Value = 15
    $txtProgress.Text = "Checking Git dependency..."
    if (-not (Test-Git)) {
        $txtProgress.Text = "Installing Git for Windows..."
        Write-Log "Git not found. Starting Git installation via winget..."
        
        # Incremental progress indicators
        $progBar.Value = 20
        Write-Log "Running: winget install --id Git.Git"
        $p = Start-Process winget -ArgumentList "install --id Git.Git --silent --accept-package-agreements --accept-source-agreements" -NoNewWindow -PassThru -Wait
        
        if ($p.ExitCode -eq 0) {
            Write-Log "Success: Git installed successfully."
            $txtGitStatus.Text = "Detected"
            $txtGitStatus.Foreground = "#10B981"
        } else {
            Write-Log "Warning: Git installer returned exit code $($p.ExitCode)."
        }
    } else {
        Write-Log "Git is already installed. Skipping..."
    }
    
    $progBar.Value = 45
    $txtProgress.Text = "Refreshing environment path..."
    Refresh-EnvPath

    # 2. Install Node.js
    $progBar.Value = 50
    $txtProgress.Text = "Checking Node.js dependency..."
    if (-not (Test-Node)) {
        $txtProgress.Text = "Installing Node.js LTS..."
        Write-Log "Node.js not found. Starting Node.js LTS installation via winget..."
        
        $progBar.Value = 55
        Write-Log "Running: winget install --id OpenJS.Nodejs.LTS"
        $p = Start-Process winget -ArgumentList "install --id OpenJS.Nodejs.LTS --silent --accept-package-agreements --accept-source-agreements" -NoNewWindow -PassThru -Wait
        
        if ($p.ExitCode -eq 0) {
            Write-Log "Success: Node.js installed successfully."
            $txtNodeStatus.Text = "Detected (LTS)"
            $txtNodeStatus.Foreground = "#10B981"
        } else {
            Write-Log "Warning: Node.js installer returned exit code $($p.ExitCode)."
        }
    } else {
        Write-Log "Node.js is already installed. Skipping..."
    }
    
    $progBar.Value = 70
    $txtProgress.Text = "Refreshing environment path..."
    Refresh-EnvPath

    # 3. Install Claude Code
    $progBar.Value = 75
    $txtProgress.Text = "Installing Claude Code CLI..."
    Write-Log "Executing official PowerShell installation script for Claude Code..."
    
    try {
        $progBar.Value = 80
        $installCmd = "irm https://claude.ai/install.ps1 | iex"
        $p = Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command `"$installCmd`"" -NoNewWindow -PassThru -Wait
        
        if ($p.ExitCode -eq 0) {
            Write-Log "Success: Claude Code installed successfully."
            $txtClaudeStatus.Text = "Detected"
            $txtClaudeStatus.Foreground = "#10B981"
        } else {
            # Fallback to NPM global install
            Write-Log "Warning: Official installer failed. Falling back to NPM global installation..."
            $progBar.Value = 83
            $pNpm = Start-Process cmd -ArgumentList "/c npm install -g @anthropic-ai/claude-code" -NoNewWindow -PassThru -Wait
            if ($pNpm.ExitCode -eq 0) {
                Write-Log "Success: Claude Code installed via NPM."
                $txtClaudeStatus.Text = "Detected"
                $txtClaudeStatus.Foreground = "#10B981"
            } else {
                Write-Log "Error: Both installers failed to install Claude Code."
            }
        }
    } catch {
        Write-Log "Error: Exception occurred during Claude Code installation: $_"
    }

    $progBar.Value = 90
    $txtProgress.Text = "Applying PATH configurations..."
    Refresh-EnvPath

    # 4. Save API Key Environment Variable
    $progBar.Value = 95
    $apiKey = $txtApiKey.Text.Trim()
    if ($apiKey -ne "") {
        $txtProgress.Text = "Saving API Key..."
        Write-Log "Saving ANTHROPIC_API_KEY into user variables..."
        try {
            [System.Environment]::SetEnvironmentVariable("ANTHROPIC_API_KEY", $apiKey, "User")
            $env:ANTHROPIC_API_KEY = $apiKey
            Write-Log "Success: ANTHROPIC_API_KEY environment variable saved."
        } catch {
            Write-Log "Error: Failed to save environment variable: $_"
        }
    } else {
        Write-Log "Skipped API Key setup."
    }

    # 5. Finish
    $progBar.Value = 100
    $txtProgress.Text = "Installation Completed!"
    Write-Log "============================================"
    Write-Log "All dependencies & configurations are set!"
    Write-Log "Opening verification terminal..."
    Write-Log "============================================"

    # Start terminal
    Start-Process cmd.exe -ArgumentList "/k echo **************************************** && echo  Claude Code is successfully set up! && echo  Type 'claude' to start the assistant. && echo **************************************** && echo."
})

# Run Diagnostics on Window Load
$window.Add_ContentRendered({
    Run-InitialDiagnostics
})

# Display Window
$window.ShowDialog() | Out-Null
