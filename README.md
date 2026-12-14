# FeiMa Driver Rotary Fix

**한국어** · [English](README.en.md)

FeiMa Driver의 로터리 노브 설정 파일을 고치는 Windows용 패치입니다.

| 모델 | USB ID | 수정 내용 |
| --- | --- | --- |
| **F_K6** · 6키, 노브 1개 | `VID_6D80&PID_DC81` | 노브 클릭·시계 방향·반시계 방향 설정이 빠지거나 엉뚱한 동작으로 저장되는 문제를 고칩니다. |
| **F_K16HUB** | `VID_6D83&PID_DC85` | 두 번째 노브의 회전 이름만 `CW2`·`CCW2`로 고칩니다. 저장 동작은 바꾸지 않습니다. |

## 적용 방법

1. 구매처에서 받은 **Windows용 FeiMa Driver**가 필요합니다. 실행 중이면 닫으세요.
2. [최신 패치 ZIP](https://github.com/good1662/FeiMa_Driver_Rotary_Fix/releases/latest)을 받아 압축을 풀고 `Start-Fix.cmd`를 실행하세요.
3. 모델과 `device` 폴더가 들어 있는 FeiMa Driver 폴더를 선택하고 적용하세요. 설정 JSON 하나만 수정하고 같은 위치에 `.rotary-fix.bak` 백업을 남깁니다.

### 내 키패드 확인

USB ID는 Windows가 기기를 구분하는 번호입니다. 키패드를 연결하고 **장치 관리자 → 해당 키패드의 속성 → 자세히 → 하드웨어 ID**를 여세요. 예를 들어 `HID\VID_6D80&PID_DC81&MI_00`이라고 표시되면, 가운데 `VID_6D80&PID_DC81`을 표와 비교하세요. 외형이 같아도 두 번호가 모두 일치하지 않으면 적용하지 마세요.

[Temu](https://www.temu.com/macro-programmable-keyboard-one-handed-programmable-mechanical-keyboard-rgb-hot-swicking-6-key-1-knob-backlit-keyboard-suitable-for-work-and-gaming-g-601101893900305.html)와 [CSX Keys](https://csxkeys.com/products/hcy-k006-r6)는 유사한 6키 제품의 판매 예시이며, 호환이 확인된 구매처는 아닙니다.

되돌리려면 드라이버를 닫고 백업 파일을 원래 JSON 이름으로 복원하세요. 두 모델 모두 설정 파일로 검증했으며, 이 릴리스는 실물 기기에서 재검증하지 않았습니다.

## 라이선스

이 저장소의 독립 패치와 문서는 [MIT](LICENSE)입니다. 제조사 원본 드라이버와 펌웨어는 포함하지 않으며 MIT 적용 대상이 아닙니다. 원본은 구매처에서 받으세요. [SDCX WEB HUB](https://www.sdcx-tech.com/)는 별도의 웹 설정 도구이며 이 패치의 대상이 아닙니다.

권리 관련 문제가 확인되면 해당 자료를 내립니다. [이슈](https://github.com/good1662/FeiMa_Driver_Rotary_Fix/issues)로 알려주세요.
