Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154205;
	b=mGyrSr3y9lCINCONBdbT3dBtxtwxa6e03E5EYkdoEPNwATVha9HeCz+h+4PyfNwn02hB
	 4wYAUlyPfV4L1rOoTPi4aPGd2CTXh8w4QHM7FDWo4s0iWgBqdDnHyGLKuaUhIqusvDPU7
	 1JEsOiksHjJAe8Jlb0PW8G84IEyBqnuSDAyC0LiSefYefTHFI+pxjLF2ggNzZeMZwTNmL
	 SKY8DGq7sy5s/ZvzGzvt4mZGCQ/hYLmmkDuVIhMMz5NEwq1f3oOm6+lX13ov4l0zfAi6s
	 RjlZmYOySDlvMSgHDoNCvJcHqi15PwA8Unu0VKdWXeB39uYAt8vtN+Utj/3H96aytiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wIbZGUeAhGk6jyG6tnJ8RN/cQfG94rrrCWvcqCRYtag=;
	b=m3doG7TfqquUuvPg6Vpc7imQPq197Nwg0rsYr3J+NfZ2oAYCe7sqELvDH1mrJxp2OyYu
	 An7Pjc/BO0pjsuukogWYSvPepxoR9OZEWmHO8nFwvfUIJNTCTs3o6FKIDGwKfUL3zM++k
	 EwRG/p1pAYoWyfeDaqkLxUkCv78nqCzUM7fPHoLU4ETfmohqiWjCcCkVVUtO0iIWgitIr
	 WVYT7xWzpfSCjUEhkk24BZoY13ZgD86FqN2PjornsVnfBwPM+KibVGH11cJkoqpzJhN6t
	 WkEhSp+NTRUdcyEjNyMVfLBAyb6WNCChhzufZ1WN30EPU3Stnafaysdc7PYLokgy1Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2ba9hKU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE3B606A31D;
	Sun, 13 Dec 2026 09:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2ba9hKU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F179B1F00936;
	Sun, 13 Dec 2026 09:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154205;
	bh=wIbZGUeAhGk6jyG6tnJ8RN/cQfG94rrrCWvcqCRYtag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j2ba9hKUulH9RWGuFkTT9MgDPW5iBnVfbewh4I1fZ3X7PcV+n2h9GymBgphNeiySq
	 z8CWjDv47QBZYRHk2xMhW5ch2/e2i0DFrhU7A33Zm5VkFYXz1ok6HxaJqHIQyY/MG5
	 cbe25xVnxe0axECGhu/0x2PFo7Zo0LCHONcoz37S/HyQu+WV2lGMKcjx/xLLFb48HV
	 Vqnzj/NVF7QNYqZbo4BiQFRf3PU5z6CP7wlVPj+f+FmomlzwBv+mz5U0JEXRXY8+eu
	 YxOJXxXhcEa4lDmaTWquHQNRV+FnPZQdv6kNoo7Mud4Bd/upfaoD+wiG0fnF6U0vdm
	 N8LOQuMmxXXEQ==
Message-ID: <sashiko-outbox-266562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] watchdog: gpio: Support enable GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anatoliy Oleinikov" <admin@wizle.tech>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-gpio-wdt-enable-gpios-v3-2-bed05f98a94c@wizle.tech>
References: <20261213-gpio-wdt-enable-gpios-v3-0-bed05f98a94c@wizle.tech>
 <20261213-gpio-wdt-enable-gpios-v3-2-bed05f98a94c@wizle.tech>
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
Date: Sun, 13 Dec 2026 09:30:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] watchdog: gpio: gpio_wdt_start() leaves enable-gpios deasserted
- [Medium] watchdog: gpio: gpio_wdt_probe() disarms bootloader-enabled
  watchdogs
- [Low] watchdog: gpio: gpio_wdt_ping() reconfigures enable-gpios on
  every ping
--

commit c4c24681d560a9e7a9caf29e5f76cc7a55c3448b
Author: Anatoliy Oleinikov <admin@wizle.tech>

watchdog: gpio: Support enable GPIOs

This commit adds optional enable-gpios support to the GPIO watchdog
driver, asserting them from ping() and deasserting them in stop() under
a new mutex.

> diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
> index 4f4f9e9a70312..b31fe903adf4c 100644
> --- a/drivers/watchdog/gpio_wdt.c
> +++ b/drivers/watchdog/gpio_wdt.c

