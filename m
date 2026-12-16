Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391237;
	b=VVX89Vw9WQdPXStxA87mY2TWCnRK7sUqbz+pEFl9oazc5sc1gXPaJTL2pvwNOnSpRiXN
	 wNt0XgY+a4jihkxFQP49C4LLY947g/9cnbMOkPOhbum+7SLYOBJwbot+Iug3EDXl8Uzq7
	 8dn4IUUi9e7b0AcnvcJRqtU7Nc6KkXLIvJMV1qvRVylA6yMCZcxb+Htrxh1YiaMJsVgxR
	 hgBbUamMCWYmdVXV15021ehK7TM04updLitLzaAaSo3i/qqykuANu6dnQCUQJbpDbslIl
	 sptGcFDFHU7wlp09XrfxgU/ZBxUMorbgakeWz6zuowQQZMpNXa3M5VYVIF1R9xnQmPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=57lYBp0D5idl+B7023gqnZIpUSP0e+9nJIGxSSnaR5o=;
	b=J5iRPFP3GEkxmTaydyB9arXRZOrIOwVQt9OQXUAS3dfePAR794lVs42fuUL24mQFq5AG
	 kR0xKA5usqezqHUyc1wZcwNkXhhhks5X/gJNEhjNP7YmxEY94XVZlo4U19cBVG795/G85
	 6CaVKllQ/nTwTpGitPvnrPbkw+bA/cSFhsYvrDroE2A0dZr/nmLNreWkb9L0lKwDdXY4O
	 5LSxJosmuVoiHecbyHAD8I0SyW2huW1O4DG8jTUZafSVXTX15AFCVMevlts821rp/SNNu
	 QG3S2LirrWDNMt19GB38LV0mBxCwU23djlIySG84/DkrC1U9crIwUzRZc+QaKW/zNew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fe9++ncJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432E5606A31D
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 03:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fe9++ncJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCC011F00936;
	Wed, 16 Dec 2026 03:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391236;
	bh=57lYBp0D5idl+B7023gqnZIpUSP0e+9nJIGxSSnaR5o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fe9++ncJ841rgstra1jAeB+r+chitPphfzv7+PKecsicrm9JnAeFkLVewFGNpRAck
	 7T6okftn1bECSpKq1tkecJYDaOnxXDgfc2UQHH7AgneYjDrFzWBFWE+/n2WFMLiep2
	 QtJuqpkrDZmWa6q7sXNyI9uH/WcbBodyAIocdW357AyEf/QtafFHpusyiN7O1LHBTW
	 KuJmJhpzw7dpxmpf6TDPZaCaezzAs9FBpU+LnYlJenctq9R93BrhxFmk9ot1C6OrSS
	 JvLp6OmO4sRyFzwLGMv2WwRhmUfCSjLtVJi+j6RwFgujM2cJP0o2eeAQc4jw2DU3gq
	 nNeD4Tv1PY6kQ==
Message-ID: <sashiko-outbox-271947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: aspeed: fit the pretimeout in the interrupt
 field
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261216030939.283441-1-zhugl3@xiaopeng.com>
References: <20261216030939.283441-1-zhugl3@xiaopeng.com>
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
Date: Wed, 16 Dec 2026 03:20:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] watchdog: aspeed: inaccurate AST2600/AST2700 field description
  in comment
--

commit d6ef7411f6aa2102e0946eca4fc82d8d08cef827
Author: Guanglei Zhu <zhugl3@xiaopeng.com>

watchdog: aspeed: fit the pretimeout in the interrupt field

This commit replaces the pretimeout clamping in aspeed_wdt_set_pretimeout()
with a check against the interrupt field mask and shift, returning -EINVAL
when the requested pretimeout does not fit.

> diff --git a/drivers/watchdog/aspeed_wdt.c b/drivers/watchdog/aspeed_wdt.c
> index 09cc4ff2bc2e1..e5c5633af5c40 100644
> --- a/drivers/watchdog/aspeed_wdt.c
> +++ b/drivers/watchdog/aspeed_wdt.c
> @@ -234,8 +234,16 @@ static int aspeed_wdt_set_pretimeout(struct watchdog=
_device *wdd,
>  	u32 s =3D wdt->cfg->irq_shift;
>  	u32 m =3D wdt->cfg->irq_mask;
> =20
> -	if (pretimeout > wdd->max_hw_heartbeat_ms / 1000)
> -		pretimeout =3D wdd->max_hw_heartbeat_ms / 1000;
> +	/*
> +	 * The pretimeout is stored in the interrupt field of the control
> +	 * register as a number of 1MHz ticks, and the field is narrower
> +	 * than the register: 20 bits on the AST2500 and 22 bits on the
> +	 * AST2600 and AST2700.  The shift and the mask below truncate
> +	 * anything wider, and the interrupt then fires much earlier than
> +	 * the user asked for.
> +	 */
> +	if (pretimeout > ((m >> s) / WDT_RATE_1MHZ))
> +		return -EINVAL;

[Severity: Low]
Is this comment (and the matching wording in the commit message) accurate
for the AST2600 and AST2700?

Both ast2600_config and ast2700_config set irq_shift =3D 0 and
irq_mask =3D GENMASK(31, 10), so the 22-bit field holds bits 31:10 of the
1MHz tick count rather than a 22-bit tick count.  The mask only drops the
low 10 bits, and (m >> s) / WDT_RATE_1MHZ allows 4294 seconds, not 4.

As written, the comment contradicts the check below it on AST2600 and
AST2700 and could mislead someone into capping those SoCs at 4 seconds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216030939.2834=
41-1-zhugl3@xiaopeng.com?part=3D1
