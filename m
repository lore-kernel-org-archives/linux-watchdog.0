Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001952;
	b=sffG8z51TdpSuh2d0yKKURHZF9oA6xCs6Be7aTNV2IekzsTRD0+naxQUdYRQor5UrlVu
	 asKyf0VcTn2DY7B/+j+8SBcClN4r9hZzBQM989QemJgraWGPe6U8T0yL/id7Vv1OD/w2d
	 omeyuaf6NTpRnuP9XAjMDlViTIZXVvkXUoBONpkKxQaIbxpqoSD5JtOea4OyGr1aR5wCm
	 XPOmnCYjBgUK1VWA28a2oT++ugLe3dYaSc/6SpmjWujjTHDpnanKw/kkBhUeRrX5D5qDL
	 hB+g6h3iShYW1mO/FqqI+Zr1ih2EHHW3asyqRCORA85LzyY79aL5ZMv/tPwoptvcrQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ohic9PvC9tJZg1K3+q7CJeYShZIxqgfZw98ntAzVFrU=;
	b=OYe3AFxAgKzbR4XThQYiFSM6KDawzN5PFZRRSNlTDHbBlvsyRlC5ESVbUMZV86IIHxTG
	 Kqv3YUsOah73TPWzoPYOXYK1LESzy7akIwGTcyFuyfwL2eRN0DhLB0Wj8eG49P5bZyhon
	 /atxhZdvouBGRtXncBXWi5U2J2AtWTq/vUZrwuKHBMp5Oix6Vbh86npcge19EiBZIwzVM
	 +YQxqXNUTGrF+kyCnFhhEi6VoIHcFY7DMnURG4eq77uipHi1kMNnyx/5CkcbNv8wMtAdO
	 SfTDxKpDcObU7s8wkVWZ7uSZ7X8k35NjTzay/PRr8z1qenOoo2kADVchOpISE4csBYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGAwzT9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406A8606A31A;
	Fri, 11 Dec 2026 15:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGAwzT9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AFA11F01562;
	Fri, 11 Dec 2026 15:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001951;
	bh=Ohic9PvC9tJZg1K3+q7CJeYShZIxqgfZw98ntAzVFrU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mGAwzT9g09efXb00sHhBSZd1f5ZJo9hsficiVkPbvPk0ehIF0XXtA8N3RlPgXtkKk
	 3/ANUgYRM4Z32oYvDLZfhl8gHMQqm8ajobrrgzSjJL7u5n47czoporx7t5ZhUXXThg
	 2wb+s+pi7m9rhYeFyO474mUCoG5knMnsT98+qmA78arbpyyYPDWsTT9rmhIkzQgOPi
	 eks8SinDTBSHnP8R7cMJgoTJoOBx6OftOj1gReHZEi0nOmE0cohnHDq8ZWCNI41gNt
	 IVVzNintkNWtdbVdHXHx9dST1MVb1DGA+5LgM7E1+vFGay8CMG4y/b8dr1yu8GBT69
	 AhsITx0qhYBOQ==
Message-ID: <sashiko-outbox-263790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] watchdog: gpio: Support enable GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anatoliy Oleinikov" <admin@wizle.tech>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-gpio-wdt-enable-gpios-v1-2-6b5ff55f5b0d@wizle.tech>
References: <20261211-gpio-wdt-enable-gpios-v1-0-6b5ff55f5b0d@wizle.tech>
 <20261211-gpio-wdt-enable-gpios-v1-2-6b5ff55f5b0d@wizle.tech>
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
Date: Fri, 11 Dec 2026 15:12:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] watchdog: gpio: gpio_wdt_ping() re-arms enable-gpios and races
  on reboot stop
- [Medium] watchdog: gpio: gpio_wdt_probe() disarms adopted watchdog via
  GPIOD_OUT_LOW
- [Medium] watchdog: gpio: gpio_wdt_set_enable() ignores GPIO errors and
  poisons cache
- [Medium] watchdog: gpio_wdt_probe() arms enable-gpios before deferred
  registration
--

commit 41a15942d7088c871fe9ab8a4335da5d324771e5
Author: Anatoliy Oleinikov <admin@wizle.tech>

watchdog: gpio: Support enable GPIOs

This commit adds support for optional enable-gpios to gpio_wdt, asserting
them on the first ping and deasserting them when stopping the watchdog or
when registration fails.

> diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
> index 4f4f9e9a70312..cde4c3b754ad7 100644
> --- a/drivers/watchdog/gpio_wdt.c
> +++ b/drivers/watchdog/gpio_wdt.c

[ ... ]

> @@ -37,8 +39,20 @@ struct gpio_wdt_priv {
>  	struct watchdog_device	wdd;
>  };
> =20
> +static void gpio_wdt_set_enable(struct gpio_wdt_priv *priv, bool enable)
> +{
> +	if (!priv->enable || priv->enabled =3D=3D enable)
> +		return;
> +
> +	for (unsigned int i =3D 0; i < priv->enable->ndescs; i++)
> +		gpiod_set_value_cansleep(priv->enable->desc[i], enable);
> +	priv->enabled =3D enable;
> +}

[Severity: Medium]
Can a transient error from gpiod_set_value_cansleep() leave priv->enabled
out of sync with the hardware?

