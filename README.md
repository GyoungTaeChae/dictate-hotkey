<div align="center">

# dictate-hotkey

**Super+G를 누르고 말하면, 지금 커서가 있는 입력창에 글자로 들어갑니다.**

</div>

Teams, 브라우저, 터미널 속 Claude Code처럼 마이크 버튼이 없는 앱에서도 말로 입력할 수 있습니다.
음성 인식은 Whisper(`large-v3-turbo`)를 내 GPU에서 돌리므로 음성이 밖으로 나가지 않습니다.

## 설치

```bash
git clone https://github.com/GyoungTaeChae/dictate-hotkey.git
cd dictate-hotkey
./install.sh
```

Linux GNOME(X11)과 NVIDIA GPU가 필요합니다. 처음 쓸 때 Whisper 모델(약 1.6 GB)을 내려받습니다.

## 사용법

1. 글을 넣을 입력창을 클릭합니다.
2. **Super+G**를 누르고 말합니다. 화면 아래 막대에 지금 말하는 내용이 미리 보이고, 말을 잠깐 쉴 때마다 입력창에 들어갑니다.
3. 끝낼 때는 둘 중 하나를 누릅니다.
   - **Enter**: 전체를 한 번 더 다듬은 뒤 Enter까지 보냅니다(메시지 전송).
   - **Super+G**: 전체를 한 번 더 다듬고 입력만 끝냅니다.

막대의 ✕를 누르면 취소합니다.

## 제거

1. 설정 → 키보드 → 사용자 단축키에서 "Dictate"를 삭제합니다.
2. 설치된 파일을 지웁니다.

```bash
rm ~/.local/bin/dictate
rm -r ~/.local/share/dictate
```
