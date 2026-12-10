# 30 秒视频提示词

4 张参考图：`<A正常>` `<A喝雨水>` `<B正常>` `<B喝雨水>`。9:16，720p，30 秒，开声音。
把台词换成第 3 步写好的版本，时间点按台词长短调整（中文约每秒 4–5 个字）。

## 英文（直接喂模型）

```text
A 30-second vertical comedy clip in <rendering style, e.g. high-end 3D animation CG>. Two characters stand <place> in light rain and chat while taking turns doing the rain-drinking meme face.

References:
- <A正常>: the <A description>'s normal look — <face, hair, outfit>. Called "A" below.
- <A喝雨水>: A's rain-drinking meme face and the scene look: head tilted back 70 degrees, tiny upturned piggy nose, huge deep-red mouth filling the face, long pink tongue with a drool strand, one big white round cartoon eye with a thick black rim on the side of the face, rain falling into the mouth; <place>, light rain, overcast daylight.
- <B正常>: the <B description>'s normal look — <face, hair, outfit>. Called "B" below.
- <B喝雨水>: B's rain-drinking meme face, same exaggerated features.
Rule for the whole clip: whoever is speaking has a normal face; whoever is not speaking tilts the head back into the rain-drinking meme face. Faces switch instantly and comically.

0-4s: medium two-shot, A on the left, B on the right, both in the rain-drinking meme face. A drops the head to a normal face, heavy and solemn, and says in Mandarin: "<台词1>" B keeps drinking rain.
4-8s: close-up of B. B drops to a normal face, calm, says in Mandarin: "<台词2>" then snaps back into the rain-drinking face.
8-11.5s: close-up of A, normal face, low and serious: "<台词3>" then tilts back into the rain-drinking face.
11.5-15s: medium two-shot. B drops to a normal face and says sweetly: "<台词4>" then tilts back too; both drink rain side by side.
15-20s: close-up of A, normal face, deep worry: "<台词5>"
20-23s: close-up of B, normal face, carefree: "<台词6>" then snaps back into the rain-drinking face.
23-25.5s: medium two-shot. A starts to say: "<台词7>" and gives up mid-sentence; both tilt their heads back at the same moment and hold.
25.5-30s: same two-shot, both holding the rain-drinking face. Without lowering the head, mouth still open, B mumbles: "<反转1>" A, also head back, mumbles: "<反转2>" Hold on the two of them.

Voices: A — <age, pitch, mood>; B — <age, pitch, mood>. Speak every line exactly as written, with mouth movement matching the speaker.
Continuity: same faces, hair and costumes in every shot; same place and rain.
Sound: only the dialogue, steady light rain and distant ambience. No background music at all.
No subtitles, no on-screen text, no logos, no watermarks.
```

## 中文对照

```text
30 秒竖屏喜剧短片，<画风>。两个角色站在 <地点>，细雨中聊天，轮流做喝雨水表情。

参考：
- <A正常>：A 的正常长相（脸、发型、服装），下文称 A。
- <A喝雨水>：A 的喝雨水脸和场景基调：头后仰 70 度、朝天小猪鼻、占满脸的深红大嘴、带口水丝的长粉舌、脸侧一只粗黑边卡通大白眼、雨落进嘴里；<地点>，细雨，阴天。
- <B正常>：B 的正常长相，下文称 B。
- <B喝雨水>：B 的喝雨水脸，同样夸张。
全片规则：谁说话谁是正常脸，不说话的仰头喝雨水，变脸要突然、好笑。

0–4 秒：双人中景，A 左 B 右，都在喝雨水。A 低头恢复正常脸，沉重严肃地说：「台词1」，B 继续喝。
4–8 秒：B 近景，恢复正常脸，淡定地说：「台词2」，说完立刻仰头。
8–11.5 秒：A 近景，低沉认真：「台词3」，说完仰头。
11.5–15 秒：双人镜头，B 恢复正常脸，甜甜地说：「台词4」，说完也仰头，两人并排喝。
15–20 秒：A 近景，满脸发愁：「台词5」
20–23 秒：B 近景，满不在乎：「台词6」，说完仰头。
23–25.5 秒：双人镜头，A 开口：「台词7」，话没说完，两人同时仰头定住。
25.5–30 秒：同一双人镜头，两人都仰着头。B 不低头、张着嘴含糊地说：「反转1」，A 也仰着头含糊地说：「反转2」。镜头停在两人身上。

配音：A <年龄、音高、情绪>；B <年龄、音高、情绪>。每句照原文说，口型对上说话的人。
连贯：每个镜头脸、发型、服装一致；地点和雨一致。
声音：只有对白、细雨声和远处环境音，完全不要背景音乐。
不要字幕、文字、logo、水印。
```
