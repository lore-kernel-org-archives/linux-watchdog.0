Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975803;
	b=2FDoZGnKorNOL0veh9pdRTXbKmK0ES5ZErUGbGyuTyAHFJ84uDfadpy8mt9n6HQ0rTRi
	 ikD5MjHbvysuWp/5UsMxtDkjyd504onBhNAEouS/3MprToG/4Mgl0kQHvLS/rmbB+QlfL
	 UrRSNzufGx9iJxGP5hhbyr9PWHnJfExV2EulSCJokQtdRTlF5J58dScOR12Ky4Pi6MKL/
	 VYWBLbOxscDzzs7cBXOxBiK3d0bMFN5xHUcHuSCboDM0XXWJB9UP8zXXfgMyMkZq9HwNm
	 2ak0IwdA6ILCcr/F7LrjDjLDbj76QfMl8M54uubdetlgmZuvWamaiXIk99pcJ1qkKXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tzu1POYoPboHvuZJtPyGvlT0PL6+hOE8mrd0w/WXql8=;
	b=JF/nq/FrGUFFlVjJMJDnAGPUukoxcGbjJztD3Ye3v1ot4jrq+O4QyiPC/gnSdaUjtY/s
	 +98XWMKQYRtuOtZT1caWA/Wv6duRTmTXPniRMWab3Y+O7GSzbhWpvoaylwruBk508uI8W
	 WuNOd2IT0vhz9910JvMxp0TVcAf0iG/RAEMApmWKqX9GWGcnRqyoTJygm7o75FqRsTjY0
	 d7EeOCqUWdIvk7JuLk3Z71dSesXsjxLwI0+k7pu/Vx3LVdObvkj4qiKDBmqbv/0EKQv/y
	 whr7tcX9gVMqm+/0KnD6F4986bkjOXOSNPjVpk7H4YLQ1YipGE7IIUYxE3VELfymOLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi+CY7Cu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AE7606A31D
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 07:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi+CY7Cu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E841F0092B;
	Fri, 11 Dec 2026 07:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796975803;
	bh=Tzu1POYoPboHvuZJtPyGvlT0PL6+hOE8mrd0w/WXql8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fi+CY7CuSMLgbhw1KGkvULk6O/JOVNYSGOn87AgRhh2nqOWbSjGo/GIzklCyuz5fg
	 LVunR4EDAeUVHi8JJqy76t4XxMBzBkcyuSwUca7byQegRN/P938xHdl7WH4ZiLYfda
	 /IbgpFQ4ox+TB08qV3oVU3Ioyr0rh7L5ZXXKmYlbv4es3qZwnlb+bdF+Yo95wHbMZz
	 0CzLCZrydCvmedS3/3TsbrhA64JkIlXMD0AN8uTOVMhW0PPrALsUPn4NshqrqfedSp
	 f5q17dYgRgr3g5I3rF/X746/zl/lA9zB/Lb8pupDbYfze+V5u3xefMzlPqdCL/DITo
	 GlNtZjoWnKM3w==
Message-ID: <sashiko-outbox-262825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] watchdog: orion: arm the pretimeout timer only
 when a pretimeout is set
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261211073929.976110-3-rosenp@gmail.com>
References: <20261211073929.976110-1-rosenp@gmail.com>
 <20261211073929.976110-3-rosenp@gmail.com>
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
Date: Fri, 11 Dec 2026 07:56:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: orion: orion_wdt_ping() can re-enable TIMER1 after
  shutdown stop
--

commit 16f66d8f29f864787bb13f4a12f597b8f1fded81
Author: Rosen Penev <rosenp@gmail.com>

watchdog: orion: arm the pretimeout timer only when a pretimeout is set

This commit changes the Orion watchdog driver to load and enable TIMER1
only when a pretimeout is configured, disabling it otherwise via a shared
helper in the ping and start paths.

> diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
> index 5125218b2d15d..74d5266096bab 100644
> --- a/drivers/watchdog/orion_wdt.c
> +++ b/drivers/watchdog/orion_wdt.c
> @@ -181,15 +181,33 @@ static int armadaxp_wdt_clock_init(struct platform_=
device *pdev,
>  	return 0;
>  }
> =20
> +/*
> + * TIMER1 provides the pretimeout. Only run it while a pretimeout is set,
> + * otherwise it expires together with the watchdog and reports a
> + * pretimeout that was never asked for. Load its counter if needed and
> + * return the TIMER1_ENABLE_BIT value for TIMER_CTRL.
> + */
> +static u32 orion_wdt_load_pretimeout(struct watchdog_device *wdt_dev)
> +{
> +	struct orion_watchdog *dev =3D watchdog_get_drvdata(wdt_dev);
> +
> +	if (!wdt_dev->pretimeout)
> +		return 0;
> +
> +	writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
> +	       dev->reg + TIMER1_VAL_OFF);
> +	return TIMER1_ENABLE_BIT;
> +}
> +
>  static int orion_wdt_ping(struct watchdog_device *wdt_dev)
>  {
>  	struct orion_watchdog *dev =3D watchdog_get_drvdata(wdt_dev);
>  	/* Reload watchdog duration */
>  	writel(dev->clk_rate * wdt_dev->timeout,
>  	       dev->reg + dev->data->wdt_counter_offset);
> -	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
> -		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
> -		       dev->reg + TIMER1_VAL_OFF);
> +	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
> +		atomic_io_modify(dev->reg + TIMER_CTRL, TIMER1_ENABLE_BIT,
> +				 orion_wdt_load_pretimeout(wdt_dev));
> =20
>  	return 0;
>  }

[Severity: Medium]
Can orion_wdt_ping() re-enable TIMER1 after the watchdog has already been
stopped during shutdown?

During shutdown or reboot, device_shutdown() calls orion_wdt_shutdown() ->
orion_wdt_stop() while userspace tasks and interrupts are still active,
without holding wd_data->lock or clearing WDOG_HW_RUNNING.  A userspace
process with /dev/watchdog open can still call watchdog_ping():

CPU0                            CPU1
device_shutdown()
  orion_wdt_shutdown()
    orion_wdt_stop()
      clear wdt & TIMER1 bits
                                watchdog_write()
                                  watchdog_ping()
                                    orion_wdt_ping()
                                      set TIMER1_ENABLE_BIT
                                        <-- watchdog is stopped

Previously orion_wdt_ping() only reloaded the counter registers, so TIMER1
stayed disabled once stopped.  With this change, a configured pretimeout
causes orion_wdt_ping() to set TIMER1_ENABLE_BIT in TIMER_CTRL while the
watchdog itself remains stopped.

If (timeout - pretimeout) elapses before interrupts are disabled later in
shutdown, orion_wdt_pre_irq() fires and triggers panic() under the panic
pretimeout governor during a clean shutdown or reboot.

Serializing TIMER_CTRL updates between orion_wdt_ping() and
orion_wdt_stop() and only setting TIMER1_ENABLE_BIT while the watchdog
enable bit is still set would avoid re-arming TIMER1 after stop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211073929.9761=
10-1-rosenp@gmail.com?part=3D2
