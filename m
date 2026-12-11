Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030036;
	b=MDM2nsDE1GwDVe0ircZIdz7ZG/PCyuONVYepcmABwQHk7dq+0rFJrYdTx/idnVP3Rrs6
	 SuIkSdvcWiERmuIA3rqaCtnWR9w42ylczRyDBa6XhjmUY2zuOm8fgEe5JxP3NAK5YwfRW
	 8F1k5JCQISapMsuT8DyoeFXxci38XRf8gUGY3pmjRL5lwJXCtTUms9mljUMRTNU5bZDnU
	 M1Vejl8t0rhYsvGakL4gU3kVxpX5537myIPOdkeXBCuN3KFw+1y5OxLwMt92xBd0cQiPz
	 G02ee+KfVKVtKfYEPFdktJizIxSZXJRpNq7LRC6srA8nJRYn5hVOihTSnWWSWbXOsIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kh3AXxV1pDyMCFUiFKQqvm6uJOTPKC4v9Yq9yMhwkk4=;
	b=MtPP4LDICjFwhf2Adoz5kuo1yqtGo58wWEa1haHEfrHcL2o6z247FCk07VAPkT78Ug6L
	 NS6c+84mjDi1q12O4ZdprB1I2LzGbQWaKbZPlUD9avDGwU6z8KYEUFxtGIccSVMYdeFif
	 sgYl62spJYhbc+NKwoCdt7tCFo+TDss7mqqrYtxe1OFXhVryj03OcYMhGfjiQarJqzQ8o
	 n423vLfpzKddIk4zKpHAMizMJUGGbKWCsy19FC5WtedxZ+YEzeWqDLSPf8DhTaNMYP2TQ
	 1UtxtkqYZsLNc03cPmSlts6d8P3oT66z6CD2QtkSrPGbdsCfiQGqnFbVQ8G/QYK1KkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyy4L50W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9082606A32D;
	Fri, 11 Dec 2026 23:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyy4L50W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 600631F01568;
	Fri, 11 Dec 2026 23:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030036;
	bh=Kh3AXxV1pDyMCFUiFKQqvm6uJOTPKC4v9Yq9yMhwkk4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lyy4L50WTWzJosC0mPqtDe1AZZmMjbYMAGf3PV8FeDwf9BAlMzI6VpHhSCofGCHQz
	 VHL79MOMFlkJi2oW0qxmz3xdyOwJhBMCrGbG8EpzU9Txc2V9ujZwHtWEj7SgRP/Tci
	 uQExTrsgimlV9RmjMRue/NEdFWINzydxqyQnJHqUM12+54DPBasIrgAq74jIxqrIfm
	 1qlQZLY6OmWlvAyoLJwhIgFRX1Sb7FJHkJzQ1l1GTD1uYhPSimnFslm+ir6En5GsO0
	 0Eo+4gqeo229jZ+/rNrMpf///rlMJYgCpnHPQh1hyvoBNIPy/QJzY3TQ2kL9Pg6cig
	 6TNsk8jjoBXZQ==
Message-ID: <sashiko-outbox-264713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] watchdog: histb: Add HiSilicon STB watchdog
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Yang" <mmyangfl@gmail.com>, linux-watchdog@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211223853.1543818-3-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
 <20261211223853.1543818-3-mmyangfl@gmail.com>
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
Date: Fri, 11 Dec 2026 23:00:35 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] watchdog: histb: rollover race in histb_wdt_get_timeleft()
- [Medium] watchdog: histb: clk_enable() in atomic histb_wdt_restart()
  risks deadlock
- [Medium] watchdog: histb: clk_unprepare() on enabled clock during
  nowayout unbind
- [Medium] watchdog: histb: double clk_disable() in histb_wdt_stop()
  during reboot
- [Medium] watchdog: histb: TOCTOU race re-arms watchdog in
  histb_wdt_set_timeout()
--

commit 18d68391cea51f2ac7aed5718bc050899f475f3e
Author: David Yang <mmyangfl@gmail.com>

watchdog: histb: Add HiSilicon STB watchdog driver

This commit adds a platform driver for the HiSilicon STB watchdog timer,
which shares the SP805 register layout but differs in lock, reload, and
probe semantics.

> diff --git a/drivers/watchdog/histb_wdt.c b/drivers/watchdog/histb_wdt.c
> new file mode 100644
> index 0000000000000..3a6789be82871
> --- /dev/null
> +++ b/drivers/watchdog/histb_wdt.c

[ ... ]

> +static int histb_wdt_stop(struct watchdog_device *wdd)
> +{
> +	struct histb_wdt *wdt =3D watchdog_get_drvdata(wdd);
> +	void __iomem *base =3D wdt->base;
> +
> +	spin_lock(&wdt->lock);
> +	writel_relaxed(HISTB_WDT_UNLOCK_KEY, base + HISTB_WDT_LOCK);
> +	writel_relaxed(0, base + HISTB_WDT_CONTROL);
> +	writel_relaxed(HISTB_WDT_LOCK_KEY, base + HISTB_WDT_LOCK);
> +	readl_relaxed(base + HISTB_WDT_LOCK);
> +	spin_unlock(&wdt->lock);
> +
> +	clk_disable(wdt->clk);
> +
> +	return 0;
> +}

[Severity: Medium]
Can histb_wdt_stop() call clk_disable() twice during reboot?

Because probe calls watchdog_stop_on_reboot(), kernel_restart_prepare()
invokes watchdog_reboot_notifier() -> histb_wdt_stop() while userspace is
still running, without holding wd_data->lock or clearing WDOG_ACTIVE.  If
userspace then closes /dev/watchdog cleanly, watchdog_stop() still sees
WDOG_ACTIVE set and calls histb_wdt_stop() a second time.

