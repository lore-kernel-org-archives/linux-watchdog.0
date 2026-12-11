Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985925;
	b=D5r86n17L3HktwqseX/v9jEPNniLun3rOqT6FfQpnIIauZhIloPvHIDURaV9MGjjOeco
	 Lkig9HfLkP+GxJsXgAK0R2ywtaIEFteZFSrYucKvZ4pYgOaZVK3yfi57DhLjWJmPzG7uG
	 4DZGPdiJbIXwvMb410Gm9yXB2DNtfoypovzLZ04upMadJvd4JLfgUpZR8waGUowCiEnyl
	 bEbtFTmrG6MRbSHdgoutOTApmeJf7H/rJeIQgZQS0hqtx/zUljCRnYf29iEULoeROoP8C
	 geoTdP7gG6fFqbBM3ZXFU/V3iw9ll7kprJp5/vXJ56ziVbXAFqZhIay389XhVCKkRGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h9WwpPjtMdDQw0AhT1fIwlWRuPz1nGUhokfCI+mR41E=;
	b=OC6V5yTW/HNyq5Vw9vOoVPJKKX8T9gJFpIjI8yM+SUZ45428tPyMwrL4yjw2FkzTHQDE
	 LxYoFeACvX9MiscktaFMgl2ou9PA9h1AQ0cr1DYTZwx2UpDH6IvqyXYOzmJCgzndPbaz1
	 p/mCSUJmXDlDELjRizBr3Q+mW6PkoHtH+5fXoCTxkSxrAGuTJXFD89ii0T8GceHecEM8R
	 9UGLWlKLCKwRhHzZsh1ijLx41RTBfyirOj8pJGl/wRdJZr9wxXk38QVlqg0NfR+O1baPW
	 ltsqqUy/R/DlaTByw02jQIe2115THYY1y0FcyDMJl94e5g9qUphTELIHbuZYyfTR4aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfJA7GVQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC769606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 10:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfJA7GVQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75FD71F0093B;
	Fri, 11 Dec 2026 10:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985924;
	bh=h9WwpPjtMdDQw0AhT1fIwlWRuPz1nGUhokfCI+mR41E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nfJA7GVQeXhS+eg0RLlpWt8NVdo0WDLd6Y8ybIsvPC7VOLg3VkUOJ+0l8oWDQ3EDR
	 44XK3iUS10MLP1OU4axAI53YQZDSJUVMIst3K0DS+DkaoSIpLPkeTjiLV4vaj9nCvE
	 QAHQxJMKrj89lS4aId7DSG3XvhEd+GqAJsybkUSxeIxM6b8huzMBQqWj6By88Lr6MJ
	 80i1gBGFugHWmtKO5FtnkfzBzdVLB9L57tfQWGJM9YC1C8/m3e9wgx6PkQ9LeqNKxh
	 sTLkMBa3H8K6oDdkm2CC8/93qg2FmQwYaQMiQiWyYLud+D5rg0sSBLQPiNIC7fMYKo
	 KE+qWQfHnlG2g==
Message-ID: <sashiko-outbox-263142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: aspeed: bound the pretimeout before scaling
 it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261211101656.1859897-1-zhugl3@xiaopeng.com>
References: <20261211101656.1859897-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 10:45:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] watchdog: aspeed: aspeed_wdt_set_pretimeout() clamps to reload
  value
- [High] watchdog: aspeed: aspeed_wdt_set_pretimeout() shift overflows
  on AST2500
- [Low] watchdog: aspeed: missing Fixes trailer for commit 9ec0b7e06835
--

commit 292f9d5cd14073ae62b45a2f4c1910161cb8426c
Author: Liu Chao <liuc63@xiaopeng.com>

> watchdog: aspeed: bound the pretimeout before scaling it
>
> The driver stores the pretimeout of the watchdog in a 32 bit register
> field as a number of 1MHz ticks:
>
>     u32 actual =3D pretimeout * WDT_RATE_1MHZ;
>
> The pretimeout comes from user space, and the core only checks that it
> stays below the timeout of the watchdog. The timeout itself may be as
> large as UINT_MAX / 1000 seconds, because the driver advertises
> max_hw_heartbeat_ms. Multiplying such a value by 1000000 overflows the 32
> bit type, and the truncated value is programmed into the hardware.
>
> Bound the pretimeout by the maximum that can be scaled without
> overflowing, the same way aspeed_wdt_set_timeout() bounds the timeout.
>
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

[Severity: Low]
This looks like a bug fix for aspeed_wdt_set_pretimeout().  Should this
include:

  Fixes: 9ec0b7e06835 ("watchdog: aspeed: Enable pre-timeout interrupt")

> diff --git a/drivers/watchdog/aspeed_wdt.c b/drivers/watchdog/aspeed_wdt.c
> index 13e3b80f61b03..2d9dd818bd2d2 100644
> --- a/drivers/watchdog/aspeed_wdt.c
> +++ b/drivers/watchdog/aspeed_wdt.c
> @@ -229,10 +229,14 @@ static int aspeed_wdt_set_pretimeout(struct watchdo=
g_device *wdd,
>  				     unsigned int pretimeout)
>  {
>  	struct aspeed_wdt *wdt =3D to_aspeed_wdt(wdd);
> -	u32 actual =3D pretimeout * WDT_RATE_1MHZ;
> +	u32 actual;
>  	u32 s =3D wdt->cfg->irq_shift;
>  	u32 m =3D wdt->cfg->irq_mask;
> =20
> +	if (pretimeout > wdd->max_hw_heartbeat_ms / 1000)
> +		pretimeout =3D wdd->max_hw_heartbeat_ms / 1000;
> +
> +	actual =3D pretimeout * WDT_RATE_1MHZ;
>  	wdd->pretimeout =3D pretimeout;
>  	wdt->ctrl &=3D ~m;
>  	if (pretimeout)

[Severity: High]
Should aspeed_wdt_set_pretimeout() return -EINVAL for out-of-range values
instead of clamping pretimeout to wdd->max_hw_heartbeat_ms / 1000?

Unlike set_timeout(), where the watchdog core heartbeat worker extends
virtual timeouts beyond the hardware maximum, there is no worker to extend
hardware pretimeouts.  WDIOC_SETPRETIMEOUT also does not pass the clamped
value back to userspace, and the watchdog API requires returning -EINVAL.

When userspace sets both timeout and pretimeout above 4294s,
WDT_RELOAD_VALUE is capped at 0xfff13d80 ticks while AST2600/AST2700
programs 0xfff13c00, firing a pretimeout interrupt 384 us after every
start or ping (and panicking if the panic pretimeout governor is active).

[Severity: High]
Can ((actual << s) & m) still overflow on AST2500 even with this new
bound?

On AST2500, ast2500_config uses irq_shift =3D 12 and
irq_mask =3D GENMASK(31, 12).  That 20-bit field holds at most 0xfffff ticks
(1 second at 1 MHz).

For any pretimeout >=3D 2, including the clamped 4294s maximum, shifting
actual left by 12 discards the upper bits and writes a truncated threshold
(about 81.3 ms for 4294s) while wdd->pretimeout reports the unshifted
value.  The check needs to bound against (m >> s) / WDT_RATE_1MHZ.

The commit message also states the pretimeout is stored in a 32 bit
register field, whereas AST2500 uses 20 bits and AST2600/AST2700 use 22
bits (GENMASK(31, 10)).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101656.1859=
897-1-zhugl3@xiaopeng.com?part=3D1
