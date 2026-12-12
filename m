Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113073;
	b=uJSkH8FvW2vbcEWe9AY9yXoVloCwuawybADRgcWCoHfaiVSD1N+VT2uRj5EFFQpvt4Cl
	 2tTSonXieTBhltNZaIkGIL6fzqtHcdLN8Finm8OF6hmQ3/4+jptGsIqsgH5nLQv0ACCq0
	 Xi4vkz0bINKw8ADDT/lW9XTy82mgQpS2S8lERoBvw2yCG8uWFcb6xnlyI5ZTBRZxT4C4n
	 JsvM/1hIpqYpGlRI96IGtSYKqtsBcJWkMMR3/Pq+fIkYqGf8q/2eRQWz6pWplY9yCRdkI
	 FkDtQzDjQ1nECGgjYIxoED8vbxt7dh7cWhRT1BcAAAYug10Q9dHESIV7SNWQKi6+lWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zrkHrRf3ZHJyXfLfrRDGPK5mgAd2pQQYeAe+gqvnEdI=;
	b=3VctqK1YyghHbChHva45jG1aZJ1t1BRBCsSavmFs8UJic3PTVRW30/vkhNcOMgLjPhfl
	 zPs0X+hQEU0WJzNjF2nIN37lWzylV16HHMvppmCCiebur71KOK8I7DMGldpP6IlfvSSWC
	 9D19+8TmiFaOcyxtOXF7jqPcOeWo1qZN1+qVPINfDpEYZMImSKoQMiuclu03qJ3HHSAMh
	 QTy0GdApvx3vIpW/vOaj64JSbYQWISWJ87f35OsPEZywAaiKbD5QngSNRBuYltnvVXrpN
	 eWOw7gBgBrKkUpHEg/JCFW2byw6hsj3ZbcR+weSiF1mm4KCFT6sRqMChOkaAPsLtW7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/m28iVy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7B5606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 22:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/m28iVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4C91F00936;
	Sat, 12 Dec 2026 22:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113073;
	bh=zrkHrRf3ZHJyXfLfrRDGPK5mgAd2pQQYeAe+gqvnEdI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y/m28iVyhUVWNt9aXXKabhJgokl1wVlKHqSrhHkPWewkEFie9kTnBZmIMHzNkZb5m
	 ZYbfRrVqQZ7+Pgea9fA/Mdr3bQ3nK6OnyAxkUrbAiyJGlw4vlJsqCllkTb9hcrfsla
	 siieutO4+VXWd0COlz1MzrjZXCe1WU7yvUN9sj9QnNHlTXvnF9Nmjen0GXHkO9PiKX
	 aOy78yFgSH3shG4OFVrJ/7Hf3+jCYWRpAmbogTPhJDTCCL/Upr9ct9NEXfzxLM8LpZ
	 qzj6QwqeGibUD2onK8wWL3pK1gBBb33HFCGOruBj+5ZWt5oOzLQzobKVt9M6hWJopw
	 PDhJUeoBVNNfw==
Message-ID: <sashiko-outbox-266064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/5] watchdog: booke_wdt: tell the watchdog core
 about a running watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212215204.66788-5-rosenp@gmail.com>
References: <20261212215204.66788-1-rosenp@gmail.com>
 <20261212215204.66788-5-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 22:04:32 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] watchdog: booke_wdt: faulty e500 running-watchdog detection
  and re-arming
- [Medium] watchdog: booke_wdt: missing unwind and async IPI UAF on init
  failure
- [Medium] watchdog: booke_wdt: mismatched per-CPU TCR[WRC] reset types
  on SMP
- [Low] watchdog: booke_wdt: concurrent unmarked writes to running in
  init
- [Low] watchdog: booke_wdt: data race on reset flag in
  __booke_wdt_clear_reset()
--

commit 29dd2f46d90efe793acef16707913bd83ac56d08
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: tell the watchdog core about a running watchdog

This commit detects an already-running Book-E watchdog across all CPUs at
init, re-starts it uniformly while preserving any existing reset type, and
sets WDOG_HW_RUNNING so the watchdog core pings it until userspace opens the
device.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 769e5a99f6d69..86ad474bb4f49 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c
> @@ -166,7 +166,10 @@ static void __booke_wdt_enable(void *data)
>  	__booke_wdt_ping(NULL);
>  	val =3D mfspr(SPRN_TCR);
>  	val &=3D ~WDTP_MASK;
> -	val |=3D (TCR_WIE|TCR_WRC(WRC_CHIP)|WDTP(sec_to_period(wdog->timeout)));
> +	val |=3D TCR_WIE | WDTP(sec_to_period(wdog->timeout));
> +	/* Keep the reset type set by the bootloader or a previous kernel */
> +	if (!(val & TCR_WRC_MASK))
> +		val |=3D TCR_WRC(WRC_CHIP);
> =20
>  	mtspr(SPRN_TCR, val);
>  }

[Severity: Medium]
Does this leave secondary CPUs with a different TCR[WRC] reset type on SMP
systems?

If a bootloader starts the watchdog on only one CPU with WRC_SYSTEM (or
WRC_CORE), __booke_wdt_enable() preserves that reset type on the boot CPU
while irreversibly latching WRC_CHIP on secondary CPUs whose TCR[WRC] is 0.
Watchdog expiration on a secondary CPU then triggers a chip reset instead of
the configured reset type.

