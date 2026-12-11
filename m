Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010869;
	b=hJ1heMBpjPv+awJVXg89+7o0i/9eH4PUe0u7dxR0MuYUkhNhe3oTRZRqatFnU2YnZVbk
	 VcpuLjplL1heNGDmYozQXykfTI89p+aRUrRMDaslez060fXtmEV1Kw8HEjSppFCkz+7Pb
	 G9pKpZ8xCfensTmU2vPcUloRnFVRiLqhjHug4avWdKYyNv2FplHfBSP4unUwQQNYvzvI1
	 GKq4iAfCVJASkMHlDUgarzKqM5SWHrOo40asn/5dS9LN+TiywS8uhpFGEOsApQBhmyIl/
	 gbKatGobuOSKXgoLsfW4jKFw9n5rU6oaZfVa4tO0R1fQqqhEa95/k7sJDEkfM9xBh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I6igiJNo3MdHkN9WvrPggvur6iaTDJqgX/T8346w+mo=;
	b=qrTdL9d+sYY62VNhQaECIKJKWWwYrmPARkvXc4YFJLQN2rJLSxGF6rc5iZr3tSsrwhIa
	 Ko68ElFNUUzDZ9I2Puqleqzzd/MCuPgjbXwOSV4CttnTx63zNsMl0YzyFRvsdtCqiaBbE
	 Dq5/vfUjQLj59bpDHvQI3k3vn2+WMztngguRpEbKT99dhQmF3ZHQaBB1YS04ogfUg+7D8
	 NyrpYastbeYK8Anw0vIUIM29u9Kd67YQsVOWPC1baZPt5B9jnc3s4XohXRF+Kcarc0AV5
	 eNyFjUkT3BdX+j8YcDo9RSUUpiYs20OlmwA4rpAXKkOVCArrSpDTzsMRi9dcaHywuRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN1HmHS+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B491606A31A;
	Fri, 11 Dec 2026 17:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN1HmHS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7361F01562;
	Fri, 11 Dec 2026 17:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010869;
	bh=I6igiJNo3MdHkN9WvrPggvur6iaTDJqgX/T8346w+mo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hN1HmHS++PzOrxvg6LINPcUCKMrCymIlvUMgp+qjQjv94V8GGqALHZ/XePEyKWCJb
	 jBkxjfzNPo7YuwVGbVfMigEJhM+QMJ82aJVCX+G3pO/hk5XpjYdz73/qxWJlaQcwh2
	 c4km0Ztg7Gggl8Fq4qurTE0dBL9XMe/RJUNGS+ckti9t522/n8pl1qiaCEKJIamxlt
	 y8Fq2rKCtVO8mDPdrAad1HkLiJp8gY7Kqn4fIL+6ZHfbxibReGCUOG2YsHOvA1U7Em
	 z1yFWuoolcQQ6mQsfqFWQDUCHsPxd3JQganzCxAhWbCrkw2LzgISiurShrExY7g0xG
	 Ax8lC9/6f6pbA==
Message-ID: <sashiko-outbox-264157@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] watchdog: gpio: Support enable GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anatoliy Oleinikov" <admin@wizle.tech>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-gpio-wdt-enable-gpios-v2-2-1062e1611115@wizle.tech>
References: <20261211-gpio-wdt-enable-gpios-v2-0-1062e1611115@wizle.tech>
 <20261211-gpio-wdt-enable-gpios-v2-2-1062e1611115@wizle.tech>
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
Date: Fri, 11 Dec 2026 17:41:08 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] watchdog: gpio: gpio_wdt_ping() re-arms enable-gpios and races
  on reboot stop
- [Medium] watchdog: gpio: gpio_wdt_set_enable() ignores GPIO errors and
  caches state
- [Medium] watchdog: gpio: gpio_wdt_probe() disarms adopted watchdog via
  GPIOD_OUT_LOW
- [Medium] watchdog: gpio: gpio_wdt_probe() arms enable-gpios before
  deferred registration
--

commit 37d35084f6da675a20b8a7fc58838b12ba6dfbdf
Author: Anatoliy Oleinikov <admin@wizle.tech>

watchdog: gpio: Support enable GPIOs

This patch adds optional enable-gpios support to the GPIO watchdog driver,
asserting the enable lines on the first ping and deasserting them when
disabling the watchdog or when registration fails.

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
Can gpiod_set_value_cansleep() fail here and leave priv->enabled out of sync
with the hardware?

