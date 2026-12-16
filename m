Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446332;
	b=J1/aj1PMr8IXtvvhzX6CZkgFLac9O79vINHZQGfByyI1ShZjB0NmXxWsh6CTtpkIwgti
	 P4V8EeIRayAx6LHegjMyxykcsQeq+lVk59KFfW+lOaAtTsXTzIn8/xI52JHxyswPd62zY
	 CIBOs/LoWjUjTAAW7bQMD2WLn5J15m6wMXiyqEOp7karOfsb+joOvWuf5bT0Mp6KFEk3s
	 bm9PwnQy2hvnVX+ardUNVX8B3+bXu2n60gihXCfrR6CLTwcBRBvDRYL+dgi/sJ/Vne2g0
	 /uQ/Azuqzf2sIARpBMGZG6E7Y/e3d9Rfo/z0wEDXhyeyP8deRJpAg2GQ84cvZkXDtrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gG+qdc0plThRjNCTVgpUjkbLExbLEY1dU4KXdNpe0bg=;
	b=kRgnSVpKK3n4jkN2PajSkOyD8jiHIzVteZ+bLuLOPmi5VYBO2qLTiZtoACQhbZEHxXxU
	 dRvPaDQ9XncTw1FC1giwLcSs6eu8+5SeRfBKINgzS9B+sbT2rZDdlfncgRdWu/kidVbLo
	 BDdHWqSw9xcyHuOjXvaXlP0ETr/XF2S8RJzFfa0aK2BFj1f0cEPaeNzINW6ZDvuVnw91o
	 6Ety/ozRiNg9TtlH9Gwvzfeh16EPwGE/TETacjGreGjOu7sbS8sUqnVAzYdaQLxcsONdW
	 TCGq5MWaDyyrIvPXhMq87cErkOKw1B8I2wCONAQSveRRVl0A2oUhOCAlU0btopr+6hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCLRcRA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED291606A320
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 18:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCLRcRA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67DBA1F00936;
	Wed, 16 Dec 2026 18:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446331;
	bh=gG+qdc0plThRjNCTVgpUjkbLExbLEY1dU4KXdNpe0bg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CCLRcRA8TwTMlnvDF9Iv9EUW9kL7mLBnPDfagqQS0iISFED5eWWdJlh75JFuesMvQ
	 gtE4GtMFoLruJKSbJ6M+OJWJTsPmhlKQEmSSKIQmWXk4nKGreCEVogCwfkkMsDHAo1
	 Bywr7IMY9yeCm/AAOk8m/zsCpRNJXVAhK/epmmRAaQmgWl/wlMoaiG72YKaGh0hzw4
	 umInrNdiDm3XA2P2EWSb21zL3JIufu5z3mHhS+LBi4TwJLg5+b2BilU1t1NusANYEU
	 YNMAbHd2jOQb6myPqbryE2tVwTqeOM02n/4V7U1qKfJ9lcy4wiey+LOBh70PZaiK4y
	 c9VYzJpAnaQQQ==
Message-ID: <sashiko-outbox-273655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/5] watchdog: qcom: Register pretimeout interrupt as
 NMI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Rungta" <mrungta@google.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261216182337.2106581-6-mrungta@google.com>
References: <20261216182337.2106581-1-mrungta@google.com>
 <20261216182337.2106581-6-mrungta@google.com>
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
Date: Wed, 16 Dec 2026 18:38:51 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] watchdog: qcom: NMI qcom_wdt_isr() acquires non-NMI
  pretimeout_lock
- [High] watchdog: qcom: NMI pretimeout_panic() calls panic() instead of
  nmi_panic()
- [Medium] watchdog: qcom: unmanaged NMI/IRQ leaves dangling wdt->wdd on
  unbind
- [Medium] watchdog: qcom: live /dev/watchdog races probe IRQ setup and
  stop
- [Medium] watchdog: qcom: level-triggered bark SPI registered as NMI
  causes NMI storm
--

commit 62ed6375206d5b037c0bc3a67af2e41e489b7178
Author: Mayank Rungta <mrungta@google.com>

watchdog: qcom: Register pretimeout interrupt as NMI

This commit moves bark interrupt registration to the end of qcom_wdt_probe(=
),
requests it as an NMI with a fallback to request_irq(), and makes the driver
non-removable via suppress_bind_attrs and builtin_platform_driver().

> diff --git a/drivers/watchdog/qcom-wdt.c b/drivers/watchdog/qcom-wdt.c
> index 41a22046b02ba..32a6a74344490 100644
> --- a/drivers/watchdog/qcom-wdt.c
> +++ b/drivers/watchdog/qcom-wdt.c

[ ... ]

