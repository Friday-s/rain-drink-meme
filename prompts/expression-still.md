# 喝雨水定妆照提示词

每个角色一张。挂两张参考图：`<角色图>`（长相）和 `<表情图>`（只借表情）。比例 9:16，1K。
把 `<…>` 换成你的内容（动物把 SUBJECT 的站姿改成 sitting upright, whole body in frame；眼镜、小块挑染这类细节在 PRESERVE 里写清位置）；`<角色图>` / `<表情图>` 换成平台的素材引用写法（Renoise 里是 `@material:<id>` 或 `@task:<id>`）。

## 英文（直接喂模型）

```text
USE: character costume test still for a short comedy video, 9:16 vertical.
REFERENCES: <角色图> is the identity reference: <one-line look: hair, outfit, colors>. Keep the hair, outfit, colors and rendering style exactly. <表情图> is the expression reference only: copy its exaggerated rain-drinking meme face, not its characters, outfits or scene.
SUBJECT: <the character> standing upright, waist-up to knees in frame, arms relaxed, doing the rain-drinking meme face:
- head tilted back about 70 degrees, face pointing straight up at the sky
- nose turned into a tiny upturned piggy nose
- mouth opened so wide it fills the whole face, deep red inside, no teeth
- a long pink tongue sticking out, with a thin strand of drool
- one big pure-white round eye with a thick black rim and a small black pupil on the side of the face, like a flat cartoon sticker on 3D skin
- a thin stream of raindrops falling straight into the mouth
SCENE/BACKGROUND: <outdoor place> in light rain, overcast daylight; shallow depth of field so the character stands out.
STYLE: <same rendering as the reference, e.g. high-end 3D animation CG>; only the face becomes the cartoon meme face, the body stays as rendered in the reference.
PRESERVE: hairstyle, hair color, outfit design and colors.
AVOID: any text, subtitles, logos, watermarks, extra characters, revealing clothing.
```

## 中文对照

```text
用途：喜剧短视频的角色定妆照，9:16 竖版。
参考：<角色图> 是长相参考：<一句话外观：发型、服装、配色>。发型、服装、配色和画风完全照它。<表情图> 只借表情：照它夸张的喝雨水脸，不要它的人物、衣服和场景。
主体：<角色> 站着，取景从腰到膝盖，手臂自然下垂，做喝雨水表情：
- 头向后仰约 70 度，脸朝天
- 鼻子变成朝天的小猪鼻
- 嘴张到占满整张脸，口腔深红，不露牙
- 长长的粉色舌头伸出来，挂一缕口水丝
- 脸侧一只纯白大圆眼，粗黑边、小黑瞳孔，像平面卡通贴纸贴在 3D 皮肤上
- 一串雨滴正好落进嘴里
场景：<户外地点>，细雨，阴天柔光，浅景深突出人物。
画风：<和参考图一致，比如高品质 3D 动画 CG>；只有脸变成卡通表情，身体保持参考图的画风。
保持：发型、发色、服装款式和配色。
不要：任何文字、字幕、logo、水印、多余人物、暴露的服装。
```
