Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616832;
	b=WdKmFn+IQjTryTMpVDdYeaWch+12u+7G2WcdrjmHM8FzD89sEhsB48odY1gZBwoRObqc
	 uRjvtmiSaeWrC8vxefcWetMXbDg9Lb7jtgUa5ZZuG4+jWhr07XHsXhYOsLWJPc4sXuIsg
	 KOKrt+0PZEYp5E7dka3PQG2Z6CWcVt9S6rocrYXrxUDvxPLoEHcnoscdeZ/ZK/Gh/NLhT
	 TidmnMbHiKVf5xkN/MbNV6C8DdM+/kLKaH/SvGnUKGd0xwfjawQdVfQmM1sSXzy7U2Uo/
	 CekY2s4dSXS//mEp4lvBbYiiw0sCOi1G/CsXX7kRcdlRJRyOW3IBbwl9r0OXIXenuJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cr3kgZRjtGfDUzhNDZGIGTmLGf1lJAyDAQorK8hMpxU=;
	b=Uetnc62l8gR0mxEpBXxYh84kcJO1iaUtPTD7F40hizQgZfhwfK0j3XKNLq5uAcN2qOSf
	 n6jo74uhXXO4MNh+ZczMTH09bjhBu4AgpcjEldDnzGwqJLqQtWzPMza9MSSvsFCa+Dwox
	 yS6Yn9IP/yYVNc7HCI4x84TOTxs6/IOiijrbzUALImFZ9ySTnKr+WYFC/d5WdLFeXu9+G
	 b9ORbnhKANU9DqWxNVbm0VgHI8Egi1L4b4kw0SWDuSQHBrvhfghs6IWl4117iWDKmqZO3
	 OSwXGkf62453ADai/e60TpHMOG7+gdimDpAtrLTvA+3SrVFpEcJ/UWvv0iWwpC4v69w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiuWBYmC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41907606A31F;
	Wed, 30 Dec 2026 07:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiuWBYmC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCA0D1F000D9;
	Wed, 30 Dec 2026 07:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616832;
	bh=cr3kgZRjtGfDUzhNDZGIGTmLGf1lJAyDAQorK8hMpxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OiuWBYmCkrX6tiiK2ya+491eflAcdK2loRvEeq+D9upBJtXB1jmClCbP/nLm64I1P
	 ELT786yihwyCR24tE1gcyroRroSBRgzWG7sDY5gg1zOiZ/exW+9eXVJZrNEl3Vgt4f
	 PM2grWvcOy9QZ8jyxE4nsEYy+ickAa9w9iqNni9JVjvBthxZFIqLYdVcGIpO6wzL38
	 8/DeCB3bSeTxyuzgYwvaJ6++O6VCgrVvKFmBSyNX3HvlFJo2lEMlRMJV+n0kQzsW/l
	 zkua5BWoIAac719zlFtAoXpEQK1+d24YERjGMJJ3uUuIdY2Z8ejepcvgdQAjb4aGpy
	 SbdnQLx1J+Jlg==
Message-ID: <sashiko-outbox-292442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] watchdog: gpio: Support reset-enable GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anatoliy Oleinikov" <admin@wizle.tech>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-gpio-wdt-enable-gpios-v6-2-7a3db5772973@wizle.tech>
References: <20261229-gpio-wdt-enable-gpios-v6-0-7a3db5772973@wizle.tech>
 <20261229-gpio-wdt-enable-gpios-v6-2-7a3db5772973@wizle.tech>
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
Date: Wed, 30 Dec 2026 07:47:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] watchdog: gpio: gpio_wdt_stop() feed bypasses
  min_hw_heartbeat_ms
- [Medium] watchdog: gpio: reset-enable GPIOs left asserted on
  registration failure
- [Medium] watchdog: gpio: gpio_wdt_stop() races with reboot notifier on
  running state
--

commit 9ac31d830ad3fee3544e4bd427ebee18a6fb74ac
Author: Anatoliy Oleinikov <admin@wizle.tech>

watchdog: gpio: Support reset-enable GPIOs

This commit adds support for optional reset-enable-gpios in the GPIO
watchdog driver, asserting them once the watchdog is fed and deasserting
them before stopping it.  It also adds a mutex to serialize operations
with the reboot notifier and checks GPIO call errors.

> diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
> index 4f4f9e9a70312..0109d8a3b20a8 100644
> --- a/drivers/watchdog/gpio_wdt.c
> +++ b/drivers/watchdog/gpio_wdt.c

