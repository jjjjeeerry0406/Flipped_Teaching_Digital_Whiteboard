# AI 虛擬白板

English version: [README.en.md](README.en.md)

一套給國中小老師上課用的 AI 虛擬白板：把課文、考卷的內容即時整理成重點、解題與插圖，畫在白板上。

本頁提供**可直接執行**的封包下載，**不需要安裝 Python、不需要 pip、不需要 Git**。下載、解壓縮、雙擊即可使用。

> 使用雲端 AI（Gemini / ChatGPT / Claude）需要你自己的 API 金鑰，第一次開啟時會引導你填入。金鑰只存在你自己的電腦上。

---

## 示範操作影片

以下動畫是**真的操作白板錄製**的（點圖可看完整影片）：

| 考卷示範 | 課文示範 |
|---|---|
| [![考卷示範](docs/demo/考卷示範.gif)](docs/demo/考卷示範.mp4) | [![課文示範](docs/demo/課文示範.gif)](docs/demo/課文示範.mp4) |

- **考卷示範**：匯入考卷自動投影 → 智慧選取框題目 → 一鍵解題（完整步驟）→ 數學題情境圖 → 折線圖拉線編輯 → 畫筆/螢光筆筆記 → 立體建模 → 匯出 PDF。
- **課文示範**：匯入課文 → 語意分段 → 課堂重點整理 → 當場生成插圖 → 筆記與換頁。

---

## 下載與安裝

請到本頁右側的 **[Releases](../../releases)** 下載最新版：

### 輕量版（建議，約 1 GB）

適合**沒有 NVIDIA 顯示卡**的電腦，雲端 AI 功能完整。

1. 下載 `AI虛擬白板_輕量版.zip`
2. 解壓縮到任一資料夾（或隨身碟）
3. 雙擊 **`AI虛擬白板.exe`**

### 完整版（約 8 GB，含本機模型 / PyTorch）

適合**有 NVIDIA 顯示卡**、想用本機語音轉寫等離線功能的電腦。因單一檔案超過平台上限，分成數個分卷：

1. 下載**全部** `AI虛擬白板_完整版.zip.001`、`.002`、`.003`…（缺一不可）
2. 把所有分卷放在同一個資料夾
3. 雙擊 **`合併分卷.bat`** 合併還原成一個 zip（或見下方手動合併）
4. 解壓縮後雙擊 **`AI虛擬白板.exe`**

---

## 第一次開啟

1. 會先跳出 **AI 設定**視窗，列出 Gemini、ChatGPT、Claude。
2. 至少填入**一個**金鑰（每一家都有「如何取得金鑰」連結），選好模型，按「開始使用」。
3. 按下「開始使用」時會**連線測試金鑰**；填錯會要求重新輸入。
4. 勾選「記住金鑰」後，下次開啟會自動帶入、直接進入白板。

---

## 系統需求

- Windows 10 / 11（64 位元）
- 雲端 AI 功能：需要可連網路，以及至少一家的 API 金鑰
- 本機模型功能（完整版）：建議有 NVIDIA 顯示卡；沒有也能用雲端功能

---

## 常見問題

**要另外裝 Python 或套件嗎？** 不用。封包已內建 Python 執行環境與所有必要套件。

**我的金鑰會被上傳嗎？** 不會。金鑰只存在你電腦上的設定檔（加密存放），只會直接送給你選的 AI 服務。

**防毒軟體跳警告？** 這是沒有數位簽章的自製 `.exe` 常見情況，請選擇信任／保留。

---

---

## 致謝：使用的開源模型與工具

本程式整合了下列開源專案，感謝各作者與團隊（授權依各專案為準）：

- **SANA-Sprint / SANA-Video** — NVIDIA，Apache-2.0：<https://github.com/NVlabs/Sana>
- **Shap-E / Shap-E img2img**（文字 / 圖片 → 3D）— OpenAI，MIT：<https://github.com/openai/shap-e> 、<https://huggingface.co/openai/shap-e-img2img>
- **SD-Turbo / SDXL-Turbo** — Stability AI：<https://github.com/Stability-AI/generative-models> 、<https://huggingface.co/stabilityai/sdxl-turbo>
- **AnimateDiff-Lightning** — guoyww / ByteDance：<https://github.com/guoyww/AnimateDiff>
- **Wan2.1-T2V** — Wan-AI，Apache-2.0：<https://huggingface.co/Wan-AI/Wan2.1-T2V-1.3B-Diffusers>
- **Hugging Face Diffusers**（模型執行框架）：<https://github.com/huggingface/diffusers>
- **faster-whisper**（本機語音轉寫）— SYSTRAN：<https://github.com/SYSTRAN/faster-whisper>
- **Breeze-ASR-25**（中文語音辨識）— MediaTek Research：<https://huggingface.co/MediaTek-Research/Breeze-ASR-25> 、<https://huggingface.co/shdennlin/breeze-asr-25-ct2>
- **3D 高斯（3DGS）檢視與互通** — SuperSplat：<https://superspl.at/editor>；相容 TRELLIS <https://github.com/microsoft/TRELLIS> 、LGM <https://github.com/3DTopia/LGM> 、GaussianDreamer <https://github.com/hustvl/GaussianDreamer> 產生的 `.ply`

雲端 AI 功能使用 Google Gemini、OpenAI ChatGPT、Anthropic Claude 的官方 API（需各自的金鑰）。

## 相關研究與參考文獻

本程式的設計參考了下列即時語音轉視覺、多媒體學習與 AI 教學的研究：

