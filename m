Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309924;
	b=fO0tEufHWyHSWkX2vovWDOYi1Ifh0pnPmEmS0RUZQFYY2jZA6w7ZKjjb4zdTnEwNN79o
	 1yMRx/ZpZXeCtyUKG8s0Kos6V6tJnF5r28V34A9/jqSx5A2P7CLb0UsekXf1+aZtLZWaT
	 tUXrBieIVzQu9j7lYGwMyHNCNge+UuCFjrTGwBp791LDJcNl3UPP+GMF6luuYgKxUUAG2
	 ZRGS1ARMbk7qTT+yRlsSf12ZdOZjFBHe1ETXYQBByVQA+xmTYBhVaWmocr0gw8kabu869
	 e0ISJ0tqMWdMF96olnxMsfHXdeiKpvZvtelZQF37/0wv7mDVTbO9a9w7YH63lXM7FgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l9OAIvzckeRKW1MBqHjFg+u6+brioAlQOzQHtWIPOsI=;
	b=iv+Z1Wua0/NyvRTIoiMdEhuPsGskIWwNQYaL0mPgY/iSZU73LY3zstkmEBXhx0/PcO3B
	 5v9w1ZgI3KRAIw3BDNimu3YPMv8B8AM7udJpaSOwzBaM+yXg0NiMeYYe8PXPDMuTX96Re
	 i6ZQhDEolqVSryDTxeRGtWXBwDGVK2e9bw7990J80w13DzeJNYoQFu8/CMhtWIWkYpGLa
	 Na5bdtEOuVFZNrvakU8UAxTzv8L31LMkjr+Z32g8pr1qhBEzoZofalImQBMsiZJkOKGdT
	 89VOo6YN+mOtLKwT0L3O9un7RYw2d6tr7kkTq6BsHpUHMt/z/ECcaNl9BOaxyNbhlHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIaTVSaX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE880606A31D;
	Tue, 15 Dec 2026 04:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIaTVSaX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3283B1F00936;
	Tue, 15 Dec 2026 04:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309924;
	bh=l9OAIvzckeRKW1MBqHjFg+u6+brioAlQOzQHtWIPOsI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CIaTVSaXy+NhjH/eukdm/V5EF8iKNusxG+o7U5IJlvSXDfuEJgfUPZ7brrHr5q9lg
	 6pEg26g5tyN8GRtQr278yPyvd6xNBqaAMk8+6s/qzJLXzUXGLmTKaUWFOj29+o35QV
	 G448K4EHvQSp7mXTpjtNxUJDEZ9hWfmt5K9FIM0pPOnl2Z/2kRRBfdQVeAZV/rfEyD
	 OkLFPrftTq6xx7wOn48/S44z5diW0PCiY9XI6INAuXhcyA1KeygKNn6Y/5tm3BfWbw
	 OgnUhlaYWCtDc4K1B3PCMSxNNLgwGQ9FfCHWGOUWvofQ/B2H9eO2zChjV7B3IjGVxJ
	 TrvCb222UKoZA==
Message-ID: <sashiko-outbox-269993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] watchdog: gpio: Support enable GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anatoliy Oleinikov" <admin@wizle.tech>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-gpio-wdt-enable-gpios-v4-2-864dc3536a14@wizle.tech>
References: <20261215-gpio-wdt-enable-gpios-v4-0-864dc3536a14@wizle.tech>
 <20261215-gpio-wdt-enable-gpios-v4-2-864dc3536a14@wizle.tech>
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
Date: Tue, 15 Dec 2026 04:45:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] watchdog: gpio: gpio_wdt_start() leaks WDOG_HW_RUNNING on
  enable error
- [Medium] watchdog: gpio: stale priv->enabled after partial
  gpio_wdt_stop() error
- [Low] watchdog: gpio: unchecked feed GPIO errors before asserting
  enable-gpios
--

commit 674ef42d116d6dfab99d22d9fed7381e9e3d7a36
Author: Anatoliy Oleinikov <admin@wizle.tech>

watchdog: gpio: Support enable GPIOs

This patch adds optional enable-gpios support to the GPIO watchdog driver,
asserting the enable lines after feeding the watchdog and deasserting them
before stopping it, serialized with a driver mutex.

> diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
> index 4f4f9e9a70312..ba0ef84df98d5 100644
> --- a/drivers/watchdog/gpio_wdt.c
> +++ b/drivers/watchdog/gpio_wdt.c

[ ... ]

> +static int gpio_wdt_set_enable(struct gpio_wdt_priv *priv, bool value)
> +{
> +	int err, ret =3D 0;
> +
> +	if (!priv->enable)
> +		return 0;
> +
> +	/* Drive all lines even if one fails, and report the first error */
> +	for (unsigned int i =3D 0; i < priv->enable->ndescs; i++) {
> +		err =3D gpiod_direction_output(priv->enable->desc[i], value);
> +		if (err && !ret)
> +			ret =3D err;
> +	}
> +
> +	if (!ret)
> +		priv->enabled =3D value;
> +
> +	return ret;
> +}

