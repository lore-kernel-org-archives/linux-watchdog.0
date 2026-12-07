Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621416;
	b=giifBGb8JOiG9m+5YCTwBUGrDuaWVWkLBUFwnCA+89CqOJtmgP6J8nFXk4HwKS+l+wcx
	 t+xTVk+EphZslKqgskhbgvUOp2+2AVAKjLMqzq/11C8V2RHUc0+Nm8DecKxjOGfcaZFFy
	 LeLj4rE1LNiRc16byLF3tZ6CbyFEqn4jo8uKudU9KluRccJV6HBdVTgb4akwMuuASgwSQ
	 KmtR97ikU6KkIQagQjsclGEdCxFursJZ7t+1IIMDh4owT55rsyV9Ph7D9pBOilH/YCN6l
	 M94dsbo1aWj8OfNnVDXZNTbkesKHIN8mQYNtV3LTs9fDzy9/7v0QgMj6MVbzfHTJMYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fByv+6QwO9gLf9VwYIWgSXmNEiHEnkZ4s3rQn9YJogQ=;
	b=LRHpnxsvcTWKkjnzj/VqG8kxZba3h9djvKFC6imbPSho81o+G4EOluvn8opAjmhaQuhb
	 ro6Yj52sccueHq//dD5xmXmiC4wLiNP+sVpdoQkLWkIGt3wAK7ODZTdLskY9lmz0iJzgJ
	 DXRopIzbKpzpWGvclRbksM34DG0AS+WfUF6A27N3LpK/fHqL60TaZUDfv1TaDS1igR2e+
	 GTAOcvDFw7donTChJj4PucdpqDKMgroO8n8VZRH3W1pfgbozgkf0rws+yaxz2+hPbg4rv
	 KXcolqOX7deR6a3AU7O//SduDb7+LgCrsh0vP0NWmwmGtoSxu+Gx4OnRLe3lomHWFEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETwqCE9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA842606A682;
	Mon,  7 Dec 2026 05:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETwqCE9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B491F00A07;
	Mon,  7 Dec 2026 05:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621415;
	bh=fByv+6QwO9gLf9VwYIWgSXmNEiHEnkZ4s3rQn9YJogQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ETwqCE9x7oDm2mSa2Bq03Sr+5zXIw2ZFQLwmLO4LDDon/gZyOH5hvTvIknyUrzq81
	 Qp61+hEEXWpLAARK8YJzk+qQ0ruTw0Kty9SY3DVpUPuQjRxUZFxnsKyMip6RVJt4bj
	 SiFrnhNpCT9VktVkbUx2m8/Q97dp9YyRxL0zAVd8l1UL3S5NuwUwEJSwNlVg5c4QVC
	 zzqeYcnbU1D4X7xmc61hDh+YEJp/VWEPQyGeYDZ/OGssDITOp4EQkj6+IS+cCX1R8Q
	 3UXcP58+9OdVMVcXyleUlGNGuo95TJDGXqyjNK0chUVJI5AqwQvQuHKB1UtHIqDi+L
	 oej/GbjgauLoA==
Message-ID: <sashiko-outbox-253361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/4] rtc: pcf8525: Add watchdog support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207051209.1600357-4-shivprakash.gupta@nxp.com>
References: <20261207051209.1600357-1-shivprakash.gupta@nxp.com>
 <20261207051209.1600357-4-shivprakash.gupta@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:30:14 +0000
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] rtc: pcf8525: pcf8525_wdt_arm() can leave watchdog disarmed
  on resume error
- [Medium] rtc: pcf8525: pcf8525_get_intb_irq() swallows named INTB
  mapping errors
- [Medium] rtc: pcf8525: pcf8525_probe() fails RTC probe on INTB error
  without WATCHDOG
- [Medium] rtc: pcf8525: pcf8525_suspend() lacks INTB IRQ sync before
  I2C bus suspend
- [Medium] rtc: pcf8525: watchdog I2C access races with 100 ms OTP
  refresh quiet window
- [Low] rtc: pcf8525: timeout-sec parsed by watchdog init is missing
  from DT binding
- [Low] rtc: pcf8525: overly terse commit message omits watchdog design
  rationale
--

commit 402143a59e6bc3f802d96b6d86672c232adb16d0
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

> rtc: pcf8525: Add watchdog support
>
> Extend the PCF8525 driver with an optional alarm-only watchdog.
>
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

[Severity: Low]
Could the commit message describe the design choices in this change?