> @@ -355,11 +350,37 @@ static int qcom_wdt_probe(struct platform_device *p=
dev)
>  		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
>  	}
> =20
> +	watchdog_stop_on_unregister(&wdt->wdd);
> +
>  	ret =3D devm_watchdog_register_device(dev, &wdt->wdd);
>  	if (ret)
>  		return ret;
> =20
>  	platform_set_drvdata(pdev, wdt);
> +
> +	/*
> +	 * Register the bark interrupt at the end of probe after the last
> +	 * failable step: request_nmi() has no devm variant or safe synchronous
> +	 * teardown once enabled. Use plain request_irq() in the fallback path
> +	 * for symmetry since the driver is non-removable.
> +	 */
> +	if (irq > 0) {
> +		ret =3D request_nmi(irq, qcom_wdt_isr, IRQF_NO_AUTOEN,
> +				  "wdt_bark", &wdt->wdd);

[Severity: High]
Can running qcom_wdt_isr() in NMI context deadlock on pretimeout_lock?

qcom_wdt_isr() calls watchdog_notify_pretimeout(), which acquires the
standard spinlock_t pretimeout_lock with spin_lock_irqsave().  Process
context callers such as watchdog_pretimeout_governor_get() (exposed via
/sys/class/watchdog/watchdogN/pretimeout_governor) hold pretimeout_lock
with spin_lock_irq(), which does not mask NMIs:

watchdog_pretimeout_governor_get()
  spin_lock_irq(&pretimeout_lock)
  <nmi>
    qcom_wdt_isr()
      watchdog_notify_pretimeout()
        spin_lock_irqsave(&pretimeout_lock, ...)  <-- spins forever

When the bark NMI preempts a holder on the same CPU, it hangs until the
hardware bite resets the SoC.  This also triggers a lockdep usage bug
under CONFIG_PROVE_LOCKING on the first bark NMI and an illegal sleeping
lock acquisition in NMI context on CONFIG_PREEMPT_RT.

[Severity: High]
Is pretimeout_panic() safe to call from NMI context?

With the default panic governor, qcom_wdt_isr() calls
watchdog_notify_pretimeout() -> pretimeout_panic() -> panic() directly
rather than nmi_panic().  vpanic() only disables normal IRQs via
local_irq_disable() and assumes panic_cpu =3D=3D this_cpu only occurs when
entered through nmi_panic():

vpanic()
  local_irq_disable()
  panic_try_start()
  ...
  <nmi>
    qcom_wdt_isr()
      watchdog_notify_pretimeout()
        pretimeout_panic()
          panic() -> vpanic()  <-- recursive panic re-entry

If the bark NMI fires while the panicking CPU is already inside vpanic()
(for instance during console flushing or kmsg_dump), vpanic() falls
through and recursively re-enters itself, corrupting the panic buffer and
re-running crash paths instead of returning cleanly.  When another CPU is
panicking, calling panic() directly also bypasses nmi_panic_self_stop().

> +		if (ret) {
> +			/* Fallback to normal interrupt if NMI not supported */
> +			ret =3D request_irq(irq, qcom_wdt_isr, 0,
> +					  "wdt_bark", &wdt->wdd);
> +			if (ret) {
> +				if (watchdog_hw_running(&wdt->wdd))
> +					qcom_wdt_stop(&wdt->wdd);
> +				return ret;
> +			}

[Severity: Medium]
Can registering the watchdog before requesting the bark interrupt race
with userspace and watchdog_ping_work()?

Once devm_watchdog_register_device() succeeds, /dev/watchdog is live
advertising WDIOF_PRETIMEOUT with no bark handler installed, and
watchdog_ping_work() starts immediately if WDOG_HW_RUNNING was set.  If
the fallback request_irq() then fails, calling qcom_wdt_stop() here
writes WDT_EN without holding wd_data->lock or clearing WDOG_HW_RUNNING,
racing with watchdog_ping_work() and concurrent opens or ioctls:

CPU0                              CPU1
qcom_wdt_probe()
  devm_watchdog_register_device()
                                  watchdog_open() / watchdog_ping_work()
                                    mutex_lock(&wd_data->lock)
  request_irq() fails
  qcom_wdt_stop()  <-- unlocked     qcom_wdt_start() / qcom_wdt_ping()

If userspace also sets nowayout via sysfs and opens /dev/watchdog before
teardown, watchdog_cdev_unregister() refuses to stop the counter with
-EBUSY, leaving the hardware watchdog running after devres disables the
clock and frees wdt.  Requesting the NMI or IRQ disabled (IRQF_NO_AUTOEN)
before devm_watchdog_register_device() and enabling it afterward would
avoid both issues, since free_nmi() can safely clean up a never-enabled
NMI on probe failure.

> +		} else {
> +			enable_nmi(irq);
> +		}
> +	}

[Severity: Medium]
Should NMI registration be skipped for level-triggered bark interrupts?

In-tree GICv3 device trees such as arch/arm64/boot/dts/qcom/talos.dtsi
and shikra.dtsi configure the bark SPI as IRQ_TYPE_LEVEL_HIGH.  Because
qcom_wdt_isr() returns IRQ_HANDLED without clearing the hardware bark
condition or masking the NMI, any returning pretimeout governor (such as
pretimeout_dump()) lets handle_fasteoi_nmi() send EOI while the line is
still high, trapping the CPU in an uninterruptible NMI storm until the
hardware bite resets the SoC.  Checking irq_get_trigger_type(irq) against
IRQ_TYPE_LEVEL_MASK before calling request_nmi() would avoid this.

[ ... ]

> @@ -404,9 +425,10 @@ static struct platform_driver qcom_watchdog_driver =
=3D {
>  		.name		=3D KBUILD_MODNAME,
>  		.of_match_table	=3D qcom_wdt_of_table,
>  		.pm		=3D &qcom_wdt_pm_ops,
> +		.suppress_bind_attrs =3D true,
>  	},
>  };
> -module_platform_driver(qcom_watchdog_driver);
> +builtin_platform_driver(qcom_watchdog_driver);

[Severity: Medium]
Do suppress_bind_attrs and builtin_platform_driver() prevent wdt from
being freed while the bark NMI or IRQ is still registered?

suppress_bind_attrs only hides sysfs bind/unbind files and
builtin_platform_driver() only omits module_exit(); supplier unbind via
device_links_unbind_consumers() or dynamic DT overlay removal via
of_platform_notify() can still unbind the device and run
devres_release_all().  That frees the devm-allocated wdt while the
unmanaged bark NMI or fallback IRQ remains active with dev_id pointing to
&wdt->wdd, leaking the IRQ and causing a use-after-free in qcom_wdt_isr()
if a bark fires.

Replacing devm_request_irq() with plain request_irq() in the fallback
path is also a teardown regression when NMI is unavailable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216182337.2106=
581-1-mrungta@google.com?part=3D5