[ ... ]

>  static int gpio_wdt_stop(struct watchdog_device *wdd)
>  {
>  	struct gpio_wdt_priv *priv =3D watchdog_get_drvdata(wdd);
> +	int ret;
> =20
> -	if (!priv->always_running) {
> -		gpio_wdt_disable(priv);
> -	} else {
> +	guard(mutex)(&priv->lock);
> +
> +	if (priv->always_running) {
> +		set_bit(WDOG_HW_RUNNING, &wdd->status);
> +		return 0;
> +	}
> +
> +	/*
> +	 * The core has cleared WDOG_HW_RUNNING, and after an error it would fe=
ed
> +	 * the watchdog only until the timeout. Feed it now and keep it running.
> +	 */
> +	ret =3D gpio_wdt_set_reset_enable(priv, false);
> +	if (ret) {
> +		dev_err(wdd->parent, "cannot deassert the reset-enable GPIOs: %d\n", r=
et);
> +		gpio_wdt_feed(priv);

[Severity: Medium]
Can this direct gpio_wdt_feed() violate min_hw_heartbeat_ms on a windowed
watchdog?

During a magic close, watchdog_write() feeds the watchdog right before
watchdog_release() calls watchdog_stop() -> gpio_wdt_stop().  If
gpio_wdt_set_reset_enable() fails, gpio_wdt_feed() runs microseconds after
the previous ping and can trigger an immediate hardware reset.

Even when enough time has elapsed, bypassing __watchdog_ping() leaves
wd_data->last_hw_keepalive stale, so the next core ping can still arrive
too early when min_hw_heartbeat_ms exceeds half the heartbeat interval.

>  		set_bit(WDOG_HW_RUNNING, &wdd->status);
> +		return 0;
>  	}
> =20
> +	priv->running =3D false;
> +	gpio_wdt_disable(priv);
> +
>  	return 0;
>  }

[Severity: Medium]
Can a concurrent watchdog_reboot_notifier() and watchdog_stop() corrupt
WDOG_HW_RUNNING or double-stop the watchdog?

Unlike gpio_wdt_ping(), gpio_wdt_stop() does not check priv->running after
taking priv->lock, and watchdog_reboot_notifier() calls ops->stop() without
wd_data->lock:

CPU0                              CPU1
watchdog_reboot_notifier()        watchdog_release()
  watchdog_hw_running(wdd) =3D=3D 1     mutex_lock(&wd_data->lock)
  gpio_wdt_stop()                   watchdog_stop()
    /* blocks on priv->lock */        clear_bit(WDOG_HW_RUNNING, ...)
                                      gpio_wdt_stop()
                                        /* succeeds, priv->running =3D fals=
e */
                                    mutex_unlock(&wd_data->lock)
                                    module_put() / put_device(&wd_data->dev)
    /* acquires priv->lock */
    gpio_wdt_set_reset_enable(false)  /* fails */
    set_bit(WDOG_HW_RUNNING, ...)  <-- WDOG_HW_RUNNING set after put

When watchdog_cdev_unregister() later sees WDOG_HW_RUNNING set with the
device closed, it performs a second module_put() and put_device(), risking
a refcount underflow and use-after-free of wd_data.

In the opposite order, the second stop runs on an already disabled watchdog
and can also leave WDOG_HW_RUNNING set while priv->running is false, which
turns later gpio_wdt_ping() calls into no-ops.

[ ... ]

> @@ -207,10 +338,18 @@ static int gpio_wdt_probe(struct platform_device *p=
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
Can a failed devm_watchdog_register_device() leave reset-enable-gpios
asserted?

When WDOG_HW_RUNNING is set, watchdog_cdev_register() starts an immediate
ping timer before misc_register(), cdev_device_add(), and
register_reboot_notifier().  The kworker can run gpio_wdt_ping() and assert
reset-enable-gpios before one of those steps fails.

On that error path, the core drains the worker without calling
watchdog_stop(), because WDOG_ACTIVE is clear and WDOG_STOP_ON_UNREGISTER
is unset.  gpio_wdt_probe() then calls gpio_wdt_disable() with
reset-enable-gpios still asserted, or skips cleanup in the adopt path.

The same happens if userspace opens the chardev before
register_reboot_notifier() fails, leaving the reset output armed with
nothing feeding the watchdog.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-gpio-wdt-e=
nable-gpios-v6-0-7a3db5772973@wizle.tech?part=3D2
