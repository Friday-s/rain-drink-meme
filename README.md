# 喝雨水梗 · rain-drink-meme

一个 Claude Code / Codex skill：给两个角色，做出一条 30 秒、能直接发的「喝雨水」鬼畜梗视频。

仰头、朝天小猪鼻、占满整张脸的大嘴、长舌头、脸侧一只卡通大白眼接雨水——再配上那句「我们这一生该何去何从？」。

成片示例：<https://x.com/feri290221/status/2130640817861836843>（两个角色轮流喝，HappyWan 30 秒一次直出）

## 它帮你做什么

1. **定妆照**：每个角色一张「喝雨水脸」。五官拆成五处逐条写死，只写「仰头吐舌头」出来的只会是微微抬头卖萌。
2. **台词**：拆了 6 条爆款（1.4 万到 15.5 万播放）逐句转写，整理出大家都在用的 7 句骨架和填槽位的方法。还带一个差异化玩法：两个人轮流喝。
3. **视频**：两种拍法任选：爆款主流的「两人边走边聊、镜头前面跟拍」，或「站着切近景」。提示词都按秒写好分镜，30 秒一次生成，两人声音前后一致。
4. **后期**：一行命令烧字幕、把响度调到 -14 LUFS。
5. **发布**：文案写法和放链接的位置。

## 安装

```bash
git clone https://github.com/Friday-s/rain-drink-meme ~/.claude/skills/rain-drink-meme
```

用 Codex 的话放到 `~/.agents/skills/rain-drink-meme`。

然后在 Claude Code 里说：

```text
用喝雨水梗把 <角色A> 和 <角色B> 做一条视频
```

## 需要什么

- 能做「参考图生图」和「参考图生带对白视频」的平台。本 skill 在 [Renoise](https://renoise.ai) 上跑通（GPT Image 2.6 出定妆照，HappyWan 出 30 秒视频），提示词换平台也能用。
- 带字幕功能（libass）的 `ffmpeg`，后期脚本用；macOS 上装 `brew install ffmpeg-full`。

## 文件

| 文件 | 内容 |
|---|---|
| `SKILL.md` | 完整流程和硬规则 |
| `prompts/expression-still.md` | 定妆照提示词（中英对照） |
| `prompts/video-30s.md` | 30 秒视频提示词（中英对照） |
| `references/script-template.md` | 爆款台词骨架、笑点拆解、示例、SRT 格式 |
| `scripts/finish.sh` | 烧字幕 + 统一响度 |

## 致谢

- 喝雨水表情的单人特写完整提示词来自 [@nima2qisi2（豆苗）](https://x.com/nima2qisi2/status/2130875155706757378)。作者要求使用时注明出处、禁止售卖，本仓库不收录原文，请去原帖获取。
- 台词骨架来自这个梗在抖音的原型：《一人之下》张楚岚和宝儿姐的一段对话，以及各位二创作者。

## License

MIT（只覆盖本仓库自己写的内容；引用的原帖版权归原作者）。
