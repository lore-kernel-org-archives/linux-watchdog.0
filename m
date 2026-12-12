Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047361;
	b=gIV4pKl6Kc7TA1mzHp/cEyM5C5Ui33mWA2cU3XoYjs01k5luUnQ1tHvjWA5hdwXWq38f
	 GXjXM0MQNGh6PPLCprClie3uG8sCmDp5d9QPYDrCh4mqkx9ryaaa/E8W9RQovoW26/SCb
	 st43VUreNrwVTK2UK1MI2+WzKLJXwFmd+tanedcZT37MYXT7fsiNuksytzQ96VDsDZU7h
	 iVh0tT2rN3NTBs5CcWokruiQrouds3BahRCeJlsVdjOL1camL3F34nrSapc8/irD6Rh5r
	 nTx03PDWvhDOM0Mrl0j7bG7UQO+7CiMU0l8X4taObJfR+P4cHjGmy6zjyDzmo4zvfxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oHoNGqBmSxtwazx+r2tNl4yAJC9KsLDpiUknc28o7tM=;
	b=4RMZXhlS8tzjb2SVfXFLpLmSqC6Jdlv2dLJJJM8iCT+8KzX3m1XZoxvxoUbqL/3cSKmn
	 ykVNyMR2PSSlLAumGe5T1LKcax2PPhLUnPFzwZ0CR4edwNaDxQuUZ+oKPurfHAO+e5UvW
	 inQ5H6RTmGY7NqxTwc8z4uFkqhKE7umLKKuD4xsxa9tjUsYK81230psOnRqDgW0jWNPtj
	 +1H87RtyBhPY8YKrLmg3yhy0NAVGvMGx7ePeRT59KS612BXfdtoJ5cr0mz5JxBeGcpDWJ
	 /GtLdvyoD0bPrDa9cVYdeXwyoRR4cMdY3XDkrMVWNjVrEOhS8qtQRahNbvc1st0PNvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWHFDFiT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B38606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 03:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWHFDFiT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 050311F00936;
	Sat, 12 Dec 2026 03:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797047361;
	bh=oHoNGqBmSxtwazx+r2tNl4yAJC9KsLDpiUknc28o7tM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AWHFDFiTpssuE7yEBV402IsfUgFRmOxlF7MHJ0olm4lysrZ/jcKRZQV89+Os2l0Xf
	 GIfHx/l3gjUyDXYtlCjp8SoEE3oLq/Iz4x8Kv9Si9AnmLWeFI1IGAZ1PuoK67D1vds
	 FrevRaqyzToUEfjpEyXcAmYHPtnaMlOppO83WTSOpDrbe5YWrDC6mX3uW+MJQlcJzB
	 XVgj+B1fg+2pZrHkZsOdK9PjuUKQVXxfOqB5zzBDw/4Ct9/JLtKFKVYfhEmyCnSejm
	 7Js1a0A7E1Q5uMMbBVgtDI3SexORXAiVyZfapZiobqUso5quuC8eJnOvzUXTt3/G2C
	 EMrdn2nZr0sEw==
Message-ID: <sashiko-outbox-264955@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] watchdog: booke_wdt: tell the watchdog core
 about a running watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212033346.1029423-5-rosenp@gmail.com>
References: <20261212033346.1029423-1-rosenp@gmail.com>
 <20261212033346.1029423-5-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 03:49:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: booke_wdt: e500 core keepalive interval exceeds
  WatchdogException
--

commit 28466d1fd576b41be5dd28dd00429a3483e02395
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: tell the watchdog core about a running watchdog

This commit detects an already-running Book-E watchdog across CPUs,
re-starts it uniformly, and sets WDOG_HW_RUNNING so the watchdog core
pings it until userspace opens the device.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index e4d0e3da7248f..83b63144825ed 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c

[ ... ]

> @@ -269,13 +294,23 @@ static int __init booke_wdt_init(void)
>  			booke_wdt_dev.bootstatus =3D WDIOF_CARDRESET;
>  	}
> =20
> +	/* TCR is per CPU, and a bootloader may only start it on one of them */
> +	on_each_cpu(__booke_wdt_check_running, &running, 1);
> +
>  	booke_wdt_set_timeout(&booke_wdt_dev,
>  			      min(period_to_sec(booke_wdt_period),
>  				  UINT_MAX / 1000ULL));
>  	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
>  	booke_wdt_dev.max_timeout =3D MAX_WDT_TIMEOUT;
> -	if (booke_wdt_enabled)
> +
> +	/*
> +	 * Start a running watchdog again, to set it up the same way on all
> +	 * CPUs, and let the watchdog core ping it until it is opened.
> +	 */
> +	if (booke_wdt_enabled || running) {
>  		booke_wdt_start(&booke_wdt_dev);
> +		set_bit(WDOG_HW_RUNNING, &booke_wdt_dev.status);
> +	}

[Severity: Medium]
Can setting WDOG_HW_RUNNING without max_hw_heartbeat_ms trigger spurious
WatchdogException() interrupts during boot on CONFIG_PPC_E500?

On e500, period_to_sec() computes floor(2.5 * T) as booke_wdt_dev.timeout,
where T =3D 2^(64 - period) / ppc_tb_freq is the interval between timebase =
bit
transitions.  Because max_hw_heartbeat_ms is 0, watchdog_next_keepalive()
pings every timeout_ms / 2 (~1.25 * T).

After a ping clears TSR[ENW] and TSR[WIS], the second timebase transition
fires WatchdogException() in (T, 2 * T].  Since 1.25 * T > T (e.g. at 50 MHz
with default booke_wdt_period 38, T is 1.342 s and the core pings every
1.5 s), phase drift causes two transitions to fall between pings.

WatchdogException() logs a KERN_EMERG message and clears TCR[WIE].  Because
WDOG_HW_RUNNING is set and booke_wdt_ops.ping is defined, watchdog_start()
only calls __watchdog_ping() when userspace opens /dev/watchdog and never
calls booke_wdt_start(), leaving TCR[WIE] permanently disabled.

Setting max_hw_heartbeat_ms so that the core keepalive interval stays below=
 T
would avoid firing WatchdogException() while the core is pinging the device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212033346.1029=
423-1-rosenp@gmail.com?part=3D4