If an I2C or SPI GPIO expander fails while asserting enable-gpios on the
first ping, priv->enabled is still set to true.  Later pings then return
early and never retry, leaving the watchdog disarmed.

Conversely, if deasserting fails in gpio_wdt_disable(), gpio_wdt_stop()
still returns 0 instead of propagating the error, so watchdog_stop() stops
heartbeats instead of restoring WDOG_HW_RUNNING while enable-gpios may
still be asserted.

[ ... ]

> @@ -64,6 +78,10 @@ static int gpio_wdt_ping(struct watchdog_device *wdd)
>  		gpiod_set_value_cansleep(priv->gpiod, 0);
>  		break;
>  	}
> +
> +	/* Enable the watchdog only once it is fed */
> +	gpio_wdt_set_enable(priv, true);
> +
>  	return 0;
>  }

[Severity: High]
Can gpio_wdt_ping() re-arm enable-gpios after watchdog_stop_on_reboot() has
disabled the watchdog?

During reboot, halt, or power-off, watchdog_reboot_notifier() calls
wdd->ops->stop() without holding wd_data->lock, clearing WDOG_HW_RUNNING,
or cancelling wd_data->timer.  Without always-running, gpio_wdt_disable()
deasserts enable-gpios and switches a toggle priv->gpiod back to input.

Because the ping worker remains active, watchdog_ping_work() can still
call gpio_wdt_ping().  In toggle mode gpiod_set_value_cansleep() on the
input priv->gpiod fails with -EPERM (ignored), and gpio_wdt_set_enable()
re-asserts enable-gpios, re-arming an unfed watchdog during shutdown.

Because watchdog_reboot_notifier() does not hold wd_data->lock and
gpio_wdt_priv has no lock, priv->enabled and the sleeping GPIO loop also
race with gpio_wdt_start():

CPU0                                CPU1
gpio_wdt_start()
  set_bit(WDOG_HW_RUNNING, ...)
  gpio_wdt_ping()
    gpio_wdt_set_enable(..., true)
      gpiod_set_value_cansleep(...)
                                    watchdog_reboot_notifier()
                                      gpio_wdt_disable()
                                        gpio_wdt_set_enable(..., false)
                                          if (priv->enabled =3D=3D false)
                                            return;  <-- skips disable
      priv->enabled =3D true;         <-- left armed across reboot/halt

Serializing enable-gpios updates with a mutex and preventing
gpio_wdt_ping() from re-enabling after gpio_wdt_disable() would avoid both.

[ ... ]

> @@ -157,6 +175,11 @@ static int gpio_wdt_probe(struct platform_device *pd=
ev)
>  	if (IS_ERR(priv->gpiod))
>  		return PTR_ERR(priv->gpiod);
> =20
> +	priv->enable =3D devm_gpiod_get_array_optional(dev, "enable", GPIOD_OUT=
_LOW);
> +	if (IS_ERR(priv->enable))
> +		return dev_err_probe(dev, PTR_ERR(priv->enable),
> +				     "failed to get enable-gpios\n");

[Severity: Medium]
Does requesting enable-gpios with GPIOD_OUT_LOW disarm a bootloader-running
watchdog in adopt mode?

When adopt is true, gpio_wdt_adopt() sets WDOG_HW_RUNNING without pinging.
With handle_boot_enabled disabled, watchdog_cdev_register() never starts
the ping timer, leaving the watchdog permanently disarmed instead of
resetting the board if userspace fails to open /dev/watchdog.

Even with handle_boot_enabled set, GPIOD_OUT_LOW disarms an adopted
watchdog if a later probe step defers or fails (for example reset-from-wdt
returning -EPROBE_DEFER), or until the first ping after
min_hw_heartbeat_ms.  Requesting GPIOD_ASIS when adopt is true avoids this.

[ ... ]

> @@ -210,7 +233,11 @@ static int gpio_wdt_probe(struct platform_device *pd=
ev)
>  		gpio_wdt_start(&priv->wdd);
>  	}
> =20
> -	return devm_watchdog_register_device(dev, &priv->wdd);
> +	ret =3D devm_watchdog_register_device(dev, &priv->wdd);
> +	if (ret)
> +		gpio_wdt_set_enable(priv, false);
> +
> +	return ret;
>  }

[Severity: Medium]
Does calling gpio_wdt_start() before devm_watchdog_register_device() arm
enable-gpios too early under CONFIG_GPIO_WATCHDOG_ARCH_INITCALL?

With CONFIG_GPIO_WATCHDOG_ARCH_INITCALL enabled, gpio_wdt_probe() runs at
arch_initcall before watchdog_init() creates watchdog_kworker at
subsys_initcall_sync.  Asserting enable-gpios here risks a spurious reset
if boot until subsys_initcall_sync exceeds hw_margin_ms.

In addition, watchdog_register_device() queues deferred registration and
returns 0 during arch_initcall, and watchdog_deferred_registration() later
discards any error from __watchdog_register_device().  A deferred failure
therefore bypasses this rollback and leaves enable-gpios asserted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gpio-wdt-e=
nable-gpios-v1-0-6b5ff55f5b0d@wizle.tech?part=3D2
