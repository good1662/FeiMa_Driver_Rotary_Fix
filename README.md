# FeiMa Driver Rotary Fix

제가 쓰는 6키 미니 키보드에서 FeiMa Driver로 노브를 설정하면 클릭이 잡히지 않거나, 저장 뒤 다른 동작이 실행됐습니다. `F_K6.json`에서 클릭·시계 방향·반시계 방향이 서로 다른 위치에 저장되도록 바로잡은 수정입니다. 일반 키 6개와 다른 기종 설정은 건드리지 않습니다.

## 대상 기기와 구매처

- **FeiMa 설정 모델 `F_K6`**, USB **`VID_6D80&PID_DC81`**. 2×3 키 6개와 누를 수 있는 노브 1개가 달린 USB 매크로 키패드입니다.
- 판매명은 보통 **6키 1노브 USB 매크로 키보드** 또는 **6-key 1-knob USB macro keypad**입니다. [Temu 판매 예시](https://www.temu.com/macro-programmable-keyboard-one-handed-programmable-mechanical-keyboard-rgb-hot-swicking-6-key-1-knob-backlit-keyboard-suitable-for-work-and-gaming-g-601101893900305.html), [CSX Keys 유사 제품](https://csxkeys.com/products/hcy-k006-r6). 같은 외형이라도 USB ID가 다를 수 있습니다. 링크의 판매품이 이 수정과 호환된다는 뜻은 아닙니다.
- Windows 장치 관리자에서 장치의 **속성 → 자세히 → 하드웨어 ID**를 확인하세요. `F_K6HUB`와 다른 USB ID는 대상이 아닙니다.

## 적용

판매처에서 받은 Windows용 **FeiMa Driver**를 압축 해제하고 프로그램을 닫습니다. [SDCX WEB HUB](https://www.sdcx-tech.com/)는 별도 웹 설정 도구이며 이 패치가 필요한 Windows 앱과는 다릅니다.

```powershell
.\Fix-Rotary.ps1 -DriverPath 'C:\path\to\FeiMa_Driver'
.\Fix-Rotary.ps1 -DriverPath 'C:\path\to\FeiMa_Driver' -Apply
```

첫 줄은 확인만 합니다. 두 번째 줄은 원본을 `device\F_K6.json.rotary-fix.bak`으로 보관하고 설정 파일 하나만 수정합니다. FeiMa Driver를 다시 열고 노브 클릭·양방향 회전에 서로 다른 동작을 지정해 저장해 보세요. 되돌릴 때는 프로그램을 닫고 백업을 `F_K6.json`으로 복원하면 됩니다.

원본 실행 파일, DLL, 펌웨어, 개인 프로필은 올리지 않았습니다. 공식 배포본이 아닌 설정 패치입니다.
