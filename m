Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352580;
	b=Et3fRSzivggccf21wJx2YJbKrL32f7pdxM06sdjjmSjVRel8zTwcoWJkEM6g5jxakykg
	 yYcC6CK/JbDp7derqg2ANxVav+Y4FxrCUKR5/nljBBna1y5qxYddEz9DnbGeWxpzlhoyL
	 2mLgyS2BDhwSVmyneQpENUzC6gyz7YHJGGWi0rpZsE5Hs3u9eVC2DCNMew40adxIT7+Ny
	 x1lp8xU3gh34Rk/AUcQu+HXIiaT/yDynbcqM53QrZvqxGFtH2FDJqMrIzh9tkU3GSVaWs
	 57h0/oNd6M66Aomep1kz5hXtxAZSZoaXQUYQ0na8X84FI5uomCB0jsDdLfdJeqNJytA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352580;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WDcPB+CuukMe3oj8PMBEKBNEVTSY4/VA58HdBnx51GU=;
	b=Y3sVC2J2JRqGQuPxqPxULvrt4CYBtQxvoIXK+fiJNRD9HiJzjac/DsAwH52DV/AlF/+x
	 +o1q+6yrRhZsBNOMEIbLGp4zp4aPoIw+FMIpF/DH2VZeiqf4a4FENAzzBmZknODTMAU+X
	 wktPblRwu56UyJMuqw1MDE88XMHMU49SyCf9xAFmueXSIkGhlzf4xpOaX9X5LLQm6fXik
	 pFlzIXRkp7uhEw93PWWB/01b/EK/cz6q06H4VxTYPwZbXmVefNuL0KSiJYgixlar3DHkm
	 HRPBeUCfQS7LyF8vWVD6wU/1PRNw8vKXA1GYS/32ajkIisDlxoyF4Y0qTmUaU962mCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRJG5aQr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50C0606A327
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 16:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRJG5aQr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4B41F01564;
	Tue, 15 Dec 2026 16:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352580;
	bh=WDcPB+CuukMe3oj8PMBEKBNEVTSY4/VA58HdBnx51GU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oRJG5aQr/OnhWTi20+LIFQCS/QEt/iFplObRsH0RYcBdf7Yn4BN1dPXmtEBuy8H8q
	 YMyLtPUhoN4Ahg9uQxXGLvBURYw/nHgc1MHcWnAIPfrabepbvhNhty6OQqvKIhCM+5
	 d36YPOeXUPpW/SZmXCmSJvfZIphEgPecb38FutXBLLELWd8iUQNe2PlaC7JSGW77FR
	 pJzFD0ARCsSolIdYj3KYvaKF+Oro6wzVH1eOTtF7rgU8TI5nNZHGe6ZFLO4tfLgLCO
	 dJ9+Up51UpXlnR4BEJd6evMyvtq63ZQwxSJk9Fwri270k4+fG9wQ393YPRUTmSOi+0
	 oi6GEuDdybPpg==
Message-ID: <sashiko-outbox-271079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/6] watchdog: w83627hf_wdt: Remove manual watchdog
 refresh
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Louvel" <paul.louvel@bootlin.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261215-w83627hf_wdt-improvements-v6-5-5c8f4498d1aa@bootlin.com>
References: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
 <20261215-w83627hf_wdt-improvements-v6-5-5c8f4498d1aa@bootlin.com>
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
Date: Tue, 15 Dec 2026 16:36:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] watchdog: w83627hf_wdt: removing early_disable breaks ABI and
  boot stop
- [Medium] watchdog: w83627hf_init() clears minute mode without
  refreshing timeout
--

commit b2ab0ec9c88bfa71cbdd27f561b66c8749bbff64
Author: Paul Louvel <paul.louvel@bootlin.com>

watchdog: w83627hf_wdt: Remove manual watchdog refresh