Capturing the existing non-zero TCR[WRC] value in __booke_wdt_check_running=
()
and propagating it to CPUs with WRC =3D=3D 0 would keep all CPUs consistent.

[ ... ]

> @@ -268,6 +276,27 @@ static void __booke_wdt_clear_reset(void *data)
>  	}
>  }

[Severity: Low]
Is the unmarked write to *reset in __booke_wdt_clear_reset() a data race?

booke_wdt_init() calls on_each_cpu(__booke_wdt_clear_reset, &reset, 1), so
after a watchdog reset on a 32-bit SMP system, multiple CPUs with TSR[WRS]
set can execute *reset =3D true concurrently, triggering KCSAN warnings.
Using WRITE_ONCE(*reset, true) would avoid the race.

> +/*
> + * TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the watc=
hdog
> + * was started, by the bootloader, a previous kernel or this driver befo=
re it
> + * was reloaded. Where WDT_CAN_STOP, a stopped watchdog has period 0, wh=
ich
> + * practically never expires.
> + *
> + * Early boot on e500 clears TCR[WPEXT] (32-bit) or all of TCR (64-bit),=
 so
> + * a watchdog started before the kernel is left with a period of 3 or le=
ss,
> + * at least 2^61 time base clocks, and no longer resets the board. It on=
ly
> + * counts as running here if that period is not 0.
> + */
> +static void __booke_wdt_check_running(void *data)
> +{
> +	bool *running =3D data;
> +	u32 val =3D mfspr(SPRN_TCR);
> +
> +	if ((val & TCR_WRC_MASK) &&
> +	    (!WDT_CAN_STOP || (val & WDTP_MASK)))
> +		*running =3D true;
> +}

[Severity: Medium]
Does checking (val & WDTP_MASK) here make e500 detection depend arbitrarily
on the pre-kernel period modulo 4?

On 32-bit e500, start_cpu_decrementer() clears TCR[WPEXT] while keeping the
low two bits TCR[WP], truncating any pre-kernel period P to P & 3.  If
P % 4 =3D=3D 0 the watchdog is missed, while for P % 4 !=3D 0 (such as 38)
running becomes true even though early boot neutralized the timeout to at
least 2^61 clocks.

With booke_wdt_enabled=3D0, booke_wdt_init() then re-arms all CPUs to the
short booke_wdt_period timeout, which can cause unexpected board resets when
watchdog.handle_boot_enabled=3D0 or watchdog.open_timeout is set.  On 64-bit
e500, init_thread_book3e clears all of TCR, so pre-kernel watchdogs are
never detected at all.

Either early boot should preserve TCR[WPEXT] (and the 64-bit TCR period) if
takeover on e500 is intended, or __booke_wdt_check_running() should require=
 a
non-zero TCR[WPEXT] so neutralized periods 1..3 are not re-armed.

[ ... ]

> @@ -293,6 +323,9 @@ static int __init booke_wdt_init(void)
>  			booke_wdt_dev.bootstatus =3D WDIOF_CARDRESET;
>  	}
> =20
> +	/* TCR is per CPU, and a bootloader may only start it on one of them */
> +	on_each_cpu(__booke_wdt_check_running, &running, 1);

[Severity: Low]
Can multiple CPUs race on the unmarked write to *running here?

When more than one CPU has a running watchdog (for example after kexec or
module reload), on_each_cpu() invokes __booke_wdt_check_running()
concurrently and multiple CPUs execute *running =3D true, causing a data ra=
ce
under KCSAN.  Using WRITE_ONCE(*running, true) would avoid it.

[ ... ]

> @@ -304,8 +337,15 @@ static int __init booke_wdt_init(void)
>  	booke_wdt_set_timeout(&booke_wdt_dev,
>  			      max(period_to_sec(booke_wdt_period), 1U));
>  	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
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
> =20
>  	ret =3D watchdog_register_device(&booke_wdt_dev);

[Severity: Medium]
If watchdog_register_device() fails here, does the watchdog remain armed on
all CPUs with nothing left to ping it?

Because only WDOG_HW_RUNNING (not WDOG_ACTIVE) is set, the error path in
watchdog_cdev_register() cancels the keepalive timer and worker without
calling ops->stop().  On e500 (WDT_CAN_STOP), all CPUs stay armed with a
short timeout and no /dev/watchdog device, leading to an unexpected board
reset.

In addition, when built as a module, booke_wdt_start() calls
on_each_cpu(__booke_wdt_enable, wdog, 0) asynchronously.  On init failure,
do_init_module() frees the module after synchronize_rcu(), which does not
wait for pending IPIs on remote CPUs in RCU extended quiescent states:

CPU0                                CPU1 (idle / RCU EQS)
booke_wdt_init()
  booke_wdt_start()
    on_each_cpu(__booke_wdt_enable,
                ..., 0)
  watchdog_register_device() -> err
do_init_module()
  free_module(mod)
                                    <IPI>
                                      __booke_wdt_enable(&booke_wdt_dev)
                                        <-- use-after-free

On registration failure, booke_wdt_init() should stop the watchdog and clear
WDOG_HW_RUNNING where WDT_CAN_STOP, and synchronize on_each_cpu() IPIs with
wait =3D 1 before returning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212215204.6678=
8-1-rosenp@gmail.com?part=3D4
