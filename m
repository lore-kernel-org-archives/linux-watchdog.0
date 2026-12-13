Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151265;
	b=S/jRh+w0KV+h73h0FGvZ5kqep0IN18f4G0o9L5Z7BN/EPgEhLxJNpxQjNntLMLivEILt
	 B1+RrUBAWlOyTx9h0Wi1pVAZAOcFCGU+Re4oyOLxIqYDBvTkZc7UvDoNc1uWOmCVrsEpr
	 4rbEivSeMD1p9VeB4BOjedd5PX0iNptU3do9DCrYBEOU+PTqtJgyScvlxhn+PI/OMBt6k
	 iZmED9oUDlkeIfHUij2Xm63oruGY46azor9kI0ObPu8C5MvwIgYfiadTPId3Scm9MD4s/
	 eqMF+2hcSXcgzbiI0GLzcDTpIsujrVfP1QyHZpCmtJVCE2vj0ugd9KxzbywvqP1YvVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J7dcnw3JK6SKGt5PCk4lbap4YaY+S9XeuIce3y2Sn+8=;
	b=l8Ya7B5ViLH7o/4kWwypoj8sQ8/xVtKAdIYsK7yzipXv3Hy3JMiCC+TS53iTMB68z6TY
	 bpgn80CVROVbzAWOvGpzbV1RxVg229eUM4xvPTAYnLDjfY/rbpR8ufYBCG1fr6QGBy2Z3
	 zgEDRco/1pQFxYh07CICw/faV7RtikpkrqBbH3KZp0c6VDEiQalljkWKhnK+BnGDQZWh5
	 /C7uhyF2MGa2px1NK34/7S1qlW00abe6lbjPeyKshO8W5gHC4iXshAsRKTebFRjkrSWmV
	 I3miBlhyQyKglv16ChCrchc+ue89lohHArdZA0hi2FH/M0fAXbEdzJnfrBOJ0cbCe+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxR8NbM4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48C8606A329;
	Sun, 13 Dec 2026 08:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxR8NbM4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ABB31F01565;
	Sun, 13 Dec 2026 08:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151264;
	bh=J7dcnw3JK6SKGt5PCk4lbap4YaY+S9XeuIce3y2Sn+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JxR8NbM4vMs1fDmNPeCrc4JLfhUXGuKauV1rJ1GxIHAboDNDUPMHg6G8TSj16Dc/b
	 FPcieMpNRUTyAAN3uMpTIO1JUoj5ImJBUETZVfypiHz22BEwRZWRelQGeLkBoI2KWS
	 5SS1nx987xae6S1NHd1cunPBTPl/znNUmqumPtp2kePwRi5MGxej2VXac2F3451Bxz
	 BDWMJKxWhyVGVM/zVm9Jy1MfJiF/tpgdXit0gRuLj8ie1qtwKPgd5xvKetj+57dGBi
	 6jltoe7blx085hkyhA44tnqN9MhqYYo/BgZh8cng4bYUQiGaoSGQkslXI1rc0oI+9Z
	 HFRCCb1Wp2Gfw==
Message-ID: <sashiko-outbox-266438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: watchdog: mediatek,mtk-wdt: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-wdt-v1-1-de94f8a6eba0@yahoo.com>
References: <20261213-aries-wdt-v1-1-de94f8a6eba0@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:41:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: watchdog: mt6983-wdt should not fall back to
  mt6589-wdt
--

commit 6c5fc53b0f8c6a72f81e78db9b76ba50ef824141
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: watchdog: mediatek,mtk-wdt: Add MT6983

This commit adds the mediatek,mt6983-wdt compatible string to the
MediaTek watchdog binding with mediatek,mt6589-wdt as its fallback.

> diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.=
yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
> index 55e687b4a6faf..f5840cf6657bb 100644
> --- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
> +++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
> @@ -42,6 +42,7 @@ properties:
>                - mediatek,mt2701-wdt
>                - mediatek,mt6572-wdt
>                - mediatek,mt6582-wdt
> +              - mediatek,mt6983-wdt
>                - mediatek,mt7622-wdt
>                - mediatek,mt7623-wdt
>                - mediatek,mt7629-wdt

[Severity: Medium]
Should mediatek,mt6983-wdt fall back to mediatek,mt6589-wdt?

In drivers/watchdog/mtk_wdt.c, mediatek,mt6589-wdt is bound to
mt6589_data, so mtk_wdt_probe() registers a 12-line TOPRGU reset
controller assuming MT6589's contiguous WDT_SWSYSRST bit layout.

If MT6983 has a different reset layout, this exposes the wrong reset
controller and will require deprecating the fallback later, as happened
in bfa4cf81f7d2 ("dt-bindings: watchdog: mediatek,mtk-wdt: fix mt6797
compatible").

Unless MT6983 is verified to share MT6589's reset layout, recent
Dimensity bindings such as b1153a6eb9bb ("dt-bindings: watchdog:
mediatek,mtk-wdt: Add compatible for MT6895") add the SoC to the
standalone compatible enum and match it in mtk_wdt_dt_ids with NULL data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-wdt-=
v1-1-de94f8a6eba0@yahoo.com?part=3D1
