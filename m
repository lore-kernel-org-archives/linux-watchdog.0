Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661523;
	b=w8l45e3J0QXGtJPlq6iL7R90140ahsStE6044mqfUq3fB5nlrxsPARveUQXfsFiC+fbk
	 rNQBCyOjJ9d7L3fqEbRus3zLH4VQxi/HsRbjYErPsZ2F299WR0Df7lRHTR4yOBsfIO5Sc
	 BkfqY0RSigQDaKg1Yi53oLhUjfDxfnpgcm83dBNlYAcGoLXghjU1Se0TUuV7ouJxXEDEh
	 OEiGMQJ9iIGBMnEM4+2IKr+wSBZPXARAK/RUlV6eBD1iyTLnBvIgva8RxQ6bRQYZnnWbu
	 RJUI+qg4LMgk2GzFef27ruphtuxKRNO7iJXg4u/9C9avTdrOAsTybkjbSuPwq2XfuYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jUDZ7hNRAd3upj0LR7Drkq/nYmIWhcPp021i2/lE9vY=;
	b=tyHxPYjfsNVpbtaaQKWnsoHE0OZOzHi3NEwEPxz2wF7jWOboNvt7H8WQHRXqKqunYela
	 FpeghXHFLt9GSUWmlTw1XSlwwLDDbpav4tPZQie50GUnDb+UGfd5W0oKPvhjL0r4nwcq8
	 beift5M9PGlS/F8WGBn7jY/b6xDsahnDduivq+XLuY+tQfWHhXqhjLfrz/ZNhqxJ2L7Is
	 4AsQnypyDi0X3HiZzwhNIkd2e/lH3rLwTAm/C/7lSywYaXuFWdIpP/rHnXy3rGe+UmzNY
	 jp1GcV7k0xwgePRL+3ECbTpyuNoYDDCgT4U52WaEl7R6NlCPpSghFkLySS1Xrsbf2BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpiOHbvp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211BB606A31F;
	Wed, 30 Dec 2026 20:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpiOHbvp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9193F1F000DA;
	Wed, 30 Dec 2026 20:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661522;
	bh=jUDZ7hNRAd3upj0LR7Drkq/nYmIWhcPp021i2/lE9vY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CpiOHbvp2dN8Dex0UCnKurN3qcKFNL2SM7WxRAoF4J5EkjL9EmDE7hOjsKRaJ9rKE
	 LR1y0g7wfhh8qOHe1qumV52TVmvw5TlEbZV8dD71HHstJFOIRZeDEPS3Q+fXZeZ4JJ
	 GQgENMThdri7jK6RVV+ZK/9TFQEKJt+Rv/Ahx0YlR6kyelQM+LfiLoAtbOm5FHLF1B
	 I9/jgqmge69CSD3tpn/m/g4jRIsiFyV3Yl1wb5hFS3pOcc+l8R7cCdsm7AqaLwTRRJ
	 ZNQojDz3ScmkaPQIpY/Nac2+KTfIYWdnt8nDJprQxDr2qS33wGbkNmlrJoqPEk9ixT
	 jquQdVx6/PUUw==
Message-ID: <sashiko-outbox-293278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] watchdog: Add Hasivo switch management MCU watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: mfd@lists.linux.dev, linux-watchdog@vger.kernel.org, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261230200308.1903379-5-github@szelinsky.de>
References: <20261230200308.1903379-1-github@szelinsky.de>
 <20261230200308.1903379-5-github@szelinsky.de>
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
Date: Wed, 30 Dec 2026 20:12:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] watchdog: hasivo_mcu_wdt leaves min_timeout unset allowing
  timeout 0
- [Medium] watchdog: hasivo_mcu_wdt_start() leaves MCU armed on ping
  failure
--

commit 67fbed3da2fd4f0bf8b30831cbd1ce8e99bea0ba
Author: Carlo Szelinsky <github@szelinsky.de>

watchdog: Add Hasivo switch management MCU watchdog

This commit adds a watchdog driver for the Hasivo switch management MCU,
using the parent regmap to arm, disarm, and ping the MCU.

> diff --git a/drivers/watchdog/hasivo_mcu_wdt.c b/drivers/watchdog/hasivo_=
mcu_wdt.c
> new file mode 100644
> index 0000000000000..2dd093c1488e3
> --- /dev/null
> +++ b/drivers/watchdog/hasivo_mcu_wdt.c
> @@ -0,0 +1,212 @@

[ ... ]

> +static int hasivo_mcu_wdt_start(struct watchdog_device *wdd)
> +{
> +	struct hasivo_mcu_wdt *wdt =3D watchdog_get_drvdata(wdd);
> +	int ret;
> +
> +	ret =3D hasivo_mcu_wdt_cmd(wdt, HASIVO_WDT_CMD_ARM);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * It is not known whether arming restarts the MCU timer, so ping
> +	 * it as well.
> +	 */
> +	return hasivo_mcu_wdt_ping(wdd);
> +}

[Severity: Medium]
If hasivo_mcu_wdt_ping() fails after HASIVO_WDT_CMD_ARM succeeded, does this
leave the MCU armed while the watchdog core considers it stopped?

When userspace restarts the watchdog after a clean stop, watchdog_start()
leaves WDOG_HW_RUNNING and WDOG_ACTIVE clear on error and starts no keepali=
ve
worker.  Nothing then pings the MCU, and watchdog_reboot_notifier() skips
disarming it, causing an unexpected board reset 10 to 30 seconds later.

Disarming the MCU on ping failure before returning the error would keep
hardware and core state in sync.

[ ... ]

> +	wdt->wdd.info =3D &hasivo_mcu_wdt_info;
> +	wdt->wdd.ops =3D &hasivo_mcu_wdt_ops;
> +	wdt->wdd.parent =3D dev;
> +	wdt->wdd.timeout =3D HASIVO_WDT_TIMEOUT;
> +	wdt->wdd.max_hw_heartbeat_ms =3D HASIVO_WDT_HW_HEARTBEAT_MS;
> +	watchdog_init_timeout(&wdt->wdd, timeout, dev);

[Severity: Medium]
Can leaving wdt->wdd.min_timeout unset allow WDIOC_SETTIMEOUT with timeout 0
to stop the keepalive worker?

Because min_timeout is 0 and max_hw_heartbeat_ms is set,
watchdog_timeout_invalid() accepts 0.  With no set_timeout op,
watchdog_set_timeout() stores wdd->timeout =3D 0 and cancels the keepalive
worker before WDIOC_SETTIMEOUT falls through and returns -EOPNOTSUPP.

That leaves wdd->timeout at 0 with the worker stopped, risking a board reset
if userspace treats the error as a no-op.  With
CONFIG_WATCHDOG_HRTIMER_PRETIMEOUT, WDIOC_SETPRETIMEOUT also underflows
wdd->timeout - wdd->pretimeout in watchdog_hrtimer_pretimeout_start().

Setting wdt->wdd.min_timeout =3D 1 would make watchdog_timeout_invalid() re=
ject
0 with -EINVAL before mutating state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230200308.1903=
379-1-github@szelinsky.de?part=3D4
