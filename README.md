# FeiMa Driver Rotary Fix

제가 쓰는 6키 미니 키보드에서 FeiMa Driver로 노브를 설정하면 클릭이 잡히지 않거나, 저장 뒤 다른 동작이 실행됐습니다. `F_K6.json`에서 클릭·시계 방향·반시계 방향이 서로 다른 위치에 저장되도록 바로잡은 수정입니다. 일반 키 6개와 다른 기종 설정은 건드리지 않습니다.

## F_K6 대상 기기와 구매처

- **FeiMa 설정 모델 `F_K6`**, USB **`VID_6D80&PID_DC81`**. 2×3 키 6개와 누를 수 있는 노브 1개가 달린 USB 매크로 키패드입니다.
- 판매명은 보통 **6키 1노브 USB 매크로 키보드** 또는 **6-key 1-knob USB macro keypad**입니다. [Temu 판매 예시](https://www.temu.com/macro-programmable-keyboard-one-handed-programmable-mechanical-keyboard-rgb-hot-swicking-6-key-1-knob-backlit-keyboard-suitable-for-work-and-gaming-g-601101893900305.html), [CSX Keys 유사 제품](https://csxkeys.com/products/hcy-k006-r6). 같은 외형이라도 USB ID가 다를 수 있습니다. 링크의 판매품이 이 수정과 호환된다는 뜻은 아닙니다.
- Windows 장치 관리자에서 장치의 **속성 → 자세히 → 하드웨어 ID**를 확인하세요. `F_K6HUB`와 외형만 같은 다른 USB ID에는 F_K6 패치를 적용하지 마세요.

## 적용

1. [최신 패치 ZIP](https://github.com/good1662/FeiMa_Driver_Rotary_Fix/releases/latest)을 받아 압축을 풉니다.
2. 판매처에서 받은 Windows용 **FeiMa Driver**를 닫습니다. `Start-Fix.cmd`를 더블클릭해 모델을 고르고, **`device` 폴더가 있는 `FeiMa_Driver` 폴더**를 선택합니다.
3. 적용을 누르면 설정 파일 하나만 수정하며, 바로 옆에 `.rotary-fix.bak` 백업을 남깁니다. 프로그램을 다시 열고 확인하세요.

Windows가 내려받은 스크립트를 막으면 파일 내용을 확인한 뒤, ZIP의 **속성 → 차단 해제**를 선택하고 다시 압축을 푸세요. [SDCX WEB HUB](https://www.sdcx-tech.com/)는 별도 웹 설정 도구이며 이 패치의 대상이 아닙니다.

명령줄에서는 `-Apply` 없이 확인만 할 수 있습니다.

```powershell
.\Fix-Rotary.ps1 -DriverPath 'C:\path\to\FeiMa_Driver' -Model F_K6
.\Fix-Rotary.ps1 -DriverPath 'C:\path\to\FeiMa_Driver' -Model F_K6 -Apply
```

되돌릴 때는 FeiMa Driver를 닫고 해당 백업을 원래 JSON 파일명으로 복원합니다.

## F_K16HUB: 두 번째 노브 이름 수정

USB `6D83:DC85`인 `F_K16HUB` 설정에는 두 번째 노브의 시계·반시계 방향도 첫 번째 노브와 같은 이름으로 적혀 있습니다. 이 모드에서는 두 이름만 `CW2`, `CCW2`로 바로잡습니다. 키 배치, 슬롯, 저장 값은 바꾸지 않습니다. 이 모델에 F_K6와 같은 저장 오류가 있다는 뜻은 아닙니다.

```powershell
.\Fix-Rotary.ps1 -DriverPath 'C:\path\to\FeiMa_Driver' -Model F_K16HUB -Apply
```

백업은 `device\F_K16HUB.json.rotary-fix.bak`에 생깁니다. 임시 설정 파일에서 이름만 바뀌는 것을 확인했으며, F_K16HUB 실물에서는 테스트하지 않았습니다. F_K6HUB·F_K12HUB 등 다른 모델에는 적용하지 않습니다.

원본 실행 파일, DLL, 펌웨어, 개인 프로필은 올리지 않았습니다. 공식 배포본이 아닌 독립 설정 패치입니다.
