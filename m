Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893589;
	b=V8PUbqeIYWi9KG7Ts8W75j1507q65VkG5SApuN/sTDgMgM7WE6fy97p86w93rZY3QbY2
	 veB4drWjJZSIDtgkq0BDFxNkBv1El64N//BYL+XS2vtXP1s6PBJ0kC3t6vBgB3hDjWV1r
	 MANf04UYqJvYXQttDj1N9q44EKna/gDOsMcRmKFbUZst4rX5di5Ezzjqu9+BV9I8XTA6L
	 j3+xvCwZuiG47GqRrVTX1n89tuleIyiji9eMuvvUmnRiXWcaxHn69EPhntTRaiVCuxecu
	 Ig4b1B7nfa25o9MWRZov6yX6mNkIKYIExDnS03tMJjvHEe8R685Oz3uFHsIh59cc16Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6NA1U1MxyFFlxRxkF3nTbW30ST+Ns+C+/MCyUH4mZ4g=;
	b=izEur6gegl5k5Uqj1GVwcE4LZytPrwmjiLwyeCRNnnYI7huMhC5m+1GQ7Ha/7/ueQV5G
	 IGtBHcQ353gidBDzGC484XFLZNuzZPZc8HSFqHWt71kLsnPuIVagUezdg6KBE8pOtNYrw
	 8eOF7Xxlw3lx95ZYWBYgTf/fx/cK++2QU/hCdvUyRA7pzXVZYlzwf8fz+3JoXEJIh4M8f
	 XuJS5S4Tt5BKifs2QmmivXCE6xemS6ZjGA1VObCUpgPiGluZwAmm4cFEzodqT8T2NnU/H
	 z3L/6z4BE1BWf/t6sBcA97/BY/NN88SOiCQ+wnhBsJbEdjro14NHI7qN31Rp0hoSsNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fhi6wvJi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7A1606A31A;
	Thu, 10 Dec 2026 09:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fhi6wvJi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B5011F0092B;
	Thu, 10 Dec 2026 09:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893588;
	bh=6NA1U1MxyFFlxRxkF3nTbW30ST+Ns+C+/MCyUH4mZ4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fhi6wvJiypQHvvMsx7h/Ci2TYpYWWB/XGRZ1DfRfazQymP982SYVGW8ZQGPxGecjJ
	 PaevXKGBe4Q4n7k+hWEosmzM5FbsJ9pBNv2jEM1YTH1D0Mly7RA8inlzDawpbf7Rg4
	 rzUgzo6IyArFrKPOVOheNKAtJHF8tk5nXwpQyFfUYmQ/UFQ0GodRPamcUFHjlsNRtX
	 V7srsCJEnfUAOvqtneAugdFOuX0L92QDBFWi+ogCPK3bzLSkVSao77CeW913W4fqOg
	 GPl0oxZ9bbPrf+A1CdYXN4HQdE45hNJwvPoD1jDMpCkMVwFmr1UEY5yJzNtUlwOj5y
	 lHFilqH1bAC1A==
Message-ID: <sashiko-outbox-260616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210085155.7-3-emfox@debian.org>
References: <20261210085155.7-1-emfox@debian.org>
 <20261210085155.7-3-emfox@debian.org>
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
Date: Thu, 10 Dec 2026 09:06:27 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] watchdog: mstar: timeout math mixes ms and s, causing 1000x
  shorter timeouts
- [High] watchdog: mstar: Kconfig depends on undefined symbol ARCH_MSTAR
- [High] watchdog: mstar: non-atomic timeout writes risk premature
  system reset
- [Medium] watchdog: mstar: duplicates existing MStar driver
  msc313e_wdt.c
- [Medium] watchdog: mstar: mstar_wdt_probe() ignores boot-enabled
  watchdog state
- [Medium] watchdog: mstar: unlocked split-register writes in
  mstar_wdt_write_ticks()
- [Medium] watchdog: mstar_wdt: missing PM sleep callbacks to stop
  active watchdog
- [Low] watchdog: mstar: misplaced Kconfig and Makefile entries
--

commit 08fb0b9c53c09e75c784edfd7779d70bb69f4d57
Author: Emfox Zhou <emfox@debian.org>

watchdog: mstar: add the M7642 watchdog

This commit adds a watchdog driver for the MStar M7642 (MediaTek MT9652)
SoC watchdog block at 0x1f006000.

> diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
> index 9123f72b2fae6..f871ba3aa7cbf 100644
> --- a/drivers/watchdog/Kconfig
> +++ b/drivers/watchdog/Kconfig
> @@ -2328,6 +2328,18 @@ config PCIPCWATCHDOG
> =20
>  	  Most people will say N.
> =20
> +config MSTAR_M7642_WDT
> +	tristate "MStar M7642 watchdog"
> +	depends on ARCH_MSTAR || COMPILE_TEST
> +	select WATCHDOG_CORE

[Severity: High]
Does ARCH_MSTAR exist anywhere in the tree?  Because Kconfig evaluates an
undefined symbol to n, this driver cannot be selected on target hardware
without CONFIG_COMPILE_TEST.  Existing MStar ARMv7 support uses ARCH_MSTARV7
and MediaTek ARM/ARM64 platforms use ARCH_MEDIATEK.

> diff --git a/drivers/watchdog/Makefile b/drivers/watchdog/Makefile
> index 9ac406677aba5..eae24b1d8ab70 100644
> --- a/drivers/watchdog/Makefile
> +++ b/drivers/watchdog/Makefile
> @@ -244,3 +244,4 @@ obj-$(CONFIG_MENZ069_WATCHDOG) +=3D menz69_wdt.o
>  obj-$(CONFIG_RAVE_SP_WATCHDOG) +=3D rave-sp-wdt.o
>  obj-$(CONFIG_STPMIC1_WATCHDOG) +=3D stpmic1_wdt.o
>  obj-$(CONFIG_SL28CPLD_WATCHDOG) +=3D sl28cpld_wdt.o
> +obj-$(CONFIG_MSTAR_M7642_WDT)	+=3D mstar_wdt.o

[Severity: Low]
Both the Kconfig and Makefile entries look misplaced: the Kconfig symbol si=
ts
under "PCI-based Watchdog Cards" between PCIPCWATCHDOG and WDTPCI, and the
Makefile line is under "Architecture Independent".  Should both move to the
ARM Architecture section next to MSC313E_WATCHDOG?

> diff --git a/drivers/watchdog/mstar_wdt.c b/drivers/watchdog/mstar_wdt.c
> new file mode 100644
> index 0000000000000..369f594ffc041
> --- /dev/null
> +++ b/drivers/watchdog/mstar_wdt.c

[ ... ]

> +#define MSTAR_WDT_KICK		0x00
> +#define MSTAR_WDT_TIMEOUT_LO	0x10
> +#define MSTAR_WDT_TIMEOUT_HI	0x14

[Severity: Medium]
Does this duplicate drivers/watchdog/msc313e_wdt.c?  That driver targets the
same MStar RIU watchdog block at 0x1f006000 with the same 0x00, 0x10, and
0x14 register layout, and already handles DT clocks, boot-running detection,
non-atomic timeout updates, and suspend/resume PM callbacks.  Extending
msc313e_wdt.c with the mstar,m7642-wdt compatible would avoid maintaining a
second driver for the same hardware.

> +/* The counter runs off the 12 MHz crystal. */
> +#define MSTAR_WDT_TICKS_PER_MS	12000u
> +#define MSTAR_WDT_MAX_MS	(U32_MAX / MSTAR_WDT_TICKS_PER_MS)

[Severity: High]
Are these constants mixing milliseconds and seconds?  The watchdog core
tracks wdd->timeout, wdd->max_timeout, and the set_timeout() argument in
seconds, so multiplying by MSTAR_WDT_TICKS_PER_MS (12,000) in
mstar_wdt_start() and mstar_wdt_set_timeout() programs a countdown 1000x
shorter than requested.

With the default wdd->timeout =3D 10, starting the watchdog writes 120,000
ticks (10 ms at 12 MHz) and resets the system almost immediately.  Once the
multiplier is fixed to 12,000,000 ticks/sec, wdd->max_timeout also needs to
be capped at U32_MAX / 12000000u (357 s) rather than MSTAR_WDT_MAX_MS
(357,913) so timeouts above 357 s do not overflow 32-bit arithmetic.

[ ... ]

> +static inline void mstar_wdt_write_ticks(struct mstar_wdt *wdt, u32 tick=
s)
> +{
> +	writew(ticks & 0xffff, wdt->base + MSTAR_WDT_TIMEOUT_LO);
> +	writew(ticks >> 16, wdt->base + MSTAR_WDT_TIMEOUT_HI);
> +}

[Severity: High]
Can updating the 32-bit threshold with two 16-bit writes without clearing
the counter first trigger a premature reset?