This commit removes the early_disable module parameter and the manual
timeout refresh from w83627hf_init(), relying on WDOG_HW_RUNNING and the
watchdog core keepalive ping instead.

> diff --git a/drivers/watchdog/w83627hf_wdt.c b/drivers/watchdog/w83627hf_=
wdt.c
> index 58b2e14cd534d..5fc8d48e4fb35 100644
> --- a/drivers/watchdog/w83627hf_wdt.c
> +++ b/drivers/watchdog/w83627hf_wdt.c
> @@ -59,10 +59,6 @@ MODULE_PARM_DESC(nowayout,
>  		"Watchdog cannot be stopped once started (default=3D"
>  				__stringify(WATCHDOG_NOWAYOUT) ")");
> =20
> -static int early_disable;
> -module_param(early_disable, int, 0);
> -MODULE_PARM_DESC(early_disable, "Disable watchdog at boot time (default=
=3D0)");
> -
>  /*
>   *	Kernel methods.
>   */

[Severity: High]
Does removing early_disable break userspace ABI and boot-time watchdog
stopping?

early_disable has been a module parameter since commit be281588d0bb
("watchdog: w83627hf_wdt: Add early_disable module parameter").  Dropping
it makes modprobe fail with -ENOENT whenever /etc/modprobe.d passes
early_disable, preventing the driver from loading.

Setting WDOG_HW_RUNNING also does not replace early_disable=3D1, which
stopped a BIOS-enabled watchdog until userspace opened /dev/watchdog.
With WDOG_HW_RUNNING set, watchdog_cdev_register() keeps the hardware
armed and pins the module with __module_get().

If handle_boot_enabled is false or open_timeout expires in
watchdog_worker_should_ping(), the machine will now reset where
early_disable=3D1 previously kept the watchdog stopped.

> @@ -260,17 +256,8 @@ static int w83627hf_init(struct watchdog_device *wdo=
g, enum chips chip)
>  	}
> =20
>  	t =3D superio_inb(data->sio->addr, data->reg->timeout);
> -	if (t !=3D 0) {
> -		if (early_disable) {
> -			pr_warn("Stopping previously enabled watchdog until userland kicks in=
\n");
> -			superio_outb(data->sio->addr, data->reg->timeout, 0);
> -		} else {
> -			pr_info("Watchdog already running. Resetting timeout to %d sec\n",
> -				wdog->timeout);
> -			superio_outb(data->sio->addr, data->reg->timeout, wdog->timeout);
> -			set_bit(WDOG_HW_RUNNING, &wdog->status);
> -		}
> -	}
> +	if (t !=3D 0)
> +		set_bit(WDOG_HW_RUNNING, &wdog->status);
> =20
>  	t =3D superio_inb(data->sio->addr, data->reg->control) &
>  	    ~(WDT_CTRL_MINUTE_MODE | WDT_CTRL_RISING_EDGE_KBD_RESET);

[Severity: Medium]
Can clearing WDT_CTRL_MINUTE_MODE without reloading data->reg->timeout
cause a premature reset during boot?

If the BIOS armed the watchdog in minute mode with a small counter value,
clearing WDT_CTRL_MINUTE_MODE without rewriting data->reg->timeout shrinks
the remaining time by 60x.

watchdog_cdev_register() only arms the keepalive timer when
handle_boot_enabled is true, and runs it asynchronously via hrtimer and
kworker.  When handle_boot_enabled is false, wdt_start() never refreshes
data->reg->timeout, leaving the 60x-shortened countdown active.

The later commit "watchdog: w83627hf_wdt: Add minute mode counting" in
this series stops clearing WDT_CTRL_MINUTE_MODE in w83627hf_init(), but
this commit breaks bisectability unless the timeout is still refreshed or
WDT_CTRL_MINUTE_MODE is left untouched here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-w83627hf_w=
dt-improvements-v6-0-5c8f4498d1aa@bootlin.com?part=3D5
