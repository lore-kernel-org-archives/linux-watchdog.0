Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621148;
	b=5XaXffPGgvZqRhfz/3vhqUv3m6y431JLUJhP0tME/DPUYvSVWhLFsuvMVstCe9lk6wCm
	 BS2k+OnW4X+HgXHSthC/u3c9mVcLFz3no/EQ0ogi8fWOJ1dkSwpXO82PAZugCJfJp84kY
	 u48JCRm6gHLN76yF4PAMDu6jr/Y4UAZnLOXlHrOjh+V3HBEuvMIwaurYxJgoKKe7t0uvK
	 QfPc3oGigogSxKGVb0oJPyHQz89bDB26FL/b/xdghFEuS/6WbzkyQJlE3udnG8o6Uq/zg
	 L2Gq9sX//Bpna9HYYAm/m8VaPmOvroxjrXMEDmg/vew/wrGkM8kSk7gWj6EC0rZdPZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621148;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EqkKYe1/tTDMLnmzw8Qwjv/NSSNMH/ILuwYl0C9hagw=;
	b=aUhGyBJHI0NS+E9th6I8dtpOImc1kmFhvVjKmBaDE1cnjqdvbNhEu6k8OvRINrGcopf+
	 Lv3PLKpyQ3h7Ff+GYi/B746ThSGQ4tXNp7kpEhxg2Mgh+Yn5+WDYMJQlqDfX3JHErJAOZ
	 xGTHIEixCchgKHdKUwIxdv5od86A6I2W4jfJ03aYpgGvRLfrGBVe9QMHJYxzDk7rGu//x
	 trj3rK+Vwc2KCTsYexVbWK7lUKbi/8pXkwt37Ou7katutouc2CAC41LMwXY0/ibCKJC39
	 pBYmSY/GxXF5LqPDmW4HA6Gy7JG+vRBylLJ76TqavaWIfR5U0PliTRlzwQvyLDAL0ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZ0K9Bwr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8FE606A31D;
	Mon,  7 Dec 2026 05:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZ0K9Bwr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F318E1F0093B;
	Mon,  7 Dec 2026 05:25:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621148;
	bh=EqkKYe1/tTDMLnmzw8Qwjv/NSSNMH/ILuwYl0C9hagw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nZ0K9BwrmpJz0QseP5UEta9sQB0FcVn34/cLOwX7JZR5R9uJaUhv8bk4r50EaoMnt
	 5uGsDPAJBiTuxYoB85csnvsrrTgpB5KoWNSW/hV6EQpd02M6WRIhCXb7pG6QZRWS25
	 iTqOEZvbbEZ5BxiFzO8e/AC+VjZ3xkXtzrie49ww5NYBUDZztcXkdSIYIJbiKtws+2
	 167yUNMeMFdLaheXeGSN/K/s93d7RXh9gyA70uEqFDD9ndhWMW0e6UOgytAuifuVCt
	 JeBHPc6yvHAdbCBhgsWW4SnZlWMUblcE5/3ASwPrQSQcgvnIzT0Md1K/dFjYbAhSPt
	 73mErRpseD2Dg==
Message-ID: <sashiko-outbox-253354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/4] rtc: pcf8525: Add temperature sensor support via
 hwmon
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207051209.1600357-5-shivprakash.gupta@nxp.com>
References: <20261207051209.1600357-1-shivprakash.gupta@nxp.com>
 <20261207051209.1600357-5-shivprakash.gupta@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:25:47 +0000
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] rtc: pcf8525: unsynchronized hwmon accesses race with
  pcf8525_otp_refresh()
- [Medium] rtc: pcf8525: pcf8525_otp_refresh() races with watchdog, ts,
  and IRQ accesses
- [Low] rtc: pcf8525: wrong hwmon sysfs attribute name in Kconfig help
- [Low] rtc: pcf8525: signed overflow and wrong TCR in
  pcf8525_hwmon_write_interval()
--

commit b9cb0bea3efe4f06084c50daa8f34e546757de19
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

rtc: pcf8525: Add temperature sensor support via hwmon

This commit exposes the PCF8525 on-chip temperature sensor and its
programmable measurement interval through the hwmon subsystem under
CONFIG_RTC_DRV_PCF8525_HWMON.

> diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
> index 68b17ad29ed40..d5c3468e98678 100644
> --- a/drivers/rtc/Kconfig
> +++ b/drivers/rtc/Kconfig
> @@ -537,6 +537,16 @@ config RTC_DRV_PCF8525
>  	  This driver can also be built as a module. If so, the module
>  	  will be called rtc-pcf8525.
> =20
> +config RTC_DRV_PCF8525_HWMON
> +	bool "HWMON support for NXP PCF8525"
> +	depends on RTC_DRV_PCF8525 && HWMON && !(RTC_DRV_PCF8525=3Dy && HWMON=
=3Dm)
> +	default y
> +	help
> +	  Say Y here to expose the PCF8525 on-chip temperature sensor
> +	  through the hwmon interface (temp1_input in millidegrees Celsius).
> +	  The sensor resolution is 1 degree C.  The measurement interval is
> +	  programmable from 1 to 32 minutes via hwmon chip_update_interval.

[Severity: Low]
Should this say update_interval instead of chip_update_interval?