1. Liu, X. B., et al. (2023). Visual Captions: Augmenting verbal communication with on-the-fly visuals. *CHI '23*. <https://doi.org/10.1145/3544548.3581566>
2. Xia, H., et al. (2023). CrossTalk: Intelligent substrates for language-oriented interaction in video-based communication and collaboration. *UIST '23*. <https://doi.org/10.1145/3586183.3606773>
3. Liao, J., et al. (2022). RealityTalk: Real-time speech-driven augmented presentation for AR live storytelling. *UIST '22*. <https://doi.org/10.1145/3526113.3545702>
4. MeetMap: Real-time collaborative dialogue mapping with LLMs in online meetings (2025). arXiv:2502.01564. <https://doi.org/10.48550/arXiv.2502.01564>
5. Instructor image-retrieval agent for answering student questions (2026). arXiv:2603.25195. <https://doi.org/10.48550/arXiv.2603.25195>
6. Nouraei Yeganeh, L., et al. (2025). STREAM（多模態教材語意轉換與個人化虛擬教室框架）. *Future Internet*, 17(12), 564. <https://doi.org/10.3390/fi17120564>
7. Liu, et al. (2026). Designing multimodal human–computer interaction for K–12 learning. *Int. J. Human–Computer Interaction*. <https://doi.org/10.1080/10447318.2026.2616662>
8. Tokida, S., et al. (2026). Design and evaluation of a photorealistic AI virtual peer in elementary collaborative classroom. *CHI '26*. <https://doi.org/10.1145/3772318.3791450>
9. Istrate, O. (2026). Generative AI and multimodal pedagogy. *Frontiers in Education*, 11. <https://doi.org/10.3389/feduc.2026.1828953>
10. Yang, A., et al. (2022). Chinese CLIP: Contrastive vision-language pretraining in Chinese. arXiv:2211.01335. <https://doi.org/10.48550/arXiv.2211.01335>
11. Zala, A., et al. (2024). DiagrammerGPT: Generating open-domain, open-platform diagrams via LLM planning. *COLM 2024*. <https://doi.org/10.48550/arXiv.2310.12128>
12. Mayer, R. E. (2020). *Multimedia learning* (3rd ed.). Cambridge University Press. <https://doi.org/10.1017/9781316941355>
13. Noetel, M., et al. (2022). Multimedia design for learning: An overview of reviews with meta-meta-analysis. *Review of Educational Research*, 92(3), 413–454. <https://doi.org/10.3102/00346543211052329>
14. A meta-analysis of Richard Mayer's multimedia learning research (2025). Elsevier. <https://par.nsf.gov/biblio/10637927>
15. Schmidt, et al. (2025). When more isn't better: Evidence for an instructional equivalence hypothesis in multimedia design. *Frontiers in Psychology*, 16. <https://doi.org/10.3389/fpsyg.2025.1718397>
16. Cooper, G., & Tang, K.-S. (2024). Pixels and pedagogy: Examining science education imagery by generative AI. *J. Science Education and Technology*. <https://doi.org/10.1007/s10956-024-10104-0>
17. Lee, G. (2025). AI generates stereotypical images of scientists but can also detect them. arXiv:2504.19005. <https://doi.org/10.48550/arXiv.2504.19005>
18. Kestin, G., et al. (2025). AI tutoring outperforms in-class active learning: An RCT. *Scientific Reports*, 15, 17458. <https://doi.org/10.1038/s41598-025-97652-6>
19. Bastani, H., et al. (2025). Generative AI without guardrails can harm learning. *PNAS*, 122(26), e2422633122. <https://doi.org/10.1073/pnas.2422633122>
20. De Simone, M. E., et al. (2025). From chalkboards to chatbots: Nigeria (World Bank WP 11125). <https://doi.org/10.1596/1813-9450-11125>
21. Wang, R. E., et al. (2024). Tutor CoPilot: A human-AI approach for scaling real-time expertise. arXiv:2410.03017. <https://doi.org/10.48550/arXiv.2410.03017>
22. Henkel, O., et al. (2024). Effective and scalable math support: AI-tutor in Ghana. arXiv:2402.09809. <https://doi.org/10.48550/arXiv.2402.09809>
23. Wang, J., & Fan, W. (2025). The effect of ChatGPT on students' learning performance, perception, and higher-order thinking. *Humanities and Social Sciences Communications*, 12. <https://doi.org/10.1057/s41599-025-04787-y>
24. Taneja, Singh, & Goel (2026). Impact of multimodal and conversational AI on learning outcomes and experience. arXiv:2604.02221. <https://doi.org/10.48550/arXiv.2604.02221>
25. Tombolini, E., et al. (2025). The impact of AI-generated multimedia on learning and information retention. *Italian J. Educational Technology*, 33(3), 27–41. <https://doi.org/10.17471/2499-4324/1490>
26. Wang, & Chen (2023). 線上英語課程中即時語音辨識逐字稿對講課理解的影響. *Education and Information Technologies*. <https://doi.org/10.1007/s10639-023-11784-8>

技術報告與政策文件：

- EEF & NFER (2024). *ChatGPT in lesson preparation – A Teacher Choices trial*. <https://www.nfer.ac.uk/publications/chatgpt-in-lesson-preparation-a-teacher-choices-trial/>
- UNESCO (2023). *Guidance for generative AI in education and research*. <https://doi.org/10.54675/EWZM9535>
- OECD (2026). *OECD Digital Education Outlook 2026*. <https://doi.org/10.1787/062a7394-en>

---

*本封包為編譯後版本，提供一般使用者直接執行使用。*