Sleeping GPIO controllers such as I2C or SPI expanders can return a negative
error from gpiod_set_value_cansleep().  If asserting an enable GPIO fails on
the first ping, caching priv->enabled =3D true skips future retries and lea=
ves
the watchdog permanently disarmed.

If deasserting fails during gpio_wdt_disable(), returning 0 from
gpio_wdt_stop() also prevents watchdog_stop() from restoring WDOG_HW_RUNNING
and keeping a still-armed watchdog fed.

>  static void gpio_wdt_disable(struct gpio_wdt_priv *priv)
>  {
> +	gpio_wdt_set_enable(priv, false);
> +
>  	/* Eternal ping */
>  	gpiod_set_value_cansleep(priv->gpiod, 1);
> =20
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
Can gpio_wdt_ping() re-arm enable-gpios after watchdog_reboot_notifier()
stops the watchdog?

watchdog_reboot_notifier() calls wdd->ops->stop() directly without holding
wd_data->lock, clearing WDOG_HW_RUNNING, or cancelling wd_data->timer.
When !priv->always_running, gpio_wdt_disable() deasserts enable-gpios,
clears priv->enabled, and switches a toggle priv->gpiod to input.

Because wd_data->timer keeps firing during device_shutdown() or halt,
watchdog_ping_work() can still call gpio_wdt_ping().  In HW_ALGO_TOGGLE
mode, gpiod_set_value_cansleep(priv->gpiod, ...) fails with -EPERM on the
input pin (ignored), and gpio_wdt_set_enable(priv, true) unconditionally
re-asserts enable-gpios, risking an unexpected reset during shutdown.

There is also a data race on priv->enabled and priv->enable->desc[] because
watchdog_reboot_notifier() does not hold wd_data->lock while gpio_wdt_start=
()
sets WDOG_HW_RUNNING before gpio_wdt_ping() asserts enable-gpios:

CPU0                              CPU1
gpio_wdt_start()
  set_bit(WDOG_HW_RUNNING, ...)
  gpio_wdt_ping()
    gpio_wdt_set_enable(..., true)
      gpiod_set_value_cansleep()
                                  watchdog_reboot_notifier()
                                    gpio_wdt_stop()
                                      gpio_wdt_disable()
                                        gpio_wdt_set_enable(..., false)
                                          priv->enabled =3D=3D false  <-- s=
kips
      priv->enabled =3D true  <-- stays armed across reboot

Without a driver-internal lock around enable state and a flag preventing
re-enable after stop, reboot can leave the watchdog armed or multiple
enable GPIOs in split states.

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
Does requesting enable-gpios with GPIOD_OUT_LOW disarm an already-running
bootloader watchdog in adopt mode?

When adopt is true, gpio_wdt_adopt() sets WDOG_HW_RUNNING without pinging
or asserting enable-gpios, relying on the watchdog core to ping later.  If
handle_boot_enabled is false, watchdog_cdev_register() never starts
wd_data->timer, so enable-gpios stay deasserted permanently and boot-failure
recovery is lost.

Even with handle_boot_enabled enabled, __watchdog_ping() defers the first
ping by min_hw_heartbeat_ms, leaving an adopted watchdog disarmed for that
window (or permanently if open_timeout expires first).  A later probe error
or -EPROBE_DEFER on reset-from-wdt also leaves the bootloader watchdog
disarmed.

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
Can this leave enable-gpios asserted without a ping worker when
CONFIG_GPIO_WATCHDOG_ARCH_INITCALL is enabled?

With CONFIG_GPIO_WATCHDOG_ARCH_INITCALL=3Dy, gpio_wdt_probe() runs at
arch_initcall before watchdog_init() at subsys_initcall_sync.  Here
gpio_wdt_start() asserts enable-gpios before devm_watchdog_register_device(=
),
which only queues wdd for deferred registration and returns 0.

If initcalls before subsys_initcall_sync exceed hw_margin_ms, the board can
reset before pings begin.  If watchdog_deferred_registration() later fails,
its error is discarded, so the rollback here never runs and enable-gpios
remains asserted with nothing feeding the watchdog.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gpio-wdt-e=
nable-gpios-v2-0-1062e1611115@wizle.tech?part=3D2
