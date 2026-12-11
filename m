Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970851;
	b=hCJ2c3NX3CdmrlTKfo3NupIF8kqlUD3gxa1faf5750S9IlMNPh3UeNT/fty/eMoEsp0u
	 M3f7a857b34uJXSRpM7QxBzYYwubfren0GJNmBimhoST1ubiyNCMvefpEQlFe0vcydNcZ
	 S38O5XyGrIUw52hORRAVgt8t9BKemp+JGYnwVqhjAd18XbFMHKyoBxJlvMIwEQRIgPvWl
	 UB9jmY9QtX6ZF3ZsOMYMvUNkXOIKL/4vx3yoBEseA7Yv+KReVYNI9BLDxCWEHC93hHzh4
	 wHvSMXEE1VfW3nJL2/80LdxUXxcPkAUScrdC8aTP+1eLZTXEoTbfVBs5q0/s/dU/+qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GUDTa+QHp4+tBGpHBLACmphP9h/4hmP2EzxXXX8HZQA=;
	b=CkoGXwFVZYtNI0WgE79DkB4KPynQ3qBw+Oj4d3R1oBu7yN6LOxgB1wGtPvuXX6Aovg02
	 yNI04WcHsS97zW/ahdicvnygVqDy0p3Vm3vlMv/nlLhC72qk5jMC86KNrjpyv3zp+Cpj6
	 39rIhw9tR9Jk0dXXOnbv8Z+mm2iAG8RwdrsDQdGrniasCwe7yLN8910IH/JsZ013Y0uB3
	 IG/CTpT3CgNGI9IbTNkqu7aEqZ55CVNOt952qDHUSPqWP8+4NC2wLxHmnVDznX6uPFvg+
	 uGWR+TdLdgfc/dsOWl4brlnwtqZmYlCDn/52KKd2YYx3rpI+XNoU2Rqma3RbAVzjVGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImZHk5L9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78DA606A680
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 06:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImZHk5L9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31BAC1F0092B;
	Fri, 11 Dec 2026 06:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970851;
	bh=GUDTa+QHp4+tBGpHBLACmphP9h/4hmP2EzxXXX8HZQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ImZHk5L9B7JuqvyBJq9B+5UiwyasjMJX59D+nUWvheGSbbXgzpzk2h5KEEoBHHMNp
	 TmNmuHXhlzNyNOHdp8smk8j8vzjojNmmdzn0ORIV3DkUf4K4K1jQB4YG98HPKlhAKZ
	 CvZr4s40oD5hH/QtC3d7vCxA8tYrqQNKI5VQhV2QcIa5mupJj4bI7IsEltqw1H8TDN
	 L0z5v+Nxf4PIWkvZUwn3fsMjK5gHPTm7Mj1WtyKdC8NlWXqz6tHR/zghfdTyGZmUwf
	 1Pfz+CQgZJzmVLq6kCSco302NGnxSvQYz+IRxbK1+nByEueWVQYGazO+yiC/RCb6Ez
	 ogQnXhV0LkHXg==
Message-ID: <sashiko-outbox-262706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/5] watchdog: orion: arm the pretimeout timer only
 when a pretimeout is set
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261211061836.888341-3-rosenp@gmail.com>
References: <20261211061836.888341-1-rosenp@gmail.com>
 <20261211061836.888341-3-rosenp@gmail.com>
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
Date: Fri, 11 Dec 2026 06:34:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: orion: start paths enable TIMER1 before status
  clear and WDT enable
--

commit f006acec880db7006358e1bb5871138dd83109f3
Author: Rosen Penev <rosenp@gmail.com>

watchdog: orion: arm the pretimeout timer only when a pretimeout is set

This commit adds a helper orion_wdt_load_pretimeout() so TIMER1 is loaded
and enabled only when a pretimeout is configured, and disabled otherwise,
across orion_wdt_ping(), armada375_start(), and armada370_start().

> diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
> index dacd29b43fc86..7f88783594e52 100644
> --- a/drivers/watchdog/orion_wdt.c
> +++ b/drivers/watchdog/orion_wdt.c
> @@ -181,15 +181,36 @@ static int armadaxp_wdt_clock_init(struct platform_=
device *pdev,
>  	return 0;
>  }
> =20
> +/*
> + * TIMER1 provides the pretimeout. Only run it while a pretimeout is set,
> + * otherwise it expires together with the watchdog and reports a
> + * pretimeout that was never asked for.
> + */
> +static void orion_wdt_load_pretimeout(struct watchdog_device *wdt_dev)
> +{
> +	struct orion_watchdog *dev =3D watchdog_get_drvdata(wdt_dev);
> +
> +	if (!(wdt_dev->info->options & WDIOF_PRETIMEOUT))
> +		return;
> +
> +	if (!wdt_dev->pretimeout) {
> +		atomic_io_modify(dev->reg + TIMER_CTRL, TIMER1_ENABLE_BIT, 0);
> +		return;
> +	}
> +
> +	writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
> +	       dev->reg + TIMER1_VAL_OFF);
> +	atomic_io_modify(dev->reg + TIMER_CTRL, TIMER1_ENABLE_BIT,
> +			 TIMER1_ENABLE_BIT);
> +}

[ ... ]

> @@ -202,17 +223,13 @@ static int armada375_start(struct watchdog_device *=
wdt_dev)
>  	/* Set watchdog duration */
>  	writel(dev->clk_rate * wdt_dev->timeout,
>  	       dev->reg + dev->data->wdt_counter_offset);
> -	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
> -		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
> -		       dev->reg + TIMER1_VAL_OFF);
> +	orion_wdt_load_pretimeout(wdt_dev);
> =20
>  	/* Clear the watchdog expiration bit */
>  	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
> =20
>  	/* Enable watchdog timer */
>  	reg =3D dev->data->wdt_enable_bit;
> -	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
> -		reg |=3D TIMER1_ENABLE_BIT;
>  	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
> =20
>  	/* Enable reset on watchdog */

[Severity: Medium]
Does calling orion_wdt_load_pretimeout() here enable TIMER1 before
TIMER_A370_STATUS is cleared and before the watchdog timer is enabled?
The same ordering change applies to armada370_start().

Both start paths run in preemptible process context (for example from
watchdog_open()), and timeout - pretimeout can be as small as 1 second.
If preempted after enabling TIMER1_ENABLE_BIT, TIMER1 counts down while
the watchdog is still stopped.

TIMER1 can then expire into orion_wdt_pre_irq() before the watchdog or
reset output is enabled, or have TIMER1_STATUS_BIT cleared by the
read-modify-write of TIMER_A370_STATUS.

Loading TIMER1_VAL_OFF before clearing TIMER_A370_STATUS and updating
TIMER1_ENABLE_BIT together with wdt_enable_bit in the single
atomic_io_modify() on TIMER_CTRL would keep both timers started
atomically.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211061836.8883=
41-1-rosenp@gmail.com?part=3D2
