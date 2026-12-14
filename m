Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245815;
	b=aV+67yMPVwzZQvc3dYwzyX2yEKL9yCOVU9CKJS/4JMjz0Fbq4UybBODzaBs7BD/zc6nV
	 rOM+GHnMxDoYSkmu5ZeEQUDV7/bmAjsiOrtOjp+NkcxTqV13uC88+3z2BrOfWbnEXfsA+
	 80GkesaDERODvu43dwQoGV4+ZvWhvQWf0IZaJZTnOZif1Z9pam5llLc0GEkYHeV5e6kiC
	 bZIif6FdzmqgKbXfhbRfxSadn0tswgfAdaUah7BU1Aw042ARO9CXAngwTD6Mnlk4yMkyq
	 XyGRT9dl5eGdmFXvYFCgvHd6zxDt5gyxF5+CNb1epR+Sws6Qh0lVcCdM7MSb/aqGMNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xsX5/LGwwh/5yNgK6zycDdPwCQXNLAEhblUjseYo4y0=;
	b=VludROGJXCGNkAh7EVUSkuzst8AqJths9XO4C+Hs7L2C3uiQJtg8nzg+skAzMUr+9JxX
	 SgQ7Zovj+L86VCAJ9oobiVx5GaKBGUYsOar9Fs6ZuKz4PsP4TkTGhqEUyV7l4op5zA0TO
	 K1Kcn9V+6GL9y/KOkvuT4ZvygpKMYi9kLlIbr7kJCVmgTLNEqCVSwtv1ZwtwVVt+iUE8j
	 nEwhyJCECWVD+HtBjwOeIoT/N+l1C6Zy1aPF+Lo2fE/0eqG1HSU3bUnEnnC53N5SU68f0
	 9u8GS58/7GKOO81yGDu/QhR05PpkdIdoepwr9LOebPcZX0W41ZFQ3lQSFoWVX1u9uvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i2zY4n/N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDA560A2603;
	Mon, 14 Dec 2026 10:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2zY4n/N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30AB51F01563;
	Mon, 14 Dec 2026 10:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245815;
	bh=xsX5/LGwwh/5yNgK6zycDdPwCQXNLAEhblUjseYo4y0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i2zY4n/NydQDA/JtyiPVpvPXA94YVa2/HNcXx/lj0BqbSOvFr1HxCVu6eIb2RB5qx
	 ZrsmSXHI9PfGjfYn6Xj5iQSRLfyz5gNbkz6PfC8E8zLKq2NIFkfXRUlBg1DZd5c1Ux
	 zPNk6pyvh9RdZOnImppfqkD5LNTwkMdxUSIwttKDHc/8tLB99NvZJ4nrbrmWXCnlIi
	 k3+flWR9URSgQ50knCovi+TRmVkUIYOwZTAHwchL2nh2Mk1eYnxs8n/I6WFyZ7ZMY+
	 NG0kIUov/wjYG93xUqRstpKgYLkAFjYHs+w17nn/XBPdBqDnkCilreGC4M266YqnH7
	 Xz4fBIpXktftA==
Message-ID: <sashiko-outbox-268353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/4] rtc: pcf8525: Add NXP PCF8525 RTC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261214104116.8216-3-shivprakash.gupta@nxp.com>
References: <20261214104116.8216-1-shivprakash.gupta@nxp.com>
 <20261214104116.8216-3-shivprakash.gupta@nxp.com>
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
Date: Mon, 14 Dec 2026 10:56:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rtc: pcf8525_set_time() discards return value of CTRL1_STOP
  clear retry
- [Low] rtc: pcf8525_ts_apply_offset() duplicates rtc_add_offset() via
  private fields
- [Low] rtc: pcf8525_rtc_ioctl() reads 2 calendar bytes instead of full
  7-byte transfer
--

commit e28ababfbfbabd66459555c060340237caefed69
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

rtc: pcf8525: Add NXP PCF8525 RTC driver

This commit adds an I2C RTC driver for the NXP PCF8525 with alarm, aging
offset, backup power switchover, and sysfs attributes for external
timestamp capture and the last calendar write.

> diff --git a/drivers/rtc/rtc-pcf8525.c b/drivers/rtc/rtc-pcf8525.c
> new file mode 100644
> index 0000000000000..2075f44d6820c
> --- /dev/null
> +++ b/drivers/rtc/rtc-pcf8525.c
> @@ -0,0 +1,1115 @@

