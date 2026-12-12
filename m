Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042283;
	b=VCQz1ucUYLjWPEQzIFdSVEpxY8+W8xRjIV7eef3MkL7hvLd5ZmDpBkTZ6YdGAHhg74iE
	 /6fcZMFO0SRS14AP8xb9o6kH6rqikOVyy+ziOoZx5QhOnWta1iB1AT5MDScc3EQdR5W7S
	 r0le94eBmBxTdZzLOWRL3H4pyKhfgIlaM1ELNZU6GW4uGP1XB06tQ4eDNffCE5FePIBe6
	 IsVlo2NfdTbBaK9A4hDTj7Gf4Q3AmL1eqDf+Wk+l7GSwOiek/FMNh3NLJAxzXY3boM9bd
	 2bdcuD3EuLIAp5ijV6q2HKsWRMX7I7AHJvgI1vgNxl2z1ON8+b3Pn071mItBQQsNnaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042283;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oapqkMKULOQ+sDu3Tg28qG3CS8YfhFqChlgdlmDJ4mA=;
	b=E+E8TkOxKwyRWy62wXXerKpbExSkbK8qCJBU7RFxaUXzUNDoR+ajJstuRonBRRME40SY
	 i0UU3Yri0hPef05Z0idYOV7NTuFdh4KQEkedLcpe/CC1xg5yLUgLxpA51jxK+F+oHMSGZ
	 Fpf+erIcnGue7wV9yRtNonoCYXZPUlvyqevyhDpMy/loV9pUmoMZrEdLDp/rO7HzAiEYV
	 2PfU7dMClUYRrXtCNrHiPqx1KYIFm2HhyFDAD0yXTN9WXYT+Ha6OBkS5VYiH+uCz4w++v
	 6KIkDS6rfKxxs1iG2oobnStdFml9b6BGQSBXmh3LHsIqRRbJyLvU6FGBYUUdxszGMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7t9R3+R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C51A606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 02:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7t9R3+R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B371F00936;
	Sat, 12 Dec 2026 02:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797042283;
	bh=oapqkMKULOQ+sDu3Tg28qG3CS8YfhFqChlgdlmDJ4mA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L7t9R3+RB6AW/XTCyCTvIoa+KEuIA/vhvp6oyF3N5Z0gIeM5oxuuH4dbcY/dVd94H
	 5WfPIChvLXMP/0g5WdCXlC/Z5DlRhsATg/b+SRtd6pxhupTzU6xe5/+GY7gq5T836D
	 5aJvyQ/cvsWUGURjRi9mEi9Y0d5NQ2q9QHSNsB3XjHMkGreagDZSUGUN1a+FWOlPtO
	 1l11AVzRejC5k4n5vdpgO15qOQu5GGfrQxGCXMfw3hygkZuoREcCGyvZnYPo+XGjZF
	 7CUtFnNvRs3+J/KV2Xr+OGPHQqdZ7tegDAltg6TuZl7Lx/JhT5LRBQqyTpZh2zBxkk
	 eUy47C7tLL+zg==
Message-ID: <sashiko-outbox-264893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/5] watchdog: booke_wdt: tell the watchdog core
 about a running watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212020652.777628-4-rosenp@gmail.com>
References: <20261212020652.777628-1-rosenp@gmail.com>
 <20261212020652.777628-4-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 02:24:42 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] watchdog: booke_wdt: single-CPU TCR check misses SMP CPUs and
  races start
- [Medium] watchdog: booke_wdt: setting WDOG_HW_RUNNING skips
  booke_wdt_start() on open
- [Medium] watchdog: booke_wdt: init re-arms and pins stopped e500
  watchdog via WDTP/TCR
- [Medium] watchdog: booke_wdt: single-CPU preemptible TSR[WRS] check
  breaks SMP status
- [Low] watchdog: booke_wdt: e500 timeout exceeds UINT_MAX/1000 in
  keepalive worker
--

commit 13d7f039fad0ae9aed4b6fe1657ea14b935ed1f0
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: tell the watchdog core about a running watchdog

This commit checks TCR[WRC] in booke_wdt_init() and sets WDOG_HW_RUNNING
when the watchdog is already armed, so the watchdog core pings it until
userspace opens the device.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 020f72b1d548c..1594aca4e13e0 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c
> @@ -255,6 +255,14 @@ static int __init booke_wdt_init(void)
>  	if (booke_wdt_enabled)
>  		booke_wdt_start(&booke_wdt_dev);
> =20
> +	/*
> +	 * TCR[WRC] cannot be cleared once set, so the watchdog is armed if it
> +	 * was started above or before the kernel, e.g. by the bootloader or a
> +	 * previous kernel. Let the watchdog core ping it until it is opened.
> +	 */
> +	if (mfspr(SPRN_TCR) & TCR_WRC_MASK)
> +		set_bit(WDOG_HW_RUNNING, &booke_wdt_dev.status);

[Severity: High]
Can this single-CPU SPRN_TCR check miss an armed watchdog on SMP systems?

