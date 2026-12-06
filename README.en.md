# AI Whiteboard

繁體中文版請見 [README.md](README.md)

An AI whiteboard for K-12 teachers: it turns the content of lessons and exam papers into key points, worked solutions and illustrations in real time, drawn onto the whiteboard.

This page offers a **ready-to-run package** — **no Python, no pip, no Git required**. Download, unzip, double-click.

> Using cloud AI (Gemini / ChatGPT / Claude) needs your own API key; the app guides you through entering it on first launch. The key stays on your own computer.

---

## Demo videos

The animations below were **recorded from the actual whiteboard** (click a thumbnail for the full video):

| Exam demo | Lesson-text demo |
|---|---|
| [![Exam demo](docs/demo/考卷示範.gif)](docs/demo/考卷示範.mp4) | [![Lesson-text demo](docs/demo/課文示範.gif)](docs/demo/課文示範.mp4) |

- **Exam demo**: import an exam and project it → smart-select a question → one-click solve (full steps) → situational diagram for a math problem → polyline drag-editing → pen / highlighter notes → 3D modeling → export PDF.
- **Lesson-text demo**: import lesson text → semantic segmentation → key-point summary → illustration generated on the spot → notes and page turning.

---

## Download & install

Get the latest version from **[Releases](../../releases)** on the right.

### Lite edition (recommended, ~1 GB)

For computers **without an NVIDIA GPU**; all cloud-AI features work.

1. Download `AI虛擬白板_輕量版.zip`
2. Unzip to any folder (or a USB drive)
3. Double-click **`AI虛擬白板.exe`**

### Full edition (~8–20 GB, includes local models / PyTorch)

For computers **with an NVIDIA GPU** that want offline features such as local speech-to-text and on-device image/video generation. Because a single file exceeds the platform limit, it is split into several parts:

1. Download **all** of `AI虛擬白板_完整版.zip.001`, `.002`, `.003`… (every part is required)
2. Put all parts in the same folder
3. Double-click **`合併分卷.bat`** to join them back into one zip
4. Unzip, then double-click **`AI虛擬白板.exe`**

---

## First launch

1. An **AI settings** dialog appears, listing Gemini, ChatGPT and Claude.
2. Enter **at least one** key (each has a "how to get a key" link), pick a model, and click Start.
3. On Start the app **tests the key by connecting**; a wrong key asks you to re-enter it.
4. Tick "Remember keys" and next time it auto-fills and goes straight into the whiteboard.

---

## System requirements

- Windows 10 / 11 (64-bit)
- Cloud AI: an internet connection and at least one provider's API key
- Local models (full edition): an NVIDIA GPU recommended; without one, cloud features still work

---

## FAQ

**Do I need to install Python or packages?** No. The package bundles the Python runtime and every required library.

**Is my key uploaded anywhere?** No. It is stored (encrypted) in a settings file on your computer and only sent directly to the AI provider you chose.

**My antivirus warns about the file?** This is common for an unsigned, self-built `.exe` — choose to trust / keep it.

---

## Acknowledgements: open-source models & tools

This program integrates the following open-source projects (licenses per each project):

- **SANA-Sprint / SANA-Video** — NVIDIA, Apache-2.0: <https://github.com/NVlabs/Sana>
- **Shap-E / Shap-E img2img** (text / image → 3D) — OpenAI, MIT: <https://github.com/openai/shap-e>, <https://huggingface.co/openai/shap-e-img2img>
- **SD-Turbo / SDXL-Turbo** — Stability AI: <https://github.com/Stability-AI/generative-models>, <https://huggingface.co/stabilityai/sdxl-turbo>
- **AnimateDiff-Lightning** — guoyww / ByteDance: <https://github.com/guoyww/AnimateDiff>
- **Wan2.1-T2V** — Wan-AI, Apache-2.0: <https://huggingface.co/Wan-AI/Wan2.1-T2V-1.3B-Diffusers>
- **Hugging Face Diffusers** (model runtime): <https://github.com/huggingface/diffusers>
- **faster-whisper** (local speech-to-text) — SYSTRAN: <https://github.com/SYSTRAN/faster-whisper>
- **Breeze-ASR-25** (Chinese ASR) — MediaTek Research: <https://huggingface.co/MediaTek-Research/Breeze-ASR-25>, <https://huggingface.co/shdennlin/breeze-asr-25-ct2>
- **3D Gaussian (3DGS) viewing & interop** — SuperSplat: <https://superspl.at/editor>; compatible with `.ply` from TRELLIS <https://github.com/microsoft/TRELLIS>, LGM <https://github.com/3DTopia/LGM>, GaussianDreamer <https://github.com/hustvl/GaussianDreamer>

Cloud AI uses the official APIs of Google Gemini, OpenAI ChatGPT and Anthropic Claude (each needs its own key).

## Related research & references

The design draws on the following research in real-time speech-to-visuals, multimedia learning and AI in teaching:

1. Liu, X. B., et al. (2023). Visual Captions: Augmenting verbal communication with on-the-fly visuals. *CHI '23*. <https://doi.org/10.1145/3544548.3581566>
2. Xia, H., et al. (2023). CrossTalk: Intelligent substrates for language-oriented interaction in video-based communication and collaboration. *UIST '23*. <https://doi.org/10.1145/3586183.3606773>
3. Liao, J., et al. (2022). RealityTalk: Real-time speech-driven augmented presentation for AR live storytelling. *UIST '22*. <https://doi.org/10.1145/3526113.3545702>
4. MeetMap: Real-time collaborative dialogue mapping with LLMs in online meetings (2025). arXiv:2502.01564. <https://doi.org/10.48550/arXiv.2502.01564>
5. Instructor image-retrieval agent for answering student questions (2026). arXiv:2603.25195. <https://doi.org/10.48550/arXiv.2603.25195>
6. Nouraei Yeganeh, L., et al. (2025). STREAM (multimodal semantic transformation & personalized virtual classroom framework). *Future Internet*, 17(12), 564. <https://doi.org/10.3390/fi17120564>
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
26. Wang, & Chen (2023). Real-time ASR transcripts and lecture comprehension in online English courses. *Education and Information Technologies*. <https://doi.org/10.1007/s10639-023-11784-8>

Technical reports & policy documents:

- EEF & NFER (2024). *ChatGPT in lesson preparation – A Teacher Choices trial*. <https://www.nfer.ac.uk/publications/chatgpt-in-lesson-preparation-a-teacher-choices-trial/>
- UNESCO (2023). *Guidance for generative AI in education and research*. <https://doi.org/10.54675/EWZM9535>
- OECD (2026). *OECD Digital Education Outlook 2026*. <https://doi.org/10.1787/062a7394-en>

---

*This package is a compiled build, provided for end users to run directly.*