[Severity: Medium]
Can priv->enabled stay true after a partial failure in gpio_wdt_stop()?

With two enable-gpios, if gpio_wdt_set_enable(priv, false) succeeds on one
line and fails on the other, that line is deasserted in hardware while
priv->enabled remains true.  Since the watchdog only resets the system
when all enable lines are asserted, the reset output is now disarmed.

gpio_wdt_stop() still returns the error so the core keeps WDOG_ACTIVE and
WDOG_HW_RUNNING set, and later gpio_wdt_ping() calls skip
gpio_wdt_set_enable(priv, true).  Clearing priv->enabled whenever value is
false would let the next ping re-assert all enable lines.

[ ... ]

> -static int gpio_wdt_ping(struct watchdog_device *wdd)
> +static void gpio_wdt_feed(struct gpio_wdt_priv *priv)
>  {
> -	struct gpio_wdt_priv *priv =3D watchdog_get_drvdata(wdd);
> -
>  	switch (priv->hw_algo) {
>  	case HW_ALGO_TOGGLE:
>  		/* Toggle output pin */
> @@ -64,19 +87,46 @@ static int gpio_wdt_ping(struct watchdog_device *wdd)
>  		gpiod_set_value_cansleep(priv->gpiod, 0);
>  		break;
>  	}
> -	return 0;
>  }
> =20
> -static int gpio_wdt_start(struct watchdog_device *wdd)
> +static int gpio_wdt_ping(struct watchdog_device *wdd)
>  {
>  	struct gpio_wdt_priv *priv =3D watchdog_get_drvdata(wdd);
> =20
> +	guard(mutex)(&priv->lock);
> +
> +	/* The reboot notifier may have stopped the watchdog under a pending pi=
ng */
> +	if (!priv->running)
> +		return 0;
> +
> +	gpio_wdt_feed(priv);
> +
> +	/* A watchdog running since probe is enabled once the core feeds it */
> +	if (!priv->enabled)
> +		return gpio_wdt_set_enable(priv, true);
> +
> +	return 0;
> +}

[Severity: Low]
Should gpio_wdt_feed() and gpio_wdt_run() check the return values of
gpiod_set_value_cansleep() and gpiod_direction_output() before
gpio_wdt_set_enable(priv, true) is called?

If driving priv->gpiod fails (for example on an I2C or SPI GPIO expander),
both gpio_wdt_ping() and gpio_wdt_start() still assert enable-gpios,
arming the reset gate of an unfed watchdog and risking an immediate board
reset.

> +static void gpio_wdt_run(struct gpio_wdt_priv *priv)
> +{
>  	priv->state =3D 0;
>  	gpiod_direction_output(priv->gpiod, priv->state);
> +	gpio_wdt_feed(priv);
> +	priv->running =3D true;
> +
> +	set_bit(WDOG_HW_RUNNING, &priv->wdd.status);
> +}
> +
> +static int gpio_wdt_start(struct watchdog_device *wdd)
> +{
> +	struct gpio_wdt_priv *priv =3D watchdog_get_drvdata(wdd);
> =20
> -	set_bit(WDOG_HW_RUNNING, &wdd->status);
> +	guard(mutex)(&priv->lock);
> =20
> -	return gpio_wdt_ping(wdd);
> +	gpio_wdt_run(priv);
> +
> +	return gpio_wdt_set_enable(priv, true);
>  }

[Severity: High]
Does gpio_wdt_start() leak WDOG_HW_RUNNING when gpio_wdt_set_enable(priv,
true) fails?

gpio_wdt_run() sets WDOG_HW_RUNNING, sets priv->running, and drives
priv->gpiod before gpio_wdt_set_enable(priv, true) is called.  On error,
watchdog_open() sees the failure after snapshotting hw_running as false,
drops its module reference, and skips get_device(&wd_data->dev).

WDOG_HW_RUNNING is then left set with _WDOG_DEV_OPEN clear and no extra
references held.  When the device is later unregistered,
watchdog_cdev_unregister() performs an unbalanced module_put() and
put_device(&wd_data->dev):

drivers/watchdog/watchdog_dev.c:watchdog_cdev_unregister() {
    ...
	if (hw_running && !test_bit(_WDOG_DEV_OPEN, &wd_data->status)) {
		module_put(wdd->ops->owner);
		put_device(&wd_data->dev);
	}
	wd_data->wdd =3D NULL;
	wdd->wd_data =3D NULL;
	mutex_unlock(&wd_data->lock);
    ...
	put_device(&wd_data->dev);
}

That underflows the module refcount and frees wd_data while wd_data->lock
is still held, causing a use-after-free and double put_device().  Hardware
is also left partially started with priv->running true, priv->gpiod
driven, and any earlier enable line still asserted.

Since watchdog_start() already sets WDOG_HW_RUNNING when ops->start()
succeeds, setting WDOG_HW_RUNNING only on the probe always_running path
and rolling back priv->running, priv->gpiod, and any asserted enable lines
on error would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-gpio-wdt-e=
nable-gpios-v4-0-864dc3536a14@wizle.tech?part=3D2