This patch adds INTB lookup, clears PCF8525_CLKOUT_CLKOE to repurpose the
pin for INTB, configures 1/4 Hz watchdog scaling, and adds sleep callbacks
that mask INTB instead of stopping the counter. Summarizing these behaviors
and why the watchdog is alarm-only via INTB would help reviewers follow the
hardware constraints.

> diff --git a/drivers/rtc/rtc-pcf8525.c b/drivers/rtc/rtc-pcf8525.c
> index 48363898b241b..f85103529c9c0 100644
> --- a/drivers/rtc/rtc-pcf8525.c
> +++ b/drivers/rtc/rtc-pcf8525.c

[ ... ]

> @@ -712,6 +733,244 @@ static const struct rtc_class_ops pcf8525_rtc_ops =
=3D {
>  	.param_set =3D pcf8525_param_set,
>  };
> =20

[ ... ]

> +static int pcf8525_wdt_reload(struct watchdog_device *wdd)
> +{
> +	struct pcf8525 *pcf8525 =3D watchdog_get_drvdata(wdd);
> +
> +	return regmap_write(pcf8525->regmap, PCF8525_REG_WD_VAL,
> +			    pcf8525_wdt_timeout_to_val(wdd->timeout));
> +}

[Severity: Medium]
Can watchdog I2C accesses race with the 100 ms OTP refresh quiet window in
pcf8525_otp_refresh()?

On the first pcf8525_set_time() after oscillator stop (PCF8525_SC_OSF set),
pcf8525_otp_refresh() toggles PCF8525_CLKOUT_OTPR and sleeps for 100 ms whi=
le
the chip must not be accessed. pcf8525_set_time() is serialized only by
rtc->ops_lock, and regmap drops its lock between individual register writes.

CPU0                              CPU1
pcf8525_set_time()
  pcf8525_otp_refresh()
    regmap_set_bits(..., OTPR)
    msleep(100)
                                  pcf8525_wdt_ping()
                                    pcf8525_wdt_reload()
                                      regmap_write(...)  <-- I2C during OTP

The watchdog ops, pcf8525_wdt_irq(), and the PM callbacks all run outside
rtc->ops_lock. Issuing I2C transfers during the refresh window violates the
hardware no-access requirement and can cause I2C errors or a failed OTP
calibration reload.

