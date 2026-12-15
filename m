Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352735;
	b=l/iwTiWQQ+Jc0D2/z0WV3shQQILu7NusS23pPjZxYth262Js8kdaXez64M4Q+seFdp7q
	 WBdKoTL90udr9J1IQ0vBU3IaFNI9QmbXpWlMfNKyHnf4gh6wGsHi9i1CAzN25PUwPWmxP
	 CUELwWZiCDWEellStjAfkcrABiFPXAhWL9CQYeZRIsEEvYpBLVY0IUzL3EZyztIM3Unje
	 0CEtSOeWExNuzQpMG5ywLFTxuzfAL+78LfgOXXEEiYFqFxXbd9HuJaM6EaZbzh60ZTST4
	 2zZqE/pyKwRh7ZPGbRQLBkllW/cqcLOYmU0j2J9+dEWwQ/t09kUayQ50Oul1WyRgt6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sorxLUJYpGxFObAuZpGCF4vDwSUxjTd03ZzrSzVap68=;
	b=0hJriTpsf4mcHgqEXodkxeC2heqtYAFI1/xT/CqOtm9ISab6cSGlO07bWkWU8hYzqc5S
	 daFW7irgacmWdEGwXevi02Tnx+2vDqRvbDwd+A/hOhiBXW5EFyo9wXbsuuBSK2El1bwSp
	 W6sh1cBPVZxLs3hCWTcSAq86ldtYFfD9FRYW+3Ma3EZapJgxq9aau+JKP+jCPX+yQJQ+5
	 Yijgje+G+ALO5jbhr+SWvSmG8Gc4YYJo05SZq9GZL0aU+sad+FTnXOktOz8wxA5v4VtnS
	 Pzem0ZvZPlo3if0c6aAzuDDPWmzgKqIZeKoUt4lwzw7xIE1lHhBX+rK7P7IrJKxF8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nS5Aq8u1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3767606A31F
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 16:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nS5Aq8u1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90D201F00936;
	Tue, 15 Dec 2026 16:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352734;
	bh=sorxLUJYpGxFObAuZpGCF4vDwSUxjTd03ZzrSzVap68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nS5Aq8u17pUHmGUUvKBuG1MebQ1T6Ddd9WS/5QuoZtaJYFrqpdT8yF/ESH/0di8g4
	 Rvn54lsU858HM+Rg4TFp+U8N9Iw1rRSkIx3MrDfpQyxqeN1+hQNK1vADOI8VwudKLM
	 RSY6eL3sbkOPKFz/sDqm2/S1YEt5pTCPh3K7wnLdTsihb0MI+3ddhNBDlFNPWmHwuL
	 yYLiEGOaZY6ZKiWxXIE2u4M+pMnwgErDgzAHbwoUtl4G1rlFmj6mtWgLgHuZoYGECt
	 gPpgYGgpVPJeykJEExz5hNVn7RsrRGVTBqVoLyK9VBum4ufTof9VQan7rvwquajYAB
	 E7EHMHNlldPog==
Message-ID: <sashiko-outbox-271086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/6] watchdog: w83627hf_wdt: Add minute mode counting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Louvel" <paul.louvel@bootlin.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261215-w83627hf_wdt-improvements-v6-6-5c8f4498d1aa@bootlin.com>
References: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
 <20261215-w83627hf_wdt-improvements-v6-6-5c8f4498d1aa@bootlin.com>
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
Date: Tue, 15 Dec 2026 16:38:54 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] watchdog: w83627hf_wdt: wdt_get_time() uses cached
  minute_mode flag
- [Medium] watchdog: wdt_set_time() updates control mode before timeout
  register
- [Low] watchdog: data race on minute_mode in wdt_stop() via reboot
  notifier
- [Low] watchdog: __stringify(WATCHDOG_MAX_TIMEOUT) emits literal (255 *
  60)
- [Low] watchdog: outdated w83627hf_wdt max timeout in
  watchdog-parameters.rst
--

commit 4c92bb4b90bc5b49262870ecb47c57a3d3dd968b
Author: Paul Louvel <paul.louvel@bootlin.com>

watchdog: w83627hf_wdt: Add minute mode counting

This commit adds minute-mode counting support to the w83627hf watchdog
driver, extending the maximum timeout from 255 seconds to 255 minutes.

