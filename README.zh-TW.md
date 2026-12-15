# vkit

[English](./README.md) | 繁體中文

> 本文件是 [README.md](./README.md) 的中文版，內容以英文版為準。

一套用於嚴謹工程工作的 agent skill。每個任務都會對應到一個 playbook，套用有名字的原則，並在真實的成品上證明結果。有風險的改動，則交給審查小組來挑錯；在你允許的地方，審查者會來自不同廠商。

vkit 不綁定特定工具，同一套 skill 可以在 Claude Code、Codex 和 Antigravity 上執行。

## 靈感來源

vkit 的架構借自 poteto 的 [pstack](https://github.com/cursor/plugins/tree/main/pstack)（MIT 授權）：以一個 mode skill 當入口，playbook 是可以直接抄進 todo 的步驟清單，原則寫成有名字的短規則，所有 subagent 共用同一份規則檔。內容全部重寫，和 pstack 有三點不同：

- **不綁定工具。** pstack 以 Cursor 為主；vkit 是一般的 `SKILL.md` 資料夾，用連結裝進各個工具。
- **沒有設定檔。** vkit 能從 repo 推斷的就自己推斷：用哪個 forge、哪個 CLI 已登入、最近的 commit 用什麼語言。偏好則取自你的工具本來就會載入的指令檔，例如 `AGENTS.md` 或 `CLAUDE.md`。
- **Agent team，需明確開啟。** pstack 在同一個 IDE 裡混用不同廠商的模型；vkit 則是在 [herdr](https://herdr.dev) 的 pane 裡，把各自獨立的 agent CLI 組成團隊協作，而且只使用你在那台電腦上允許的 CLI。可以混用多家，例如 Claude Code、Codex、Antigravity；也可以在程式碼只能交給單一廠商的電腦上只用一家。

## 安裝

開 PR／MR 需要 `gh` 或 `glab`。vkit 可以用 plugin 安裝，也可以從 clone 下來的 repo 連結 skill。每個工具只選一種，兩種都裝的話每個 skill 會出現兩次。

### 用 plugin 安裝

這個 repo 本身就是 plugin，也是各家工具的 marketplace。它放在 [github.com/VicChen0321/vkit](https://github.com/VicChen0321/vkit)；如果是 fork，把 `VicChen0321` 換成你的帳號。

**Claude Code**

```text
/plugin marketplace add VicChen0321/vkit
/plugin install vkit@vkit
```

plugin 的 skill 會加上命名空間：`/vkit:vic-mode`、`/vkit:principle-prove-it-works`。

**Codex**

```sh
codex plugin marketplace add VicChen0321/vkit
codex plugin add vkit@vkit
```

**Antigravity**

```sh
agy plugin install https://github.com/VicChen0321/vkit
```

安裝後執行一次 `/setup-vkit`（Claude Code 是 `/vkit:setup-vkit`）。它會檢查 vkit 用到的工具；偵測到是用 plugin 安裝時，會跳過連結的步驟。

### 從 clone 安裝（開發用）

需要 `bash`、`git`、`rg`、`fd`。先 clone repo，再請你的 agent 幫你設定：

```sh
git clone <this repo> ~/src/vkit
```

```text
Read ~/src/vkit/skills/setup-vkit/SKILL.md and follow it.
```

[`setup-vkit`](./skills/setup-vkit/SKILL.md) 會檢查需要的工具、連結 skill，最後驗證結果。在 clone 裡修改後，下一個 session 就會生效，不用重新安裝。之後 pull 到新的 skill 時，再執行一次 `/setup-vkit` 就好。

如果不需要引導流程，只想連結 skill：

```sh
~/src/vkit/scripts/install.sh install
```

這個腳本會把每個 skill 連結到 `~/.agents/skills/`（Codex 直接讀這裡）；如果 `~/.claude/skills/` 和 `~/.gemini/config/skills/` 存在，也會在裡面建立對應的連結。它不會覆蓋已存在的檔案，也不會覆蓋指向別處的連結，可以重複執行。可以用 `VKIT_SKILLS_DIR` 和 `VKIT_MIRROR_DIRS` 改變目標資料夾。`scripts/install.sh uninstall` 只會移除它自己建立的連結。

## 使用

用 `/vic-mode`（Claude Code、Antigravity）或 `$vic-mode`（Codex）開始一個任務：

```text
/vic-mode 匯出作業在重試後有時會寫入重複的資料列。先重現，修好，再證明修好了。
```

vic-mode 會重述目標和能達成目標的最小改動，然後挑一個 playbook，把步驟抄進 todo list，照著做。

| Skill | 用途 |
|---|---|
| [`vic-mode`](./skills/vic-mode/SKILL.md) | 任何非小事的任務的入口。 |
| [`interrogate`](./skills/interrogate/SKILL.md) | 審查小組，只保留能用實際執行證明的問題。改動有風險時，vic-mode 也會自動啟動它。 |
| [`arena`](./skills/arena/SKILL.md) | 比稿：多個候選做同一個設計，用事先定好的評分標準挑一個當基底，再把其他候選的優點移植進去。 |
| [`agent-team`](./skills/agent-team/SKILL.md) | 在 herdr pane 裡協作的多個 agent session，各自使用獨立的 worktree，由你正在對話的 agent 協調。需明確開啟，而且只用你允許的 CLI。 |
| [`architect`](./skills/architect/SKILL.md) | 先設計再寫程式：追出改動會碰到的系統，畫兩種形狀，把選定的形狀凍結成合約，實作期間由自己掌管。 |
| [`tdd`](./skills/tdd/SKILL.md) | 在任何任務裡用測試驅動開發：從 caller 的角度先寫會失敗的測試，寫出剛好讓它通過的程式，再在全綠的狀態下整理。 |
| [`benchmark-checklist`](./skills/benchmark-checklist/SKILL.md) | 相信效能數字之前先檢驗：瓶頸在哪、兩邊有沒有調好、是否超過物理上限、有沒有錯誤、能否重現、端到端是否有意義、工作是否真的執行。 |
| [`create-verification-skill`](./skills/create-verification-skill/SKILL.md) | 為專案產生自己的驗證 skill，讓它像使用者一樣啟動、操作真正的 app 並留下證據。產生後實際跑一次，證明可用。 |
| [`reflect`](./skills/reflect/SKILL.md) | 任務結束後，提出值得記下的教訓，只套用你核准的部分。 |
| [`correct`](./skills/correct/SKILL.md) | 讓 agent 在 repo 裡反覆犯的錯不可能再發生：依序用架構、型別、檢查、測試，最後才寫成文字規則。 |
| [`unslop`](./skills/unslop/SKILL.md) | 刪掉文字裡的 AI 腔，中英文都適用。vic-mode 會套用在回覆、commit、PR 內容和文件上。 |
| [`typescript-best-practices`](./skills/typescript-best-practices/SKILL.md) | 讓編譯器擋下 bug 的 TypeScript 規則，附範例。agent 處理 .ts、.tsx 檔時會自動載入。 |
| [`setup-vkit`](./skills/setup-vkit/SKILL.md) | 安裝 vkit，或連結新 pull 下來的 skill。 |

### Playbook

| Playbook | 用途 |
|---|---|
| [investigation](./skills/vic-mode/playbooks/investigation.md) | 唯讀的問題：某個東西怎麼運作、為什麼這樣設計，或該選哪個方案。 |
| [bug-fix](./skills/vic-mode/playbooks/bug-fix.md) | 重現、找根因、修正、證明。 |
| [feature](./skills/vic-mode/playbooks/feature.md) | 新功能，先定資料形狀再寫邏輯。 |
| [refactoring](./skills/vic-mode/playbooks/refactoring.md) | 只改結構，行為保持不變。 |
| [prototype](./skills/vic-mode/playbooks/prototype.md) | 用丟棄式的實驗解決設計問題。 |
| [perf-issue](./skills/vic-mode/playbooks/perf-issue.md) | 太慢或太耗資源：先定可量測的目標和基準線，每次只改一件事再量。 |
| [hillclimb](./skills/vic-mode/playbooks/hillclimb.md) | 長期改善單一指標：量測方式先固定，每次改動不是保留就是退回，並留下決策紀錄。 |
| [runtime-forensics](./skills/vic-mode/playbooks/runtime-forensics.md) | 執行中的程式出問題，或手上已有 dump、trace 要判讀：抓取或載入、縮小範圍、診斷成因，不修。 |
| [figure-it-out](./skills/vic-mode/playbooks/figure-it-out.md) | 沒有其他 playbook 適用的大型或無人看管工作：先設計階段，每個階段當成實驗來跑，並留下決策紀錄。 |
| [multi-phase-plan](./skills/vic-mode/playbooks/multi-phase-plan.md) | 只交計畫：拆成多個 request，標出落地順序、相依關係和每一個的具體檢查方式，不寫程式。 |
| [opening-a-change](./skills/vic-mode/playbooks/opening-a-change.md) | commit 和 PR／MR。所有 playbook 最後都走這裡。 |
| [babysit](./skills/vic-mode/playbooks/babysit.md) | 把開著的 PR／MR 推到可合併狀態，支援 GitHub 和 GitLab，不會替你合併。 |
| [pause-safely](./skills/vic-mode/playbooks/pause-safely.md) | 你要求暫停時：留一個 `wip` commit 和交接筆記，讓別的 session 接手。 |
| [session-pickup](./skills/vic-mode/playbooks/session-pickup.md) | 接手別的 session 做到一半的工作，不重做已完成的部分。 |
| [worktree-cleanup](./skills/vic-mode/playbooks/worktree-cleanup.md) | 清掉做完的 worktree，不會弄丟沒 commit 或沒 push 的工作。 |

### 原則

20 條短規則，每條都是只能明確呼叫的獨立 skill，名稱是 `principle-<name>`，放在 [`skills/`](./skills/)。vic-mode 會讀任務觸發到的原則，並在回覆中說明每條原則改變了哪個決定。你可以直接呼叫，例如 `/principle-prove-it-works`（Claude Code、Antigravity）或 `$principle-prove-it-works`（Codex）；也可以在 vic-mode 執行中用名字引導，例如「apply prove-it-works：實際跑一次匯入，給我看寫進去的資料」。

- **範圍與設計：** smallest-change、foundational-thinking、converge-on-target、attack-the-premise、minimize-reader-load、build-the-lever
- **架構：** model-the-domain、boundary-discipline、type-system-discipline、treat-input-as-hostile、make-operations-idempotent、separate-before-serializing-shared-state
- **驗證：** prove-it-works、fix-root-causes、sequence-verifiable-units、test-behavior-not-implementation、explain-the-number
- **委派與後設：** guard-the-context-window、never-block-on-the-human、encode-lessons-in-structure

「只能明確呼叫」的意思是模型不會自己載入這個 skill。Claude Code 和 Antigravity 讀 frontmatter 裡的 `disable-model-invocation: true`；Codex 不理會這個欄位，改讀 `agents/openai.yaml` 裡的 `policy.allow_implicit_invocation: false`。所以每個只能明確呼叫的 skill 兩者都有。

## vic-mode 如何配合不同的 repo

vkit 沒有設定檔，依照下面的順序判斷：

| 決定 | 方式 |
|---|---|
| 自主程度 | 先看你在對話中怎麼說，再看你的指令檔（`AGENTS.md`、`CLAUDE.md` 或同類檔案）。預設：本機的可逆操作直接做。任何離開本機的動作，例如 push、PR／MR、留言，vic-mode 都會先問一次。force-push、deploy、刪資料一律停下來。 |
| Forge | `github.com` 用 `gh`；其他 host 看 `glab` 或 `gh` 哪個已登入該 host。 |
| Commit 語言 | 先看你的指令，再看 repo 最近 commit 的語言，最後用你的回覆語言。 |
| 委派 | 短小、範圍明確的工作用 subagent；長時間、可平行、你可能想觀察或介入的工作，在允許時（見下方）用 agent team。 |
| 模型 | 負責寫程式或判斷的 subagent 用 session 的模型，推理強度實作用 `high`、審查和難查的除錯用 `xhigh`；機械式工作可以用較便宜的等級。除非你要求，不會改用更貴的模型。agent team 裡的選擇則是「哪個 agent 負責哪個角色」。 |
| 審查小組 | 你要求時啟動。改動碰到並行、資料遷移、驗證授權或金流、跨模組 API 或信任邊界時，也會自動啟動。信任邊界指新的入口、授權檢查、機密或個資，碰到它的改動會多一位以攻擊者角度測試的資安審查者。審查者會分散在你允許的各家廠商；只允許一家時，則分散在不同模型。 |
| 整合 | log 查詢、metrics、知識庫、issue tracker、聊天工具，只要 session 裡有對應的 skill、MCP server 或 CLI，vic-mode 就會使用。 |

想讓某個 repo 有不同的行為，就把規則寫在那個 repo 的 `AGENTS.md`，例如「push 和開 PR 不用先問」或「commit 訊息用英文」。

### 允許 agent team

裝了某個 CLI 不代表允許使用，因為同一台電腦上可能有不能交給其他廠商的程式碼。請在每台電腦的使用者層級指令檔裡，列出 team 可以使用的 CLI，例如 `~/.agents/AGENTS.md`：

```text
# 可以混用多家的電腦
vkit agent team: claude, codex, agy

# 程式碼只能交給一家的電腦
vkit agent team: claude
```

想指定分工的話，直接用文字寫，例如「codex: tests」。沒有這一行或沒有 herdr 時，vic-mode 只會使用 subagent。

### 省量模式

如果你的方案用量比較緊，可以在同一個指令檔加這一行，或在 session 裡說「lean mode」：

```text
vkit usage: lean
```

vic-mode 仍然會委派工作，讓主 context 保持精簡。它會依工作挑模型：搜尋和跑檢查用 `haiku`，實作用 `sonnet`，審查和難查的 bug 用 `opus`（推理強度 `high`）。審查小組會縮減成一位審查者。

## 變成你自己的

- Fork 之後，把 `vic-mode` 改成你自己的 mode。
- 個人偏好（回覆語言、慣用工具）放在你自己的 agent 指令檔裡，不要放進這裡。vkit 放工程紀律，以及透過 `unslop` skill 規範的寫作紀律。
- 任務學到東西後執行 `/reflect`。它會把每條教訓分配到 vkit、你自己的指令檔或專案本身，而且優先寫成檢查，其次才是文字。要在做那個任務的 session 裡執行。用 plugin 安裝時，reflect 會把 vkit 的修改寫進你的 clone。可以在指令檔加一行像 `vkit clone: ~/src/vkit` 指定位置，沒寫的話 reflect 會問你。push 這些修改並更新 plugin 後才會生效。

## 貢獻

- skill 用英文寫，不綁定特定工具，引用其他檔案時用相對路徑。
- commit 訊息用英文：`type(scope): subject`。
- 每次 commit 前執行 `scripts/check.sh`。它會檢查 frontmatter、Codex 的 policy 檔、原則和 playbook 的索引，以及相對連結。
- 如果要避免私人字串出現在公開的 fork 裡，可以在你 clone 下來的 `.git/info/vkit-denylist` 每行列一個。這個檔案永遠不會被 commit。只要可能被公開的檔案裡出現其中任何一個字串，檢查就會失敗。

## 授權

[MIT](./LICENSE)