SPRN_TCR is a per-CPU register.  When a bootloader arms the watchdog on
CPU0 and booke_wdt_enabled is 0, secondary CPUs come up with TCR[WRC]
cleared, so running booke_wdt_init() on a secondary CPU reads 0 and leaves
WDOG_HW_RUNNING unset.  The core then never pings CPU0, and the board
resets before userspace opens /dev/watchdog.

Even with booke_wdt_enabled=3D1, booke_wdt_start() calls
on_each_cpu(__booke_wdt_enable, wdog, 0) with wait=3D0, so task migration
before a remote CPU handles its IPI can still observe TCR[WRC] =3D=3D 0:

CPU0                              CPU1
booke_wdt_start()
  on_each_cpu(..., wait=3D0)
    queues IPI to CPU1
<task migrates to CPU1>
                                  mfspr(SPRN_TCR) & TCR_WRC_MASK =3D=3D 0
                                    <-- misses WDOG_HW_RUNNING
                                  <IPI: __booke_wdt_enable()>

Checking TCR[WRC] synchronously across all online CPUs via
on_each_cpu(..., wait=3D1) and waiting in booke_wdt_start() (or setting
WDOG_HW_RUNNING unconditionally when booke_wdt_enabled is set) avoids both
races.

[Severity: Medium]
Does setting WDOG_HW_RUNNING here without calling booke_wdt_start() cause
opening /dev/watchdog to skip booke_wdt_start()?

During early boot, start_cpu_decrementer() clears TCR_WIE on every CPU,
and secondary CPUs have TCR[WRC] cleared.  When booke_wdt_enabled is 0 and
WDOG_HW_RUNNING is set here, watchdog_open() -> watchdog_start() sees
watchdog_hw_running(wdd) && wdd->ops->ping and calls only booke_wdt_ping(),
bypassing booke_wdt_start().

Because booke_wdt_ping() only clears TSR_ENW | TSR_WIS, TCR_WIE stays
disabled on all CPUs (preventing the pre-reset WatchdogException warning)
and secondary CPUs remain unarmed.  Calling booke_wdt_start() when an
already-armed watchdog is detected at init would configure all CPUs
consistently.

[Severity: Medium]
On CONFIG_PPC_E500, does testing TCR[WRC] alone falsely mark a previously
stopped watchdog as running?

Because TCR[WRC] is sticky, __booke_wdt_disable() on e500 stops the
watchdog by clearing TCR_WIE and WDTP_MASK while leaving TCR[WRC] set.  On
module reload or kexec with booke_wdt_enabled=3D0, booke_wdt_set_timeout()
earlier in booke_wdt_init() overwrites WDTP from 0 back to
booke_wdt_period, re-arming the hardware timer before this check sets
WDOG_HW_RUNNING.

watchdog_cdev_register() then pins the module with __module_get() (so
rmmod fails with -EBUSY) and starts periodic on_each_cpu() keepalive pings
indefinitely, or resets the board if handle_boot_enabled=3D0 or open_timeout
expires.  Checking SPRN_TCR before programming WDTP (requiring WDTP !=3D 0
on e500) and skipping the hardware WDTP write when stopped would avoid
re-arming it.

[Severity: Low]
Can setting WDOG_HW_RUNNING here trigger a 32-bit overflow in the watchdog
core keepalive worker on CONFIG_PPC_E500?

booke_wdt_init() sets wdd->timeout directly from
period_to_sec(booke_wdt_period) without clamping to UINT_MAX / 1000.  With
WDOG_HW_RUNNING set while WDOG_ACTIVE is clear, watchdog_cdev_register()
starts the keepalive worker, where watchdog_need_worker() and
watchdog_next_keepalive() compute wdd->timeout * 1000 in 32-bit unsigned
int.

If a long e500 period exceeding 4,294,967 seconds is configured,
wdd->timeout * 1000 wraps, either disabling the keepalive worker or firing
rapid on_each_cpu(__booke_wdt_ping) IPIs until /dev/watchdog is opened.
Clamping the initial timeout and MAX_WDT_TIMEOUT on e500 to
UINT_MAX / 1000 avoids the overflow.

[Severity: Medium]
Does the per-CPU SPRN_TSR check added earlier in booke_wdt_init() by
commit "watchdog: booke_wdt: report resets forced by the watchdog" have
the same SMP issue?

drivers/watchdog/booke_wdt.c:booke_wdt_init() {
	...
	if (mfspr(SPRN_TSR) & TSR_WRS(3)) {
		booke_wdt_dev.bootstatus =3D WDIOF_CARDRESET;
		mtspr(SPRN_TSR, TSR_WRS(3));
	}
	...
}

SPRN_TSR is per-CPU, and booke_wdt_init() runs in preemptible context on a
single CPU.  It can miss TSR[WRS] latched on another CPU (such as CPU0),
clear TSR[WRS] on the wrong CPU if migrated between mfspr() and mtspr(),
or leave TSR[WRS] uncleared on other CPUs so a later clean reboot reports
a stale WDIOF_CARDRESET.

Checking and clearing TSR[WRS] via on_each_cpu(..., wait=3D1) would handle
all online CPUs safely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212020652.7776=
28-1-rosenp@gmail.com?part=3D3
