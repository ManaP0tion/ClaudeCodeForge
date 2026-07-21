# 🛠️ ClaudeCodeForge

**ClaudeCodeForge** is a sleek, lightweight, one-click native installer designed to instantly forge the **Claude Code CLI** developer environment on Windows systems. 

It diagnoses your environment, silently installs missing dependencies (Git and Node.js), configures system PATH variables, and sets up your Anthropic API Key—all wrapped inside a modern, Fluent Dark Theme GUI.

---

## ✨ Key Features

*   **⚡ Zero-Config & One-Click**: Simply double-click `setup.bat`. It handles administrator elevation (UAC) and runs the configuration automatically.
*   **🔍 Smart Diagnostics**: Scans your local PC to check if Git, Node.js, and Claude Code CLI are already installed, displaying results in real-time.
*   **📦 Silent Dependencies Installation**: Uses Windows Package Manager (`winget`) to install missing Git and Node.js LTS environments silently in the background.
*   **🛠️ Intelligent PATH Automation**: Automatically adds Claude's native binary path (`%USERPROFILE%\.local\bin`) to your User Environment Variables.
*   **🔄 Instant Session Refresh**: Merges the newly added paths into your active command shell instantly, allowing you to run `claude` without restarting your PC.
*   **🔑 API Key Integration**: Registers `ANTHROPIC_API_KEY` permanently in your system credentials (optional).
*   **🎨 Fluent Dark GUI**: A modern, responsive WPF interface designed to keep you focused.

---

## 🚀 How to Use

1.  **Clone or Download** this repository to your local PC.
2.  Double-click the **`setup.bat`** file.
3.  Click **[Yes]** when Windows asks for Administrator privileges (UAC).
4.  Once the GUI window launches:
    *   *(Optional)* Enter your **Anthropic API Key** if you wish to link your API credit wallet. Leave it blank if you prefer Web OAuth login.
5.  Click the **[Install]** button.
6.  When the progress bar reaches `100%`, a test terminal will automatically open. Type `claude` to start coding immediately!

---

## 📝 Under the Hood

### File Structure
*   **`setup.bat`**: The wrapper entry point. It handles UAC promotion, forces UTF-8 BOM encoding on the script for system compatibility, and executes the PowerShell runtime.
*   **`setup.ps1`**: The engine containing the XAML GUI definitions, dependency installer routines, and Registry environment setters.

### Clean Setup Policies
*   **`.gitignore` Included**: Prevents IDE preferences, cache logs, and accidental credentials/API keys leaks to GitHub.

---
---

# 🛠️ ClaudeCodeForge (한국어 가이드)

**ClaudeCodeForge**는 윈도우(Windows) 환경에서 **Claude Code CLI** 개발 환경을 더블클릭 한 번으로 즉시 구축(Forge)해 주는 세련되고 가벼운 원클릭 네이티브 설치 프로그램입니다. 🚀

시스템 환경을 자동으로 진단하고, 누락된 핵심 프로그램(Git, Node.js)을 백그라운드에서 조용히 설치하며, 복잡한 시스템 환경변수(PATH) 설정과 Anthropic API Key 등록까지 예쁜 다크 모드 GUI 마법사 하나로 해결해 드립니다! ✨

---

## ✨ 핵심 기능

*   **⚡ 더블클릭 한 번으로 셋업 끝**: 복잡한 환경 설정 없이 `setup.bat` 파일만 실행하면 관리자 권한(UAC) 획득부터 설정 완료까지 알아서 진행해요.
*   **🔍 스마트한 시스템 진단**: 내 PC에 Git, Node.js, Claude Code가 이미 설치되어 있는지 실시간으로 확인하고 진단 결과를 보여줍니다.
*   **📦 무인 백그라운드 의존성 설치**: 설치되지 않은 도구가 있다면 윈도우 패키지 관리자(`winget`)를 활용해 무인(Silent) 모드로 막힘없이 자동 설치합니다.
*   **🛠️ 똑똑한 환경변수(PATH) 자동 등록**: 클로드 코드가 설치되는 바이너리 경로(`%USERPROFILE%\.local\bin`)를 감지해 사용자 환경변수에 영구적으로 자동 추가해 줍니다. (더 이상 윈도우 시스템 속성을 헤매며 삽질하지 마세요!)
*   **🔄 재부팅 없는 즉시 적용**: 새로 추가된 환경 변수 경로를 현재 터미널 세션에 즉각 새로고침(Refresh)해 주므로, PC를 껐다 켜거나 창을 새로 열 필요 없이 바로 `claude` 명령어를 실행할 수 있어요!
*   **🔑 API Key 영구 설정**: 매번 입력하기 번거로운 `ANTHROPIC_API_KEY`를 시스템 환경 변수에 안전하게 영구 등록합니다 (선택 사항). 입력하지 않으면 Claude Pro 구독 기반의 웹 브라우저 로그인을 사용합니다.
*   **🎨 미려한 다크 모드 GUI 마법사**: 깔끔하고 보기 편한 윈도우 Fluent 다크 테마 디자인의 WPF UI를 제공합니다.

---

## 🚀 사용 방법

1.  이 저장소를 다운로드(Clone)하거나 압축 파일로 다운로드해 줍니다.
2.  폴더 내의 **`setup.bat`** 파일을 더블클릭해 실행합니다.
3.  관리자 권한 요청 창이 뜨면 **[예]**를 클릭해 주세요.
4.  설치기 GUI 창이 뜨면:
    *   *(선택)* Anthropic API Key가 있다면 입력창에 입력해 주세요. (없다면 그냥 비워두셔도 무방합니다.)
5.  **[Install]** 버튼을 누릅니다.
6.  설치 바가 `100%` 완료되면 작동 검증용 새 터미널 창이 자동으로 열립니다. 창에 **`claude`**를 입력하고 바로 코딩을 시작하세요! 🎉

---

## 📝 동작 아키텍처

### 파일 구성
*   **`setup.bat`**: 실행 진입점 배치 파일입니다. 관리자 권한 획득을 유도하고, 윈도우 인코딩 환경에 맞게 `setup.ps1`을 UTF-8 BOM 인코딩으로 강제 변환 후 실행하여 한글 깨짐 및 문법 해석 에러를 원천 방지합니다.
*   **`setup.ps1`**: WPF GUI 화면을 렌더링하고 실제 파일 감지, `winget` 무인 설치, 윈도우 레지스트리 환경변수 변경 등의 핵심 비즈니스 로직을 처리하는 파워쉘 스크립트입니다.

### 클린 소스코드 보존 정책
*   **`.gitignore` 포함**: 개인 설정 파일이나 임시 로그 파일, 그리고 실수로 노출될 수 있는 API Key 등의 민감한 정보가 깃허브에 커밋되지 않도록 철저히 필터링되어 있습니다.