> diff --git a/drivers/watchdog/w83627hf_wdt.c b/drivers/watchdog/w83627hf_=
wdt.c
> index 5fc8d48e4fb35..4cf97fdafce21 100644
> --- a/drivers/watchdog/w83627hf_wdt.c
> +++ b/drivers/watchdog/w83627hf_wdt.c
> @@ -41,6 +41,7 @@
> =20
>  #define WATCHDOG_NAME "w83627hf/thf/hg/dhg WDT"
>  #define WATCHDOG_TIMEOUT 60		/* 60 sec default timeout */
> +#define WATCHDOG_MAX_TIMEOUT (255 * 60)
> =20
>  enum chips { w83627hf, w83627s, w83697hf, w83697ug, w83637hf, w83627thf,
>  	     w83687thf, w83627ehf, w83627dhg, w83627uhg, w83667hg, w83627dhg_p,
> @@ -50,7 +51,8 @@ enum chips { w83627hf, w83627s, w83697hf, w83697ug, w83=
637hf, w83627thf,
>  static int timeout;			/* in seconds */
>  module_param(timeout, int, 0);
>  MODULE_PARM_DESC(timeout,
> -		"Watchdog timeout in seconds. 1 <=3D timeout <=3D 255, default=3D"
> +		"Watchdog timeout in seconds. 1 <=3D timeout <=3D "
> +				__stringify(WATCHDOG_MAX_TIMEOUT) ", default=3D"
>  				__stringify(WATCHDOG_TIMEOUT) ".");

[Severity: Low]
Will __stringify(WATCHDOG_MAX_TIMEOUT) emit the literal "(255 * 60)" in
modinfo output instead of 15300?  Defining WATCHDOG_MAX_TIMEOUT as 15300
with a comment noting 255 * 60 keeps the parameter description numeric.

[Severity: Low]
Should Documentation/watchdog/watchdog-parameters.rst also be updated?
Its w83627hf_wdt section still documents "1 <=3D timeout <=3D 255, default=
=3D60.",
which now contradicts the driver.

[ ... ]

> @@ -285,6 +290,14 @@ static int wdt_set_time(struct watchdog_device *wdog=
, unsigned int timeout)
>  		return ret;
> =20
>  	superio_select(data->sio->addr, W83627HF_LD_WDT);
> +
> +	ctrl =3D superio_inb(data->sio->addr, data->reg->control);
> +	if (data->minute_mode)
> +		ctrl |=3D WDT_CTRL_MINUTE_MODE;
> +	else
> +		ctrl &=3D ~WDT_CTRL_MINUTE_MODE;
> +
> +	superio_outb(data->sio->addr, data->reg->control, ctrl);
>  	superio_outb(data->sio->addr, data->reg->timeout, timeout);
>  	superio_exit(data->sio->addr, data->sio->cfg_leave);

[Severity: Medium]
Can clearing WDT_CTRL_MINUTE_MODE before writing data->reg->timeout cause
a premature system reset?

When the watchdog is running in minute mode with a small remaining count
(such as 1) and switches to second mode via WDIOC_SETTIMEOUT, clearing
WDT_CTRL_MINUTE_MODE changes the live counter from 1/60 Hz to 1 Hz while
the old count is still loaded.  A 1 Hz tick or preemption between the two
Super I/O writes can decrement the counter to 0 and reset the system.

Writing 0 to data->reg->timeout before updating data->reg->control
disables the counter across the mode change, and wdt_stop() can write 0
directly without touching data->reg->control.

[ ... ]

> @@ -303,6 +318,17 @@ static int wdt_stop(struct watchdog_device *wdog)
> =20
>  static int wdt_set_timeout(struct watchdog_device *wdog, unsigned int ti=
meout)
>  {
> +	struct w83627hf_data *data =3D watchdog_get_drvdata(wdog);
> +
> +	if (timeout > 255) {
> +		data->minute_mode =3D true;
> +		data->timer_val =3D DIV_ROUND_UP(timeout, 60);
> +		timeout =3D data->timer_val * 60;
> +	} else {
> +		data->minute_mode =3D false;
> +		data->timer_val =3D timeout;
> +	}
> +
>  	wdog->timeout =3D timeout;

[Severity: Low]
Is there a data race on data->minute_mode between wdt_set_timeout() and
wdt_stop() during reboot or shutdown?

wdt_probe() registers watchdog_stop_on_reboot(), and
watchdog_reboot_notifier() invokes wdt_stop() without holding wd_data->lock
while userspace ioctls may still run on another CPU:

CPU0                            CPU1
watchdog_ioctl(...)
  mutex_lock(&wd_data->lock)
  wdt_set_timeout()             watchdog_reboot_notifier()
    data->minute_mode =3D ...       wdt_stop()
                                    wdt_set_time(wdog, 0)
                                      if (data->minute_mode)  <-- data race

Having wdt_stop() write 0 directly to data->reg->timeout without reading
data->minute_mode avoids the race.

[ ... ]

> @@ -320,6 +346,8 @@ static unsigned int wdt_get_time(struct watchdog_devi=
ce *wdog)
> =20
>  	superio_select(data->sio->addr, W83627HF_LD_WDT);
>  	timeleft =3D superio_inb(data->sio->addr, data->reg->timeout);
> +	if (data->minute_mode)
> +		timeleft *=3D 60;
>  	superio_exit(data->sio->addr, data->sio->cfg_leave);

[Severity: Medium]
Can wdt_get_time() misreport the remaining time by a factor of 60 when
data->minute_mode disagrees with hardware?

wdt_probe() initializes data->minute_mode from wdd->timeout without
updating hardware, while w83627hf_init() now preserves WDT_CTRL_MINUTE_MODE
when a BIOS-started watchdog is already running.  When handle_boot_enabled
is disabled, no keepalive ping runs to sync the hardware mode, so sysfs
timeleft or WDIOC_GETTIMELEFT scales the counter with the wrong unit.

Since wdt_get_time() already has W83627HF_LD_WDT selected, it can read
WDT_CTRL_MINUTE_MODE directly from data->reg->control instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-w83627hf_w=
dt-improvements-v6-0-5c8f4498d1aa@bootlin.com?part=3D6