In mstar_wdt_stop(), writing 0 to MSTAR_WDT_TIMEOUT_LO while
MSTAR_WDT_TIMEOUT_HI still holds the old upper half transiently lowers the
active comparator to (old_hi << 16).  In mstar_wdt_set_timeout(), shortening
an active timeout compares against the un-reset counter before
watchdog_ioctl() calls watchdog_ping().  Commit 22737cfced62 ("watchdog:
msc313e: Fix premature reset during timeout update") fixed this on the same
MStar watchdog block by clearing the counter via offset 0x00 before writing
the two 16-bit timeout registers.

[ ... ]

> +static int mstar_wdt_set_timeout(struct watchdog_device *wdd,
> +				 unsigned int timeout)
> +{
> +	struct mstar_wdt *wdt =3D watchdog_get_drvdata(wdd);
> +
> +	wdd->timeout =3D timeout;
> +
> +	/*
> +	 * Only reprogram while the watchdog is running: writing a timeout to a
> +	 * stopped watchdog would start it.
> +	 */
> +	if (watchdog_active(wdd))
> +		mstar_wdt_write_ticks(wdt, timeout * MSTAR_WDT_TICKS_PER_MS);
> +
> +	return 0;
> +}

[Severity: Medium]
Can mstar_wdt_write_ticks() race with mstar_wdt_stop() during reboot or
poweroff and leave a torn timeout in the hardware registers?

Because mstar_wdt_probe() calls watchdog_stop_on_reboot(),
watchdog_reboot_notifier() invokes wdd->ops->stop() without holding
wd_data->lock while userspace is still running on other CPUs:

CPU0                                    CPU1
----                                    ----
kernel_restart_prepare()                watchdog_ioctl(WDIOC_SETTIMEOUT)
  watchdog_reboot_notifier()              mutex_lock(&wd_data->lock)
    mstar_wdt_stop()                      mstar_wdt_set_timeout()
      writew(0, TIMEOUT_LO)                 writew(lo, TIMEOUT_LO)
                                            writew(hi, TIMEOUT_HI)
      writew(0, TIMEOUT_HI)  <-- torn {lo, 0}
                                          watchdog_ping()
                                            writeb(1, KICK)  <-- armed

Since the block stays armed whenever either half is non-zero, this fails to
disarm the watchdog on shutdown and instead arms a <=3D 5.5 ms timeout.
Serializing register updates with a driver spinlock would close this window.

[ ... ]

> +	wdd =3D &wdt->wdd;
> +	wdd->info =3D &mstar_wdt_info;
> +	wdd->ops =3D &mstar_wdt_ops;
> +	wdd->parent =3D dev;
> +	wdd->min_timeout =3D 1;
> +	wdd->max_timeout =3D MSTAR_WDT_MAX_MS;
> +	wdd->timeout =3D 10;
> +	watchdog_init_timeout(wdd, 0, dev);
> +	watchdog_set_nowayout(wdd, nowayout);
> +
> +	watchdog_set_drvdata(wdd, wdt);
> +	watchdog_stop_on_reboot(wdd);
> +	watchdog_stop_on_unregister(wdd);
> +
> +	return devm_watchdog_register_device(dev, wdd);
> +}

[Severity: Medium]
What happens if the bootloader leaves the watchdog running at boot?
mstar_wdt_probe() does not read MSTAR_WDT_TIMEOUT_LO and
MSTAR_WDT_TIMEOUT_HI to detect an already-armed timer, and neither stops it
nor sets WDOG_HW_RUNNING.  Without WDOG_HW_RUNNING, the watchdog core will
not run its keepalive worker and the system will reset before userspace
opens /dev/watchdog.  mstar_wdt_set_timeout() would also need to check
watchdog_hw_running(wdd) alongside watchdog_active(wdd).

[ ... ]

> +static struct platform_driver mstar_wdt_driver =3D {
> +	.probe	=3D mstar_wdt_probe,
> +	.driver	=3D {
> +		.name		=3D "mstar-m7642-wdt",
> +		.of_match_table	=3D mstar_wdt_of_match,
> +	},
> +};

[Severity: Medium]
Should mstar_wdt_driver provide PM sleep callbacks (and save driver data via
platform_set_drvdata() in probe) to stop an active watchdog on suspend and
restart it on resume?  During suspend-to-idle (freeze), userspace is frozen
and cannot ping /dev/watchdog while the 12 MHz crystal keeps running, so an
active watchdog will reset the system while suspended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085155.7-1-=
emfox@debian.org?part=3D2
