Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798841957;
	b=nI4GAenRkOwu4kYKneB24nhMOHJ6dzZQrpffSXBlUsletNcFqmaGKgPHHAJXzW2TuY9C
	 HS5dbiKqWGKPOrzzReDBPcy1kZTGhjHrTCIEl6CK1OcI4aEdZLoR/iRbjVRk+XFKOEYvY
	 fxWL78ouhsi6RnyHlSUiZ8abmljyVz1DqNEK4/uKhHZLqZx+fHj6Hx94Hu2Ge82gpqBGP
	 PRYbJHJA5iobsHLcGI6JGUBnTBHkyTSZFsdreCubReoqKh6+XNDcnVGSDF/SWd6PYediw
	 UvX2PyXfYrXop+5aSRw9ezmBG1VVO1zdvTiFI61u7hqOBwXT8v3HhmnbQjai3uwhn+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841957;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=exttqWSUXBg5OQ19KYg6YAqPFCHvo+jtfRAncRp2+Ms=;
	b=HPlKr4drwcFqfX3DcwvsDJCaBBWfCPFAHhhwBRyxD69+NXSUwiCKMYdhHBsUL/IoMB57
	 toJc3mAfnKhEC22zWc14pOxyNu/JP89tOmpiPxf1aTKS+piSgvQMknK312Jvupr43hDeX
	 q4oMe2J85fKPjqAicUlqeA5JRy9Eo2VP7nfn/OI+O5CMowAVcmmI3rmN7uxsxl5XzgIIn
	 CpN5ALDf6DdrmkWgMXExpmFuuotEWrFGc+iGcBLZZnIcLmAjKfRwkxlT3pYk4pfKNxblo
	 6I0c83eWCj2L+1L4jT2uSzByhF2Bj/zAzua7Zx/Ed0Wxqw8TYgv6EFim3LJdDclenkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T90HK3G5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF7B606A6BA;
	Fri,  1 Jan 2027 22:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T90HK3G5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5B681F000D3;
	Fri,  1 Jan 2027 22:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798841956;
	bh=exttqWSUXBg5OQ19KYg6YAqPFCHvo+jtfRAncRp2+Ms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T90HK3G5ENwUqUP+LGdBJ/S5JQ1OlycQuZ5sBpJIH3/UpCm27iD+w6Im9oX+PcFJP
	 FaV/AmxpB1DGMgShYbyN80Pla0h0a75UruQSuyBKOeG0V/AJnPbaMs+pCoLrt0ytcc
	 Gb/LaE8GVFyQawcOyPLl6gmgIAcI7tICYzdmP64lrFuq8I7kyt+bXP7seCw0A9iv2C
	 b4rGCqC4m3OAE3WfzNuPsp0jY0fgZvnamTRQ3TvaUYSnEpJ0ShiyA4pLlcNbMVELtZ
	 9byWOd0Qn7C++NRPR1h+JHjeMx7wzvHQVTjsE09rl6BB8m7mgtUJdjvk3cHKZGFVpY
	 C/tKP0LoPkSMA==
Message-ID: <sashiko-outbox-295059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] watchdog: gpio: Support reset-enable GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anatoliy Oleinikov" <admin@wizle.tech>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270101-gpio-wdt-enable-gpios-v7-2-9c1e3c7b6673@wizle.tech>
References: <20270101-gpio-wdt-enable-gpios-v7-0-9c1e3c7b6673@wizle.tech>
 <20270101-gpio-wdt-enable-gpios-v7-2-9c1e3c7b6673@wizle.tech>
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
Date: Fri, 01 Jan 2027 22:19:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] watchdog: gpio: gpio_wdt_stop() race leaves WDOG_HW_RUNNING
  set
- [Medium] watchdog: gpio: probe configures feed GPIO before
  reset-enable-gpios
- [Medium] watchdog: gpio: unbind leaves reset-enable-gpios asserted and
  armed
- [Low] watchdog: gpio: probe error path skips reset-enable retry on
  stop error
--

commit 05dca3b6025413bbd1610be4b12ba7757ba7794a
Author: Anatoliy Oleinikov <admin@wizle.tech>

watchdog: gpio: Support reset-enable GPIOs

This commit adds support for optional reset-enable-gpios that gate the
watchdog reset output, asserting them once the watchdog is fed and
deasserting them before stopping.  It also adds a mutex to serialize
driver operations against the reboot notifier and checks GPIO call
errors.

> diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
> index 4f4f9e9a70312..975e36be5b9fc 100644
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
> +	/* The core and the reboot notifier may both stop the watchdog */
> +	if (!priv->running)
> +		return 0;
> +
> +	if (priv->always_running) {
> +		set_bit(WDOG_HW_RUNNING, &wdd->status);
> +		return 0;
> +	}
> +
> +	/*
> +	 * The core has cleared WDOG_HW_RUNNING, and after an error it would fe=
ed
> +	 * the watchdog only until the timeout. Set the bit again and return 0,=
 so
> +	 * that the worker of the core keeps feeding it.
> +	 */
> +	ret =3D gpio_wdt_set_reset_enable(priv, false);
> +	if (ret) {
> +		dev_err(wdd->parent, "cannot deassert the reset-enable GPIOs: %d\n", r=
et);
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
Can a race between watchdog_reboot_notifier() and watchdog_stop() leave
WDOG_HW_RUNNING set after the hardware watchdog is disabled?

watchdog_reboot_notifier() calls wdd->ops->stop() without holding
wd_data->lock.  If gpio_wdt_set_reset_enable(priv, false) fails
transiently on the reboot notifier path while watchdog_stop() is waiting
on priv->lock, the error path sets WDOG_HW_RUNNING again without
wd_data->lock and leaves priv->running true:

CPU0 (watchdog_stop)            CPU1 (watchdog_reboot_notifier)
clear_bit(WDOG_HW_RUNNING, ...)
gpio_wdt_stop()
                                gpio_wdt_stop()
                                  lock(&priv->lock)
  lock(&priv->lock) [blocks]
                                  gpio_wdt_set_reset_enable(false) fails
                                  set_bit(WDOG_HW_RUNNING, ...) <-- clobbers
                                  unlock(&priv->lock)
  gpio_wdt_set_reset_enable(false) succeeds
  priv->running =3D false
  gpio_wdt_disable(priv)
  unlock(&priv->lock)

Back in watchdog_stop(), returning 0 does not clear WDOG_HW_RUNNING
again, leaving it set while priv->running is false.  watchdog_release()
then skips module_put() and put_device(), and any later watchdog_start()
routes to gpio_wdt_ping() and silently fails to start the hardware.

[ ... ]

> @@ -171,6 +294,14 @@ static int gpio_wdt_probe(struct platform_device *pd=
ev)
>  		priv->wdd.bootstatus =3D val ? WDIOF_CARDRESET : 0;
>  	}
> =20
> +	/* A running watchdog keeps the state of these lines until it is fed */
> +	priv->reset_enable =3D devm_gpiod_get_array_optional(dev, "reset-enable=
",
> +							   priv->always_running ?
> +							   GPIOD_ASIS : GPIOD_OUT_LOW);
> +	if (IS_ERR(priv->reset_enable))
> +		return dev_err_probe(dev, PTR_ERR(priv->reset_enable),
> +				     "failed to get reset-enable-gpios\n");

[Severity: Medium]
Should priv->reset_enable be requested before priv->gpiod in
gpio_wdt_probe()?

When always-running is not set, priv->gpiod has already been configured
as GPIOD_IN or GPIOD_OUT_LOW before this call deasserts
reset-enable-gpios.  If reset-enable-gpios is initially asserted,
reconfiguring the feed GPIO first can cause a spurious edge or drive the
active-counting level while the reset output is still gated on.

If devm_gpiod_get_array_optional() returns -EPROBE_DEFER, priv->gpiod is
also left reconfigured across the deferred probe.  Because
priv->always_running is already read earlier, acquiring
priv->reset_enable before priv->gpiod avoids both issues.

[ ... ]

> @@ -207,10 +342,23 @@ static int gpio_wdt_probe(struct platform_device *p=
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
> +	}
> +
> +	ret =3D devm_watchdog_register_device(dev, &priv->wdd);
> +	if (ret) {
> +		/* Nothing feeds the watchdog any more, so it must not stay armed */
> +		if (priv->reset_enabled)
> +			gpio_wdt_set_reset_enable(priv, false);

[Severity: Low]
Can this skip deasserting reset-enable-gpios if a prior gpio_wdt_stop()
failed during registration cleanup?

gpio_wdt_set_reset_enable(priv, false) clears priv->reset_enabled even
when deasserting a line fails, so that the next ping asserts all lines
again.

If userspace arms the watchdog during registration and a later failure
calls watchdog_stop() with a transient deassertion error,
priv->reset_enabled is already false here.  This path then skips the
retry before gpio_wdt_disable(), leaving reset-enable-gpios asserted.

> +		if (priv->running && !adopt)
> +			gpio_wdt_disable(priv);
>  	}

[Severity: Medium]
Does unbinding the device leave reset-enable-gpios asserted while
nothing feeds the watchdog?

This teardown only runs when devm_watchdog_register_device() fails.  On
unbind, devm_watchdog_unregister_device() cancels the ping worker
without stopping the hardware, because WDOG_STOP_ON_UNREGISTER is unset
and gpio_wdt_driver has no .remove callback.

Devres then releases the GPIOs without changing their output levels,
leaving reset-enable-gpios asserted until hw_margin_ms expires and
resets the system.  A devm_add_action_or_reset() action registered
before devm_watchdog_register_device() would handle both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-gpio-wdt-e=
nable-gpios-v7-0-9c1e3c7b6673@wizle.tech?part=3D2