hwmon_chip_attrs in drivers/hwmon/hwmon.c exposes hwmon_chip_update_interval
to userspace as update_interval, so chip_update_interval names a sysfs
attribute that does not exist.

> diff --git a/drivers/rtc/rtc-pcf8525.c b/drivers/rtc/rtc-pcf8525.c
> index f85103529c9c0..48bb48c9e38f8 100644
> --- a/drivers/rtc/rtc-pcf8525.c
> +++ b/drivers/rtc/rtc-pcf8525.c
[ ... ]
> @@ -241,6 +246,146 @@ static int pcf8525_rtc_set_offset(struct device *de=
v, long offset)
>  				 buf, sizeof(buf));
>  }
> =20
> +static const int pcf8525_hwmon_interval_ms[] =3D {
> +	32 * 60 * 1000,
> +	16 * 60 * 1000,
> +	8 * 60 * 1000,
> +	4 * 60 * 1000,
> +	2 * 60 * 1000,
> +	60 * 1000,
> +};
[ ... ]
> +static int pcf8525_hwmon_write_interval(struct pcf8525 *pcf8525, long va=
l)
> +{
> +	unsigned int tcr;
> +
> +	tcr =3D find_closest_descending(val, pcf8525_hwmon_interval_ms,
> +				      ARRAY_SIZE(pcf8525_hwmon_interval_ms));

[Severity: Low]
Can an extreme negative value written to update_interval overflow signed
arithmetic in find_closest_descending() and pick the wrong TCR value?

hwmon_attr_store() parses the sysfs input with kstrtol() and passes any
signed long straight through.  When val is in [LONG_MIN, LONG_MIN + 120000],
the signed subtraction __fc_a[__fc_i - 1] - __fc_x (120000 - val) in
find_closest_descending() overflows, wrapping to a negative value so
__fc_right < __fc_left evaluates true and selects TCR 4 (2 minutes) instead
of TCR 5 (1 minute), while triggering UBSAN signed-integer-overflow.

Clamping val with clamp_val() to the supported range (or rejecting negative
values with -EINVAL) before calling find_closest_descending() avoids both.

> +	return regmap_update_bits(pcf8525->regmap, PCF8525_REG_CLKOUT,
> +				  PCF8525_CLKOUT_TCR_MASK,
> +				  FIELD_PREP(PCF8525_CLKOUT_TCR_MASK, tcr));
> +}

[Severity: Medium]
Can concurrent hwmon accesses race with pcf8525_otp_refresh() and break OTP
refresh?

pcf8525_set_time() calls pcf8525_otp_refresh() under rtc->ops_lock, which
toggles PCF8525_CLKOUT_OTPR and sleeps 100 ms while the chip must not be
accessed.  hwmon callbacks only hold hwdev->lock, so nothing serializes them
against that window:

CPU0                                 CPU1
rtc_set_time()
  mutex_lock(&rtc->ops_lock)
  pcf8525_set_time()
    pcf8525_otp_refresh()
      regmap_clear_bits(...OTPR)
      regmap_set_bits(...OTPR)
      msleep(100)
                                     hwmon_attr_store()
                                       mutex_lock(&hwdev->lock)
                                       pcf8525_hwmon_write_interval()
                                         regmap_update_bits(CLKOUT, ...)
                                           <-- I2C access during refresh;
                                               can write back OTPR=3D0
      regmap_read(CLKOUT, &val)
        !(val & OTPR) -> -ETIMEDOUT

Because PCF8525_REG_CLKOUT is uncached and shares its byte with
PCF8525_CLKOUT_OTPR, a concurrent update_interval write can disturb OTP
refresh or write back a cleared OTPR bit, causing pcf8525_set_time() to fail
with -ETIMEDOUT.

The world-readable temp1_input and update_interval reads in
pcf8525_hwmon_read() can likewise issue I2C transfers during the 100 ms
window.

In pcf8525_probe(), pcf8525_hwmon_register() also writes PCF8525_REG_CTRL5
after devm_rtc_register_device() has exposed the RTC, allowing that write to
race with an immediate RTC_SET_TIME.

[Severity: Medium]
Can watchdog, timestamp sysfs, and threaded IRQ paths also access the chip
during the 100 ms OTP refresh window?

The same locking gap exists for the non-RTC paths added earlier in this
series in commit "rtc: pcf8525: Add NXP PCF8525 RTC driver" and commit
"rtc: pcf8525: Add watchdog support".  pcf8525_otp_refresh() only runs under
rtc->ops_lock while regmap's mutex is dropped across msleep():

drivers/rtc/rtc-pcf8525.c:pcf8525_otp_refresh() {
    ...
	/* The OTP refresh needs up to 100 ms; do not access the chip meanwhile. */
	msleep(PCF8525_OTP_REFRESH_MS);
    ...
}

Because the watchdog callbacks, timestamp sysfs handlers, and threaded IRQ
handlers (pcf8525_irq() and pcf8525_wdt_irq()) do not share a chip-wide lock
with pcf8525_otp_refresh(), any of them can issue I2C transfers during the
refresh window and interfere with OTP refresh or trigger -ETIMEDOUT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207051209.1600=
357-1-shivprakash.gupta@nxp.com?part=3D4
