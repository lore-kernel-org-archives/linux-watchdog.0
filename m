Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010243;
	b=md/nNunnZxuwfBesHhEV0veJpBi/40nHU3RgCUKlbaWVc4oDH46MQ44q5S8eIOYBMyt2
	 igFr/UVmRJL8MB+phUfcS407IDa0YH6nl/Dfb+NIM4wB2pwUwgo3ldhLihvgc789tSZ7B
	 orac3U+np9TcG+F4EnQE/2CP22L28MAu4Ogj1KBwDSky5ShPhcHtCmbC4PFM/0iI1Kv3E
	 TcWsw8Aw/7dwrK5z14ROPP6ogAYmPGLmymPsEFAPGM8p1vBPm2CLQ25aSEsPtphUQIbP2
	 d6hCgr4sH5wZ+HVztwcj07eYU6t6N+qm1WAiFi81rDvBMF3hfSrGqzwIGr479g/vuIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010243;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XGkzUkUy62+0sJ7wFr49NL1xPxVMCqs1K4Td2N8KLuQ=;
	b=uVk85RUsNhzz5Caks1wWDx1/G1a4gjn/TXq5lsO9dWTne0V1gQVdirzuACYQjy6v6AjR
	 FeJWfnyO+QjXG4kyeQxAgme7NhWYApSNg+/UWDmPTaq99LUumuGeGxdKJCDxsm+TjtosK
	 04FgswW9au7zG3DgkSZ5mojZFe81boaayNczBOyK0iQo+wizgPOsbXifiqJqJN5iBJ4q7
	 1U3Gu0q0L9k1H1WTjBt6pklL9ei4TcKJKP1jeSRKkQrhlGf2yFbyUV0tnK/C5Oxv7/4gK
	 eXZWam2Q8Kk88dZFxnkNvGtoY6M4DjMJkDYqRdKYTHPyAhQ78dxthyMpwz0+0edmYbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvFrIfLl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5699606A31A;
	Wed, 23 Dec 2026 07:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvFrIfLl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 189E91F000D9;
	Wed, 23 Dec 2026 07:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010243;
	bh=XGkzUkUy62+0sJ7wFr49NL1xPxVMCqs1K4Td2N8KLuQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SvFrIfLlUgJ+0PFoH6HPMyRboKPlTl35yGJjL4+AAkj6u13q2tIMdczX4Z0TEMHvT
	 8JOlWl07DLKt4zF1i4qifA1pg+vw+Eizak7d8s9kE+nFK5vLME+Q9o+otoqjCitV5P
	 ccH8W1E1CWs5pevcX7qs22jdTJSQf9flOmsMt8RWSidiGXVXFJYKY/74fi0gkUI+aF
	 WQE7Pef5BH2938ub+Xyaqa88f2fVTRjwwBE+p0hmRwnDPLg/AZ1ceQawPI+2A2yUGR
	 5Y6BWmiB3BzVnuqc3rA8XQu7/aOeqSHlhl/6qs1lMqnALaFbh2LG8mM9ZNnsioWW0m
	 a4TJ/NvwtQHhA==
Message-ID: <sashiko-outbox-285714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] dt-bindings: watchdog: add MT7629 TOPRGU resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryder Lee" <ryder.lee@mediatek.com>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <b23e1be5668180e06eb9e769328f2e7a64c440ea.1798009238.git.ryder.lee@mediatek.com>
References: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
 <b23e1be5668180e06eb9e769328f2e7a64c440ea.1798009238.git.ryder.lee@mediatek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 07:17:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: watchdog: dropping mt7629 fallback breaks DT ABI
  and dtbs_check
--

commit 84a4b2374dd2f1a62e51cbd8b23803b06107f8de
Author: Ryder Lee <ryder.lee@mediatek.com>

dt-bindings: watchdog: add MT7629 TOPRGU resets

This commit moves mediatek,mt7629-wdt from the mt6589-wdt fallback list to =
the
standalone compatible list in the MediaTek watchdog binding and adds MT7629
TOPRGU reset IDs to the reset header.

> diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.=
yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
> index f9b725592c27c..4ca1c0b9dd5f4 100644
> --- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
> +++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
> @@ -24,6 +24,7 @@ properties:
>            - mediatek,mt6589-wdt
>            - mediatek,mt6735-wdt
>            - mediatek,mt6795-wdt
> +          - mediatek,mt7629-wdt
>            - mediatek,mt7986-wdt
>            - mediatek,mt7988-wdt
>            - mediatek,mt8167-wdt
> @@ -40,7 +41,6 @@ properties:
>                - mediatek,mt6797-wdt
>                - mediatek,mt7622-wdt
>                - mediatek,mt7623-wdt
> -              - mediatek,mt7629-wdt
>                - mediatek,mt8127-wdt
>                - mediatek,mt8173-wdt
>                - mediatek,mt8188-wdt

[Severity: Medium]
Does removing mediatek,mt7629-wdt from the mediatek,mt6589-wdt fallback
list break dtbs_check and DT ABI backwards compatibility?

arch/arm/boot/dts/mediatek/mt7629.dtsi still declares both
"mediatek,mt7629-wdt" and "mediatek,mt6589-wdt" on watchdog@10212000, so
that node and existing deployed MT7629 DTBs no longer match either branch
of compatible's oneOf.

Because drivers/watchdog/mtk_wdt.c matches mediatek,mt7629-wdt directly in
mtk_wdt_dt_ids[] and OF matching evaluates compatible strings in DT order,
keeping mediatek,mt6589-wdt as the fallback already selects mt7629_data
with all 13 resets while remaining compatible with older kernels.

Keeping mediatek,mt7629-wdt in the fallback items list avoids this
regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cc09e1bfb22d9a78df9=
7889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com?part=3D2