[ ... ]

> @@ -64,19 +83,38 @@ static int gpio_wdt_ping(struct watchdog_device *wdd)
>  		gpiod_set_value_cansleep(priv->gpiod, 0);
>  		break;
>  	}
> -	return 0;
> +}
> +
> +static int gpio_wdt_ping(struct watchdog_device *wdd)
> +{
> +	struct gpio_wdt_priv *priv =3D watchdog_get_drvdata(wdd);
> +
> +	guard(mutex)(&priv->lock);
> +
> +	/* The reboot notifier may have stopped the watchdog under a pending pi=
ng */
> +	if (!priv->running)
> +		return 0;
> +
> +	gpio_wdt_feed(priv);
> +
> +	/* Enable the watchdog only from a ping of the core, which goes on feed=
ing it */
> +	return gpio_wdt_set_enable(priv, 1);
>  }

[Severity: Low]
Does gpio_wdt_ping() need to reconfigure enable-gpios on every keepalive
ping?

gpio_wdt_set_enable() calls gpiod_direction_output() on every line,
which re-runs direction and pinconf setup inside the global SCHED_FIFO
watchdogd kthread (costly on I2C/SPI/MDIO GPIO expanders) and
unconditionally emits GPIO_V2_LINE_CHANGED_CONFIG events to any
userspace chardev lineinfo watchers.

Tracking whether the enable lines are already asserted in
struct gpio_wdt_priv (and clearing it in gpio_wdt_stop()) would avoid
redundant reconfiguration while still retrying if an earlier call
failed.

>  static int gpio_wdt_start(struct watchdog_device *wdd)
>  {
>  	struct gpio_wdt_priv *priv =3D watchdog_get_drvdata(wdd);
> =20
> +	guard(mutex)(&priv->lock);
> +
>  	priv->state =3D 0;
>  	gpiod_direction_output(priv->gpiod, priv->state);
> +	gpio_wdt_feed(priv);
> +	priv->running =3D true;
> =20
>  	set_bit(WDOG_HW_RUNNING, &wdd->status);
> =20
> -	return gpio_wdt_ping(wdd);
> +	return 0;
>  }

[Severity: High]
Does leaving enable-gpios deasserted in gpio_wdt_start() leave the
watchdog disarmed when started from userspace?

Opening /dev/watchdog or issuing WDIOS_ENABLECARD calls ops->start()
without ops->ping().  When timeout * 1000 <=3D max_hw_heartbeat_ms,
watchdog_need_worker() schedules no kernel ping, so enable-gpios stay
deasserted if userspace hangs before sending a keepalive.

Even when the worker is scheduled, enable-gpios remain deasserted until
the first ping and any GPIO error is lost to the caller.  Likewise, an
always-running watchdog with watchdog.handle_boot_enabled=3D0 skips the
initial ping in watchdog_cdev_register() and stays disarmed across boot.

Separating probe-time setup from wdd->ops->start so ops->start asserts
enable-gpios and propagates errors would keep the watchdog armed.

[ ... ]

> @@ -157,6 +206,13 @@ static int gpio_wdt_probe(struct platform_device *pd=
ev)
>  	if (IS_ERR(priv->gpiod))
>  		return PTR_ERR(priv->gpiod);
> =20
> +	/* A watchdog taken over from the bootloader keeps its enable state */
> +	priv->enable =3D devm_gpiod_get_array_optional(dev, "enable",
> +						     adopt ? GPIOD_ASIS : GPIOD_OUT_LOW);
> +	if (IS_ERR(priv->enable))
> +		return dev_err_probe(dev, PTR_ERR(priv->enable),
> +				     "failed to get enable-gpios\n");

[Severity: Medium]
Does passing adopt ? GPIOD_ASIS : GPIOD_OUT_LOW disarm a
bootloader-enabled always-running watchdog?

adopt is only set for toggle watchdogs with hw-min-interval-ms.  For
other always-running watchdogs, devm_gpiod_get_array_optional() drives
enable-gpios low during probe, leaving the board unprotected across
deferred probe or deferred registration.

Using priv->always_running ? GPIOD_ASIS : GPIOD_OUT_LOW would preserve
the bootloader's enable state for all always-running watchdogs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-gpio-wdt-e=
nable-gpios-v3-0-bed05f98a94c@wizle.tech?part=3D2