The second call writes MMIO registers after the clock was disabled and
calls clk_disable() with enable_count already at 0, triggering the WARN in
clk_core_disable().  Keeping wdt->clk enabled via
devm_clk_get_optional_enabled(), or tracking clock state under wdt->lock,
would prevent the imbalance.

[ ... ]

> +	wdt->load_val =3D load;
> +	/* roundup timeout to closest positive integer value */
> +	wdd->timeout =3D div_u64((load + 1) * 2 + (rate / 2), rate);
> +
> +	if (watchdog_active(wdd)) {
> +		spin_lock(&wdt->lock);
> +		histb_wdt_arm(wdt, wdt->load_val);
> +		spin_unlock(&wdt->lock);
> +	}

[Severity: Medium]
Can histb_wdt_set_timeout() re-arm the watchdog after histb_wdt_stop()
disables it?

wdt->load_val is updated and watchdog_active(wdd) is checked outside
wdt->lock.  watchdog_cdev_unregister() calls watchdog_stop() before taking
wd_data->lock, so an in-flight WDIOC_SETTIMEOUT ioctl can race with unbind:

CPU0                              CPU1
watchdog_cdev_unregister()        watchdog_ioctl(WDIOC_SETTIMEOUT)
                                    histb_wdt_set_timeout()
                                      watchdog_active(wdd) =3D=3D true
  watchdog_stop()
    histb_wdt_stop()
      spin_lock(&wdt->lock)
      disable & lock hardware
      spin_unlock(&wdt->lock)
      clk_disable(wdt->clk)
    clear WDOG_ACTIVE
                                      spin_lock(&wdt->lock)
                                      histb_wdt_arm()  <-- re-arms watchdog

histb_wdt_arm() unconditionally unlocks and enables the counter, so CPU1
writes MMIO registers after clk_disable() and leaves the watchdog armed
after unbind, which can trigger an unexpected reset.  Tracking running
state and updating wdt->load_val under wdt->lock would close the race.

[ ... ]

> +static unsigned int histb_wdt_get_timeleft(struct watchdog_device *wdd)
> +{
> +	struct histb_wdt *wdt =3D watchdog_get_drvdata(wdd);
> +	u64 value;
> +
> +	spin_lock(&wdt->lock);
> +	value =3D readl_relaxed(wdt->base + HISTB_WDT_VALUE);
> +	if (!(readl_relaxed(wdt->base + HISTB_WDT_RIS) & HISTB_WDT_INT_MASK))
> +		value +=3D (u64)wdt->load_val + 1;
> +	spin_unlock(&wdt->lock);
> +
> +	return div_u64(value, wdt->rate);
> +}

[Severity: Medium]
Is there a rollover race between reading HISTB_WDT_VALUE and
HISTB_WDT_RIS?

If stage 1 wraps to 0 and sets HISTB_WDT_INT_MASK in HISTB_WDT_RIS between
the two readl_relaxed() calls (with local IRQs still enabled under
spin_lock()), value holds a near-zero stage-1 count while HISTB_WDT_RIS is
observed as set.  (u64)wdt->load_val + 1 is then skipped, so
histb_wdt_get_timeleft() reports 0 seconds when half the timeout remains.

Sampling HISTB_WDT_RIS before and after reading HISTB_WDT_VALUE and
retrying if it changed avoids this rollover race.

[ ... ]

> +static int
> +histb_wdt_restart(struct watchdog_device *wdd, unsigned long mode, void =
*cmd)
> +{
> +	struct histb_wdt *wdt =3D watchdog_get_drvdata(wdd);
> +
> +	/*
> +	 * For reset, we start the WDT clock and leave it running.
> +	 * The clock was prepared at probe time; only clk_enable() is
> +	 * safe in this atomic (restart notifier) context.
> +	 */
> +	clk_enable(wdt->clk);
> +	/*
> +	 * Other CPUs may have been stopped while holding wdt->lock, arm without
> +	 * taking it.
> +	 */
> +	histb_wdt_arm(wdt, 1);

[Severity: Medium]
Can clk_enable() deadlock or sleep in atomic context during
histb_wdt_restart()?

machine_restart() disables local IRQs and stops secondary CPUs via
smp_send_stop() before invoking do_kernel_restart() -> histb_wdt_restart().
Even though wdt->lock is skipped here, clk_enable() still takes the global
clock enable_lock spinlock (and any provider spinlock).

If another CPU was halted while inside clk_enable() or clk_disable() for
any clock, enable_lock spins forever and hangs the reboot.  On
CONFIG_PREEMPT_RT, acquiring the sleeping spinlock_t with hard IRQs
disabled also triggers a sleep-in-atomic bug.  Keeping the clock enabled
via devm_clk_get_optional_enabled() removes the need to call clk_enable()
here.

[ ... ]

> +	/*
> +	 * Keep the clock prepared for the lifetime of the driver:
> +	 * .restart() runs in atomic context and may only call clk_enable().
> +	 */
> +	wdt->clk =3D devm_clk_get_optional_prepared(dev, NULL);

[Severity: Medium]
Will devres unprepare wdt->clk while it is still enabled if the device is
unbound with nowayout set?

histb_wdt_start() calls clk_enable() without taking a matching prepare
reference.  If userspace sets WDOG_NO_WAY_OUT via sysfs and unbinds the
platform device, devm_watchdog_unregister_device() -> watchdog_stop()
returns -EBUSY without calling histb_wdt_stop(), leaving enable_count at 1.

Devres teardown then runs clk_unprepare(wdt->clk), which hits the
WARN(core->enable_count > 0, "Unpreparing enabled %s\n", ...) in
clk_core_unprepare() and leaks the clock enable count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211223853.1543=
818-1-mmyangfl@gmail.com?part=3D2
