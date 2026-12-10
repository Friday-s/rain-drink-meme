<div align="center">

<img src="assets/hero.jpg" alt="喝雨水梗：参考图变成喝雨水定妆照" width="100%">

# 喝雨水梗 · rain-drink-meme

**给两个角色，出一条 30 秒能直接发的「喝雨水」鬼畜梗视频。**

一个 Claude Code / Codex skill：定妆照 → 爆款台词 → 30 秒视频 → 字幕，一条龙。

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
![Claude Code skill](https://img.shields.io/badge/Claude%20Code-skill-d97757)
![Codex skill](https://img.shields.io/badge/Codex-skill-10a37f)

[成片示例](https://x.com/feri290221/status/2130640817861836843) · [快速开始](#快速开始) · [流程](#流程) · [实测效果](#实测效果) · [English](#english)

</div>

---

## 这是什么梗

仰头朝天、小猪鼻、占满整张脸的大嘴、长舌头、脸侧一只卡通大白眼，雨水直直落进嘴里——再配上一本正经的那句：**「我们这一生，该何去何从？」**

这个梗在抖音上被各家拿去套自己的角色，原型是《一人之下》张楚岚和宝儿姐的一段对话。看着简单，自己做常翻车：脸不够怪、台词观众接不上、视频里人物长相乱跑。这个 skill 把我们跑通的整套做法写成了流程，交给 Claude Code 按步骤带你做完。

**成片示例**：两个角色轮流喝雨水，HappyWan 30 秒一次直出，X 上 1.4 万播放 → [看视频](https://x.com/feri290221/status/2130640817861836843)

## 快速开始

**1. 安装**

```bash
git clone https://github.com/Friday-s/rain-drink-meme ~/.claude/skills/rain-drink-meme
```

用 Codex 的话放到 `~/.agents/skills/rain-drink-meme`。

**2. 在 Claude Code 里说一句**

```text
用喝雨水梗把 <角色A> 和 <角色B> 做一条视频
```

它会先帮你找参考图、出定妆照，每到花钱的步骤都会停下来等你确认。

**3. 需要准备**

| 需要 | 说明 |
|---|---|
| 生成平台 | 能「参考图生图」和「参考图生带对白视频」。本 skill 在 [Renoise](https://renoise.ai) 上跑通（GPT Image 2.6 出定妆照，HappyWan 出视频），提示词换平台也能用 |
| ffmpeg | 要带字幕功能（libass）。macOS：`brew install ffmpeg-full`，脚本会自动找到它 |

## 流程

```mermaid
flowchart TB
    subgraph S1[" ① 定妆（便宜，可多试） "]
        direction LR
        A[两张角色参考图] --> B[喝雨水定妆照] --> G1{你确认定妆照}
        G1 -- 不对，重出 --> B
    end
    subgraph S2[" ② 制作（视频最贵，确认后才跑） "]
        direction LR
        C[按爆款骨架写台词] --> G2{你确认台词} --> D{选拍法} --> E[30 秒视频] --> F[字幕 + 响度 + 文案]
    end
    G1 -- 可以 --> C
```

**定妆照不确认，不做视频。** 视频最贵，人物长什么样、脸怪到什么程度全看定妆照，所以这一步卡死。

### 1. 定妆照：五个部位逐条写死

只写「仰头吐舌头」，模型只会给你一张微微抬头卖萌的图。提示词把脸拆成五处：

| 部位 | 要求 |
|---|---|
| 头 | 后仰约 70 度，脸完全朝天 |
| 鼻子 | 朝天的小猪鼻 |
| 嘴 | 张到占满整张脸，口腔深红，不露牙 |
| 舌头 | 长、粉、湿，挂一缕口水丝 |
| 眼睛 | 脸侧一只平面卡通大白眼，像贴纸贴在皮肤上 |

身体、衣服、发型保持原样，只有脸变卡通——这个反差就是梗。

### 2. 台词：观众认的是这 7 句

拆了抖音 6 条爆款（1.4 万到 15.5 万播放）逐句转写，几乎都是同一套骨架：

| # | 谁 | 台词 | 怎么改 |
|---|---|---|---|
| 1 | A | 「××，我们这一生该何去何从？」 | 只换称呼 |
| 2 | B | 「不知道。」+ 一句佛系 / 答非所问 | 第二大笑点 |
| 3 | A | 「我不敢保证能保护你一辈子」 | 换成角色自己的担心 |
| 4 | B | 「这雨打脸上凉凉的，你也尝尝」 | 基本不动 |
| 5 | A | 「我想××，但麻烦像雨点一样向我砸来」 | **最大笑点：塞圈内梗** |
| 6 | B | 「想那么多干啥，先喝了再说」 | 基本不动 |
| 7 | A | 「那接下来……」→ 两人一起仰头 | 可加一句反转 |

完整拆解、笑点分析和示例见 [`references/script-template.md`](references/script-template.md)。

### 3. 视频：两种拍法任选

| 拍法 | 画面 | 适合 |
|---|---|---|
| **边走边聊**（默认） | 两人在雨里并排往前走，镜头在前面跟拍，大部分时间同框 | 想稳稳蹭梗：6 条爆款里 4 条这么拍，老观众一眼认出 |
| **站着切近景** | 站在一处，双人中景和单人近景来回切 | 想做出差异：换脸看得清，反转笑点落得住（成片示例就是这种） |

两种都有按秒写好的分镜提示词，30 秒一次生成，两人声音前后一致。

### 4. 后期：一行命令

```bash
bash scripts/finish.sh 成片.mp4 台词.srt 输出.mp4
```

烧白字黑边字幕，响度调到 -14 LUFS（抖音、X 通用）。

## 实测效果

用定妆照模板测了 5 种画风，**5 张喝雨水脸全部第一次就对**：

| 画风 | 脸 | 还是同一个角色 | 要注意 |
|---|---|---|---|
| 写实 OC（首图） | ✅ | 麻花辫、项圈、上衣、臂环都在 | 刘海的粉色挑染丢了 |
| 90 年代动漫男 | ✅ | 耳机、条纹衬衫、领带都在 | 嘴里的烟会被去掉（正常） |
| 90 年代动漫眼镜女 | ✅ | 眼镜还戴着 | — |
| 水粉画黑猫 | ✅ | 头巾保住了 | 画风被拉向 3D |
| 写实自拍照 | ✅ | 发型、毛衣都对 | — |

走样的地方和改法已经写进 [`SKILL.md`](SKILL.md)：小块颜色要写清位置，绘画类画风要加「不要 3D」，动物把站姿改成坐姿。

## 花费参考（Renoise）

| 步骤 | 规格 | 积分 |
|---|---|---|
| 定妆照 | GPT Image 2.6，1K，每张 | 14 |
| 视频 | HappyWan，720p，30 秒 | 750 |

一条视频（两张定妆照 + 一次视频）大约 780 积分。定妆照便宜，不满意就多出几张，确认后再做视频。

## 常见问题

**能用动漫、游戏里的知名角色吗？**

能，但有的平台审核会拦作品名和角色名。提示词里用外观描述代替名字（比如「银发狼耳少女」），长相交给参考图；台词里的称呼可以保留。

**一定要两个人吗？**

不一定。一人发愁、一人喝雨水是最常见的组合；两个人轮流喝更少见、更有记忆点。只想要单人特写，可以直接用豆苗的完整提示词（见致谢）。

**视频里出现了背景音乐 / 台词漏了？**

提示词已经写了「不要背景音乐」「每句照原文说」。出片后用 whisper 转写对一遍台词，漏了就重跑。

**放链接带不来量？**

链接只放在评论区，看视频的人大多刷不到。主推里至少写一句「链接在评论区👇」，或者直接把链接放在主推最后一行。

## 文件

```text
rain-drink-meme/
├── SKILL.md                        完整流程、关卡和硬规则
├── prompts/
│   ├── expression-still.md         定妆照提示词（中英对照）
│   └── video-30s.md                30 秒视频提示词，两种拍法（中英对照）
├── references/
│   └── script-template.md          爆款台词骨架、笑点拆解、示例、SRT 格式
├── scripts/
│   └── finish.sh                   烧字幕 + 统一响度
└── assets/
    └── hero.jpg                    首图
```

## 致谢

- 喝雨水表情的单人特写完整提示词来自 [@nima2qisi2（豆苗）](https://x.com/nima2qisi2/status/2130875155706757378)。作者要求使用时注明出处、禁止售卖，本仓库不收录原文，请去原帖获取。
- 台词骨架来自这个梗的原型《一人之下》张楚岚和宝儿姐的对话，以及抖音上的各位二创作者。

## English

**rain-drink-meme** is a Claude Code / Codex skill that turns any two characters into a 30-second "rain-drinking" meme video, a viral Chinese short-video format: head thrown back, tiny upturned nose, a mouth filling the whole face, a long tongue, one flat cartoon eye, rain falling straight in.

It guides the agent through: two reference images → an expression still for each character (**you approve these before any video is made**) → a 7-line dialogue skeleton taken from six viral videos → a 30-second video prompt (walking-and-talking or standing, your choice) → burned-in subtitles and loudness normalization. Prompts are bilingual (Chinese / English). Tested on [Renoise](https://renoise.ai) with GPT Image 2.6 and HappyWan; the prompts work on other platforms too.

## License

[MIT](LICENSE)：只覆盖本仓库自己写的内容。引用的原帖版权归原作者，首图人物为作者自己的原创角色。