> +/*
> + * Load the counter with INTB masked and enable WD_CD and the INTB route=
 last.
> + * @rollback stops the timer if starting fails; resume must keep it runn=
ing.
> + */
> +static int pcf8525_wdt_arm(struct watchdog_device *wdd, bool rollback)
> +{
> +	struct pcf8525 *pcf8525 =3D watchdog_get_drvdata(wdd);
> +	struct regmap *regmap =3D pcf8525->regmap;
> +	int ret;
> +
> +	ret =3D regmap_set_bits(regmap, PCF8525_REG_INTB_MASK1,
> +			      PCF8525_MASK1_WD_CD);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_clear_bits(regmap, PCF8525_REG_WD_CTL,
> +				PCF8525_WD_CTL_WD_CD);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D pcf8525_update_ctrl2(pcf8525, PCF8525_CTRL2_WDTF, 0);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D pcf8525_wdt_reload(wdd);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_set_bits(regmap, PCF8525_REG_WD_CTL,
> +			      PCF8525_WD_CTL_WD_CD);
> +	if (ret)
> +		goto rollback_start;
> +
> +	ret =3D regmap_clear_bits(regmap, PCF8525_REG_INTB_MASK1,
> +				PCF8525_MASK1_WD_CD);
> +	if (!ret || !rollback)
> +		return ret;

[Severity: Medium]
Can a transient I2C error in pcf8525_wdt_arm() during resume leave an active
watchdog silently disarmed?

pcf8525_suspend() leaves the counter and PCF8525_WD_CTL_WD_CD running while
masking PCF8525_MASK1_WD_CD, and pcf8525_resume() calls pcf8525_wdt_arm()
with rollback set to false expecting the timer to stay running. Because
pcf8525_wdt_arm() clears PCF8525_WD_CTL_WD_CD unconditionally, a regmap
failure in pcf8525_update_ctrl2(), pcf8525_wdt_reload(), or the subsequent
regmap_set_bits() returns with WD_CD cleared and INTB masked.

The PM core logs the resume error and continues with WDOG_ACTIVE still set.
Since pcf8525_wdt_ping() only writes PCF8525_REG_WD_VAL, subsequent
keepalives never restore WD_CD or unmask INTB, and under
CONFIG_WATCHDOG_NOWAYOUT userspace cannot stop and restart the watchdog.

[ ... ]

> +	wdd->timeout =3D PCF8525_WD_DEFAULT_TIMEOUT_S;
> +	watchdog_init_timeout(wdd, 0, dev);
> +	pcf8525_wdt_set_timeout(wdd, wdd->timeout);

[Severity: Low]
Should timeout-sec be documented in
Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml?

With timeout_parm set to 0, watchdog_init_timeout() reads the timeout-sec
property from firmware. nxp,pcf8525.yaml sets unevaluatedProperties: false
and only references rtc.yaml#, which does not define timeout-sec, so any
DTS specifying it fails dtbs_check.

[ ... ]

> @@ -732,6 +991,31 @@ static int pcf8525_get_inta_irq(struct i2c_client *c=
lient)
>  	return client->irq;
>  }
> =20
> +static int pcf8525_get_intb_irq(struct i2c_client *client)
> +{
> +	struct fwnode_handle *fwnode =3D dev_fwnode(&client->dev);
> +	int irq;
> +
> +	irq =3D fwnode_irq_get_byname(fwnode, "intb");
> +	if (irq >=3D 0 || irq =3D=3D -EPROBE_DEFER)
> +		return irq;
> +
> +	if (irq !=3D -ENOENT && irq !=3D -EINVAL && irq !=3D -ENODATA &&
> +	    irq !=3D -ENXIO)
> +		return irq;
> +
> +	if (fwnode_property_present(fwnode, "interrupt-names"))
> +		return 0;

[Severity: Medium]
Does pcf8525_get_intb_irq() swallow IRQ mapping errors when "intb" is
explicitly listed in interrupt-names?

fwnode_irq_get_byname() matches the name and calls fwnode_irq_get(), which
converts IRQ mapping failures into -EINVAL (and missing or malformed
specifiers return -EINVAL or -ENOENT). Converting those errors to 0 whenever
interrupt-names is present silently disables the watchdog instead of failing
probe. Checking fwnode_property_match_string() before fwnode_irq_get() would
distinguish a missing name from a real IRQ lookup failure.

[ ... ]

> @@ -809,6 +1093,38 @@ static int pcf8525_setup_wakeup_only(struct device =
*dev,
>  	return pcf8525_update_ctrl2(pcf8525, PCF8525_CTRL2_AF, 0);
>  }
> =20
> +static int pcf8525_suspend(struct device *dev)
> +{
> +	struct pcf8525 *pcf8525 =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	if (watchdog_active(&pcf8525->wdd)) {
> +		/* Keep the counter and WD_CD state; only detach WDTF from INTB. */
> +		ret =3D regmap_set_bits(pcf8525->regmap, PCF8525_REG_INTB_MASK1,
> +				      PCF8525_MASK1_WD_CD);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can an already-woken pcf8525_wdt_irq() thread issue I2C transfers after
pcf8525_suspend() returns?

pcf8525_suspend() runs during dpm_suspend(), before suspend_device_irqs()
runs in dpm_suspend_noirq(), and IRQ threads are not frozen by
freeze_processes(). If INTB fires just before PCF8525_MASK1_WD_CD is set,
the handler can still run while the parent I2C adapter is suspended:

CPU0                              irq/pcf8525-wdt
dpm_suspend()
  pcf8525_suspend()
                                  <INTB fires>
    regmap_set_bits(..., WD_CD)
  parent_i2c_suspend()
                                  pcf8525_wdt_irq()
                                    regmap_read(...)  <-- I2C suspended

Calling synchronize_irq() or disable_irq() on pcf8525->irq_intb in
pcf8525_suspend() (and re-enabling on resume if disabled) would ensure no
in-flight handler accesses the bus after suspend.

[ ... ]

> @@ -837,6 +1153,11 @@ static int pcf8525_probe(struct i2c_client *client)
>  	if (irq < 0)
>  		return dev_err_probe(dev, irq, "failed to get INTA IRQ\n");
> =20
> +	pcf8525->irq_intb =3D pcf8525_get_intb_irq(client);
> +	if (pcf8525->irq_intb < 0)
> +		return dev_err_probe(dev, pcf8525->irq_intb,
> +				     "failed to get INTB IRQ\n");

[Severity: Medium]
Should pcf8525_get_intb_irq() be skipped when CONFIG_WATCHDOG is disabled?

pcf8525->irq_intb is only used in pcf8525_watchdog_init(), which returns
immediately when !IS_ENABLED(CONFIG_WATCHDOG). Resolving it unconditionally
here causes RTC probe to fail or stay deferred if INTB points to an
unavailable or deferred interrupt controller on a kernel built without
CONFIG_WATCHDOG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207051209.1600=
357-1-shivprakash.gupta@nxp.com?part=3D3
