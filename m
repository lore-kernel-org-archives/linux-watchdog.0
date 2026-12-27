Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370046;
	b=MgCY9YVGdRQKNEY1U1hWhQLExAdtrhv+h1LgdfVPpcb0XwV8AMhvTWAJ63HzTePO12hE
	 +FIXtIrHzuwEP7+hI7Lxk1nSjJSo1uE6/QVsVO1Bwz5X9JDcIMVCKlvTocL/5/lKWQKFR
	 HryyPf8PVPCFc0eeJoQHkofUaZn9/V7JV+dJWu2IfxyROM8op6JAaeo1AAmY4bESBLz9q
	 +jkqUitfFJ5YjqNlFK0/dGz4rv3I9J+dmuRp6mPl6/JsGhDoGyy5i1umUYaHcPiV/o5F8
	 I0mO7yAXSt+EAlKqkuaetx06pmv1/RpZ6ycPDJUEiuoU/hVx5TuH3K+IILif/4RDG9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jN+DBp0DVrmApuiDtph+UDvw45bYm/6VoBisdgfjsYI=;
	b=HbHRmFhAvCLnBtBIv1PKUkG0o8H4Z5Olx0qWWDy1Jo/TAnp3vH8cSZNcj7QQHvDRIKpp
	 w45wCdsOcBF+uxrex2YwsxqL78xpVcUGcwA9Z4c8KjAh592rdNc2ZshaDMAoXVgbITity
	 kcL8vQ92trQn7X+AF+HrZIL6jUWFOuuHWjqZd/qdXC19y2cZTrlwu1ETXtNzlWQdcHL10
	 +ObZK/0YFWBcUneTtmTX5vvj9CImSjugv6Ci0PpSxkEPK7vVTZfZiAfT9gYddhCgSmwxE
	 g/jTa2Govcs5SfNi6mBs+iiuezmZZ2kEPGEIlI7g359OqnwmohU6/HgMFXNhiBpXq8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BmX6/Ejn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D700606A31A;
	Sun, 27 Dec 2026 11:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmX6/Ejn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 593591F000D9;
	Sun, 27 Dec 2026 11:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798370045;
	bh=jN+DBp0DVrmApuiDtph+UDvw45bYm/6VoBisdgfjsYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BmX6/EjnVyYwooFGK0jOBM9fanZElV1KOkUc4KSGhCwqy4SOZYeXnyHosFLyXeobG
	 LOOiGMS0Ie9fLsh3q68jmUaaLXiYuQvtLn+hst/6wpsPikCAtTF3DfPpws5GVVjlWy
	 gv3v3800kdT7p316XiDwu8GcPb/r8f/69NT8/bNjvo10WH4EWNTn80OeoagZZpNhu7
	 nDweG5yVad90ikGpVlziYHPjT0UmoZhSjwtzSV1hgpCZY928MMICAOE55S4JIZb2Sr
	 Q/uzfxo0h1EDqforQCreIIX10KO1dX7SMiQWJUpCYhrRpfj+S4KQSW1bDwsLGVD1f+
	 UKSge0NnfQSHg==
Message-ID: <sashiko-outbox-289545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] watchdog: gpio: Support reset-enable GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anatoliy Oleinikov" <admin@wizle.tech>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-gpio-wdt-enable-gpios-v5-2-d9a0f9182e78@wizle.tech>
References: <20261227-gpio-wdt-enable-gpios-v5-0-d9a0f9182e78@wizle.tech>
 <20261227-gpio-wdt-enable-gpios-v5-2-d9a0f9182e78@wizle.tech>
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
Date: Sun, 27 Dec 2026 11:14:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: gpio: reset-enable GPIOs left asserted on
  registration failure
--

commit 3f268991a1c407e399094eb37a056eb58ac6b137
Author: Anatoliy Oleinikov <admin@wizle.tech>

watchdog: gpio: Support reset-enable GPIOs

This commit adds support for optional reset-enable-gpios to gpio_wdt,
asserting them once the watchdog is fed and deasserting them before
stopping, while serializing operations with a driver mutex and checking
GPIO errors.

> diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
> index 4f4f9e9a70312..c249a7c776c1a 100644
> --- a/drivers/watchdog/gpio_wdt.c
> +++ b/drivers/watchdog/gpio_wdt.c

[ ... ]

> @@ -207,10 +331,18 @@ static int gpio_wdt_probe(struct platform_device *p=
dev)
>  		if (ret)
>  			return ret;
>  	} else if (priv->always_running) {
> -		gpio_wdt_start(&priv->wdd);
> +		/* Not enabled before the core feeds it, as registration may be deferr=
ed */
> +		ret =3D gpio_wdt_run(priv);
> +		if (ret)
> +			return ret;
> +		set_bit(WDOG_HW_RUNNING, &priv->wdd.status);
>  	}
> =20
> -	return devm_watchdog_register_device(dev, &priv->wdd);
> +	ret =3D devm_watchdog_register_device(dev, &priv->wdd);
> +	if (ret && priv->always_running && !adopt)
> +		gpio_wdt_disable(priv);
> +
> +	return ret;
>  }

[Severity: Medium]
Can this leave reset-enable-gpios asserted when
devm_watchdog_register_device() fails?

When always_running is set, watchdog_cdev_register() sees WDOG_HW_RUNNING
and starts an immediate zero-delay ping timer before misc_register(),
cdev_device_add(), and register_reboot_notifier() without holding
wd_data->lock across those steps:

probe                             watchdog_kworker
devm_watchdog_register_device()
  watchdog_cdev_register()
    hrtimer_start(..., 0, ...)
                                  watchdog_ping_work()
                                    gpio_wdt_ping()
                                      gpio_wdt_set_reset_enable(priv, true)
    misc_register() fails
    kthread_cancel_work_sync(...)
  returns error
gpio_wdt_disable(priv)            <-- reset-enable-gpios still asserted

Because WDOG_ACTIVE and WDOG_STOP_ON_UNREGISTER are unset, the core unwind
skips watchdog_stop().  Back in gpio_wdt_probe(), gpio_wdt_disable() runs
with reset-enable-gpios still asserted (and adopt skips cleanup), leaving
the reset output armed with nothing feeding it until hw_margin_ms expires.

Deasserting priv->reset_enable when priv->reset_enabled is true before
disabling the watchdog would avoid leaving the reset lines armed on probe
failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-gpio-wdt-e=
nable-gpios-v5-0-d9a0f9182e78@wizle.tech?part=3D2