[ ... ]

> +static int pcf8525_set_time(struct device *dev, struct rtc_time *tm)
> +{

[ ... ]

> +	ret2 =3D regmap_clear_bits(pcf8525->regmap, PCF8525_REG_CTRL1,
> +				 PCF8525_CTRL1_STOP);
> +	/* Retry once to avoid leaving the clock stopped on a transient error. =
*/
> +	if (ret2)
> +		regmap_clear_bits(pcf8525->regmap, PCF8525_REG_CTRL1,
> +				  PCF8525_CTRL1_STOP);
> +
> +	/* The write cleared OSF, so refresh the OTP even if STOP failed. */
> +	if (!ret && pcf8525->otp_pending) {
> +		int otp_ret =3D pcf8525_otp_refresh(pcf8525);
> +
> +		if (!otp_ret)
> +			pcf8525->otp_pending =3D false;
> +		if (!ret2)
> +			ret2 =3D otp_ret;
> +	}
> +
> +	if (ret)
> +		return ret;
> +
> +	return ret2;
> +}

[Severity: Medium]
Should the retry of regmap_clear_bits() update ret2?

If the first attempt fails with a transient I2C error and the retry
succeeds, ret2 still holds the stale error.  pcf8525_set_time() then
returns failure despite restarting the clock, and when otp_pending is
set, the !ret2 check masks any error from pcf8525_otp_refresh().

> +
> +static int pcf8525_rtc_ioctl(struct device *dev, unsigned int cmd,
> +			     unsigned long arg)
> +{
> +	struct pcf8525 *pcf8525 =3D dev_get_drvdata(dev);
> +	unsigned int flags =3D 0;
> +	unsigned int val;
> +	u8 status[2];
> +	int ret;
> +
> +	switch (cmd) {
> +	case RTC_VL_READ:
> +		scoped_guard(mutex, &pcf8525->io_lock) {
> +			ret =3D regmap_read(pcf8525->regmap, PCF8525_REG_CTRL3, &val);
> +			if (ret)
> +				return ret;
> +
> +			if (val & PCF8525_CTRL3_BF)
> +				flags |=3D RTC_VL_BACKUP_SWITCH;
> +
> +			ret =3D regmap_bulk_read(pcf8525->regmap, PCF8525_REG_SECONDS,
> +					       status, sizeof(status));
> +			if (ret)
> +				return ret;
> +
> +			if (status[0] & PCF8525_SC_OSF)
> +				flags |=3D RTC_VL_DATA_INVALID;
> +			if (status[1] & PCF8525_MN_VLF)
> +				flags |=3D RTC_VL_ACCURACY_LOW;
> +		}

[Severity: Low]
Is a 2-byte read from PCF8525_REG_SECONDS safe here?

pcf8525_probe() checks single-transfer support for PCF8525_CAL_READ_LEN
(7 bytes) for calendar access, and pcf8525_set_time() reads all 7 bytes
even though it only inspects PCF8525_SC_OSF.  If the hardware requires a
full calendar read, RTC_VL_READ should read PCF8525_CAL_READ_LEN bytes.

[ ... ]

> +/* Apply the start-year offset as the RTC core does for the calendar. */
> +static time64_t pcf8525_ts_apply_offset(struct pcf8525 *pcf8525, time64_=
t ts)
> +{
> +	struct rtc_device *rtc =3D pcf8525->rtc;
> +	time64_t range_max =3D rtc->range_max;
> +
> +	if (!rtc->offset_secs)
> +		return ts;
> +
> +	if ((rtc->start_secs > rtc->range_min && ts >=3D rtc->start_secs) ||
> +	    (rtc->start_secs < rtc->range_min &&
> +	     ts <=3D rtc->start_secs + (range_max - rtc->range_min)))
> +		return ts;
> +
> +	return ts + rtc->offset_secs;
> +}

[Severity: Low]
Can this use a shared RTC core helper instead of reading internal
struct rtc_device fields directly?

No other RTC driver reads rtc->offset_secs or rtc->start_secs; both are
private to drivers/rtc/class.c and rtc_add_offset() in
drivers/rtc/interface.c.  Casting range_max to time64_t only here also
diverges from calendar reads if the expanded range ends before 1970.

Fixing the arithmetic in rtc_add_offset() and exporting a shared helper
would avoid duplicating the logic and keep both paths consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214104116.8216=
-1-shivprakash.gupta@nxp.com?part=3D2
