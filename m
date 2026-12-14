Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245706;
	b=IcMKsuP0HifDzS8znNZm/hBAa+jas3K8rxIZyp+ViLYWZIeiKenkpEUoCVMzvs6x06A+
	 QtcKefUaJ5XBfcgTKh74Ov7eQsW5Yirky4/8Nzyxw+vqkoeCtDvSbprRbkDgsbleAgFpN
	 5ie/eAui95LbKCTthranl4yPf4bwXggaYhsjXkb4I2x44tjQCz+zZq8E4mNWmyiKaKQJZ
	 8Hw/r+xyn6EQLumBRXdx1wr3zeH9dpX7sTlvWf5rLK3iwcIieohoz3RZxyDlO7vlmmr5w
	 oufxY0Wms9GXQm7Rcbl0tpCqSGFGuwXpQ6lsahoxzakdTqtsblbKYvZlMuruStxAK3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245706;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kRsEhw+TQVrjATpCI19trp5bG4sfejjhJMXz8Fb3iGk=;
	b=2bruJP1OAUVZQY+ytcr670P469xFOBBdPR8b4F9MZYULcEsJFmlcw8aVPldPgP2E1A5P
	 lrFmvDukBKzAU+vMSAOaJx2SSXkkYbO+IEnhY5j5gxvMFSHCJQjJx8mvFz2Lu5xeCFYkN
	 78WQHKXIWxkvMVEG+BduSCONBzUeTzozhTmA+zf3vUWDptPzGCoI7qPg6gGZbJw1ysIWB
	 H5lx+4myEb7fJCdG3/5VcIq9QTkRMgmJHz9r0r1hmdMvlP1ck+oZoXCriYEKoO9a+XoXJ
	 LORRaCeDbpgvgZOWw+o+wOWvepHhtk4WRhewXm4uZrmcqdp/rRYJFHm5pvfKlaeSLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaQlujut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01749606A31D;
	Mon, 14 Dec 2026 10:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaQlujut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0E5D1F00936;
	Mon, 14 Dec 2026 10:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245705;
	bh=kRsEhw+TQVrjATpCI19trp5bG4sfejjhJMXz8Fb3iGk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IaQlujut+DKw93D9YjqfZGDe15Fx4Rk8coTvVkrQ+WVnbOE/8KlG3uBwKmTUYek2a
	 UcgjlVUmcplGd2j8q0CrruJlRudOGVYJGGxXGhB/pepd5lx0aFWqaC9Lqcn35NLkU+
	 ROpggGsCew3dXwGRzhzIS3qr3u3kHROXsxWmBJJG1ZIXT7dDKAvMecUQkDlz0s2KdE
	 MxFcAFCcRzyv4grVDeOM7FKRBOEGhd6Lu95euU3Wcb/GPpcmxz8x8ZyjLrVcM1ejzZ
	 oDdg/ArSsF8CtMm/PAHEU6TFuyEN77M41MEVbym+gfb/PW9HO2On4NgQ0NPG+LpELS
	 mrxx0r2IezUHw==
Message-ID: <sashiko-outbox-268346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/4] rtc: pcf8525: Add watchdog support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261214104116.8216-4-shivprakash.gupta@nxp.com>
References: <20261214104116.8216-1-shivprakash.gupta@nxp.com>
 <20261214104116.8216-4-shivprakash.gupta@nxp.com>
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
Date: Mon, 14 Dec 2026 10:55:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rtc: pcf8525: spurious watchdog IRQ on resume in
  pcf8525_wdt_restore()
- [Medium] rtc: pcf8525: premature watchdog registration in
  pcf8525_probe()
--

commit 45e34404a00e7ee5458543967fa83c9d2593cf2d
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

rtc: pcf8525: Add watchdog support

This commit adds optional alarm-only watchdog support to the NXP PCF8525
RTC driver using the INTB interrupt pin and a 1/4 Hz counter, keeping the
counter running across suspend while masking INTB.

> diff --git a/drivers/rtc/rtc-pcf8525.c b/drivers/rtc/rtc-pcf8525.c
> index 2075f44d6820c..4b975ea54ac08 100644
> --- a/drivers/rtc/rtc-pcf8525.c
> +++ b/drivers/rtc/rtc-pcf8525.c

[ ... ]

> +/* Re-enable the output of a running watchdog; never stop it. */
> +static int pcf8525_wdt_restore(struct pcf8525 *pcf8525)
> +{
> +	struct regmap *regmap =3D pcf8525->regmap;
> +	int ret, route_ret;
> +
> +	lockdep_assert_held(&pcf8525->io_lock);
> +
> +	pcf8525->wdt_rearm_pending =3D true;
> +
> +	ret =3D pcf8525_update_ctrl2(pcf8525, PCF8525_CTRL2_WDTF, 0);
> +	if (!ret)
> +		ret =3D pcf8525_wdt_reload(&pcf8525->wdd);
> +	if (!ret)
> +		ret =3D regmap_set_bits(regmap, PCF8525_REG_WD_CTL,
> +				      PCF8525_WD_CTL_WD_CD);
> +
> +	route_ret =3D regmap_clear_bits(regmap, PCF8525_REG_INTB_MASK1,
> +				      PCF8525_MASK1_WD_CD);
> +	if (!ret)
> +		ret =3D route_ret;
> +	if (!ret)
> +		pcf8525->wdt_rearm_pending =3D false;
> +
> +	return ret;
> +}

[Severity: Medium]
Can pcf8525_wdt_restore() trigger a spurious watchdog expiration interrupt
on resume?

pcf8525_suspend() masks INTB while leaving the counter running, and this
clears PCF8525_CTRL2_WDTF before pcf8525_wdt_reload() writes WD_VAL.  If
the counter ticks from 2 to 1 in between, hardware re-latches WDTF, and
unmasking INTB_MASK1 then fires a spurious IRQ on enable_irq().

If pcf8525_update_ctrl2() fails while WDTF is latched from suspend,
regmap_clear_bits() also unmasks PCF8525_REG_INTB_MASK1 unconditionally
instead of leaving INTB masked until the next keepalive retries.

Reloading WD_VAL (with WD_CD set) before clearing WDTF, and unmasking
INTB_MASK1 only on success, avoids both cases.

[ ... ]

> @@ -1050,6 +1449,10 @@ static int pcf8525_probe(struct i2c_client *client)
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D pcf8525_watchdog_init(dev, pcf8525);
> +	if (ret)
> +		return ret;
> +
>  	/* Wakeup must be set up before registering so wakealarm is exposed. */
>  	ret =3D pcf8525_init_wakeup(client, irq, wakeup);
>  	if (ret)

[Severity: Medium]
Should pcf8525_watchdog_init() run at the end of pcf8525_probe(), after
pcf8525_unmask_irqs_inta()?

Calling it here clears PCF8525_CLKOUT_CLKOE and exposes /dev/watchdogN
before fallible or deferrable steps such as pcf8525_init_wakeup() and
devm_rtc_register_device().  If a later step fails or returns
-EPROBE_DEFER, CLKOUT stays disabled.

With CONFIG_WATCHDOG_NOWAYOUT, if userspace opens /dev/watchdogN before
probe fails, devm_watchdog_unregister_device() cannot stop the counter.
pcf8525_wdt_cleanup() then skips masking PCF8525_REG_INTB_MASK1, leaving
the watchdog running and routed to INTB after irq_intb is freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214104116.8216=
-1-shivprakash.gupta@nxp.com?part=3D3
