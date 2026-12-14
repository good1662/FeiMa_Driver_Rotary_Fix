# FeiMa Driver Rotary Fix

**한국어** · [English](README.en.md) · [패치 다운로드](https://github.com/good1662/FeiMa_Driver_Rotary_Fix/releases/latest)

| 모델 | Windows 하드웨어 ID | 수정 내용 |
| --- | --- | --- |
| **F_K6** (6키·노브 1개) | `VID_6D80&PID_DC81` | 노브 누름·좌우 회전 설정이 잘못 저장되는 문제 수정 |
| **F_K16HUB** | `VID_6D83&PID_DC85` | 두 번째 노브의 회전 이름만 `CW2`·`CCW2`로 수정 |

**기기 확인:** 장치 관리자 → 키패드 속성 → 자세히 → 하드웨어 ID. 긴 ID에서 `VID_…&PID_…` 부분을 찾아 표와 비교하세요. 두 값이 모두 일치해야 합니다.

## 적용

1. 구매처에서 받은 Windows용 FeiMa Driver를 준비하고, 실행 중이면 닫으세요.
2. 패치 ZIP을 풀고 `Start-Fix.cmd`를 실행하세요.
3. 모델과 `device`가 들어 있는 드라이버 폴더를 선택해 적용하세요.

되돌리려면 드라이버를 닫고 `.rotary-fix.bak`을 원래 JSON 이름으로 복원하세요. 두 수정은 설정 파일에서 검증했으며, 실물 기기에서는 재검증하지 않았습니다.

유사 제품: [Temu](https://www.temu.com/macro-programmable-keyboard-one-handed-programmable-mechanical-keyboard-rgb-hot-swicking-6-key-1-knob-backlit-keyboard-suitable-for-work-and-gaming-g-601101893900305.html) · [CSX Keys](https://csxkeys.com/products/hcy-k006-r6) (호환 미확인).

패치와 문서는 [MIT](LICENSE)입니다. 제조사 드라이버·펌웨어는 포함하지 않습니다. 권리 문제는 [이슈](https://github.com/good1662/FeiMa_Driver_Rotary_Fix/issues)로 알려주세요. 확인되면 해당 자료를 내립니다.
