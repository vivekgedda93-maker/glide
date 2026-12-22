# Glide: your own "control my computer" assistant

Glide is a small floating panel for **Windows and macOS**. Say or type what you want done, and Claude looks at your screen and uses the mouse and keyboard to do it. You can watch each step as it happens. It's a personal take on the idea behind ChatGPT Skydive, built on Claude's computer-use tools.

Examples:
- "Open Chrome and find the weather in Accra tomorrow"
- "Make a new folder on my Desktop called Invoices and move every PDF into it"
- "Open Notepad and write a shopping list: eggs, rice, plantain"

## Claude API access (both systems)

Either run `ant auth login` (browser sign-in with a Claude Console account at platform.claude.com), or create an API key there. This is separate from a claude.ai subscription, and you pay per use.

## Windows setup (once)

1. Install **Python 3.11 or newer** from https://www.python.org/downloads/. On the first installer screen, tick **"Add python.exe to PATH"**.
2. Unzip Glide (for example to `Documents\glide`) and double-click **`setup.bat`**.
3. If you're using an API key, open PowerShell and run the line below, then sign out of Windows and back in:
   ```powershell
   setx ANTHROPIC_API_KEY "sk-ant-..."
   ```
4. Make sure the microphone is allowed: Settings → Privacy & security → Microphone → turn on **"Let desktop apps access your microphone"**.

**Start it:** double-click **`glide.bat`**. If nothing appears, use **`glide-debug.bat`** instead. It keeps a window open that shows any error.

Windows notes:
- Glide can't click **User Account Control** ("Do you want to allow this app…") prompts. Windows blocks that on purpose, so it will ask you to click them.
- Glide also can't control apps that run as Administrator, unless you start `glide.bat` as Administrator too.
- Display scaling (125% or 150% on a laptop) is handled automatically.
- If Windows Defender SmartScreen warns about the `.bat` files, click "More info" → "Run anyway". They are plain text files that you can open in Notepad and read.

## macOS setup (once)

1. In Terminal, in this folder, run:
   ```bash
   ./setup.sh
   ```
2. If you're using an API key, add `export ANTHROPIC_API_KEY=sk-ant-...` to `~/.zshrc`.
3. In System Settings → Privacy & Security, turn on Terminal under **Accessibility**, **Screen Recording**, **Microphone** and **Input Monitoring**. Then reopen Terminal.

**Start it:**
```bash
./glide.sh
```

## Using it

- **Type** a request in the box and press Enter, or
- **Speak:** click **Talk** (🎙 on Mac), or press **ctrl+alt+space** from anywhere (ctrl+option+space on Mac). Speak, then click **Done** or press the hotkey again.
- **Stop** the current task with the Stop button, **ctrl+alt+.** (ctrl+option+. on Mac), or by slamming the mouse into any screen corner (an emergency stop).
- **New chat** clears the conversation. Until you press it, Glide remembers what you said earlier, so "now do the same for the Downloads folder" works.

When Glide finishes, it reads a short summary aloud.

## Settings (environment variables)

| Variable | Default | Meaning |
|---|---|---|
| `GLIDE_EFFORT` | `medium` | `low` is faster and cheaper; `high` is more careful on hard tasks |
| `GLIDE_MODEL` | `claude-opus-5-5` | The Claude model to use |
| `GLIDE_SPEAK` | `1` | Set to `0` to turn off spoken replies |
| `GLIDE_MAX_STEPS` | `80` | Maximum model turns per request |

On Windows: `setx GLIDE_EFFORT low`, then restart Glide. On Mac: `GLIDE_EFFORT=low ./glide.sh`.

## Safety

Glide uses your real computer and your logged-in accounts.
- It asks before anything irreversible, such as sending, buying, deleting, or submitting forms. It won't type passwords or card numbers itself.
- Watch it while it works, and keep the Stop hotkey handy.
- Don't point it at web pages or emails you don't trust. Text on screen could try to trick it.
- Screenshots go to Anthropic's API so Claude can see your screen. Close anything private first.
- Voice is transcribed by Google's free web speech service. If you'd rather not send audio there, type instead (on Windows, **win+H** dictates into the text box).

## Cost

Each step sends a screenshot. A simple task usually costs a few cents. Long tasks with many steps cost more.
