Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621683;
	b=rAy2o91VNXnYyKzbRPDZIi4qhu8WiKUjXpwkHmPSvgB6Zp2tY2Pr4HuXxNPp+e3kfHCp
	 FTTTgzfxI00YFPsj/Az+ei2jS+BE9j+r/0StPp5SxuFnHhbSp99jZriPKpVbM3/QBCf4P
	 BLTWsnGJ8qp2wn3anpIqz7AO0ovvVSCNiqsNQ7iN+Aa5pZFSiA+3iQ1AHgnhV/l78jwvZ
	 wdJn2fFk8n2huzrTZ/DoLPR+frD8tLocAomE3fxEOYTkncVOWNWSNEez20rxoRfej2meH
	 rYSdWWj7XbhEsK/fqkuybcabowxnkryGPosYq7p5ACLexsuEqhAxs3URA40CUOSHVfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oPXxrxktur4oI5Msb9VtOpdhjMaVT6LTtKBptF62kjI=;
	b=R2nWdPiNcpmoPufm0oQH31thCfxJYhvl4Gb9pSju6uUeniaGajR0t7VphMeNHhSiB3VJ
	 ETKmGxgYlKJ9NlEIgpI8H9CDAN52PKmg0iE1wJy9wGVyLCZx4Ju9v2RLUfkPdR37fRNgZ
	 S0pt99eq3SFVEJrvgzY5VG53v8jY1oWEcpFNYaIRymgn4qHPlBkZ8KFa9YMPZOGf7qMKs
	 IqqmcBKrnBQxB59sPQF+AOlnSKHz69+7jxTQpt6WV1NyTGijxK2uzXfMadI5f4Odsg8iu
	 Wwm0O+iVctugQn/If4cOWwXzk6Fz7VcaV91R0ocPTkLRJDgXRlJxu4ydQP/MHMLhvdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7uZRWEZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D82606A31D;
	Mon,  7 Dec 2026 05:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7uZRWEZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F19A1F00936;
	Mon,  7 Dec 2026 05:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621683;
	bh=oPXxrxktur4oI5Msb9VtOpdhjMaVT6LTtKBptF62kjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M7uZRWEZaydwYT0s01zW/EEno2lPjMe/n/su8I6DVFbIAw5em6YEG0K0gBV5JbFIY
	 iBbHylTgC+IIw/1ZS6gC73xUIRPzQ/xeXejpqH2WoLyRw+jhHJfnSzL6kwd97r20uC
	 jLK++tUZYdW55gccxVaXzFwri1RVZCkMQUVm5SCTIGfrkdUGX8ovlQPNf7xUWUTqGN
	 aM6a93kaYpTl5If4SnGyKhfQExh23+bGPLLMxsfE71hPuNnBwq1L/b1JFqU49U7IOQ
	 sHv6m2O6OEpKYcgIGmbhGzqivliVG11/+hBQxXVnWFym1LCEtCBnxC3/H1b+4JBDtb
	 HXwoj8ZC+Bsag==
Message-ID: <sashiko-outbox-253369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/4] rtc: pcf8525: Add NXP PCF8525 RTC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207051209.1600357-3-shivprakash.gupta@nxp.com>
References: <20261207051209.1600357-1-shivprakash.gupta@nxp.com>
 <20261207051209.1600357-3-shivprakash.gupta@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:34:42 +0000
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
- [Medium] rtc: pcf8525: concurrent I2C accesses during
  pcf8525_otp_refresh() blackout
- [Medium] rtc: pcf8525: wakeup init mismatch in pcf8525_probe() hides
  wakealarm
- [Medium] rtc: pcf8525: RTC_VL_READ in pcf8525_rtc_ioctl() omits OSF
  and VLF flags
- [Medium] rtc: pcf8525: failed OTP refresh in pcf8525_set_time() is not
  retried
- [Low] rtc: pcf8525: undocumented timestamp sysfs ABI and timestamp1
  semantic clash
- [Low] rtc: pcf8525: missing multi-byte I2C functionality check in
  pcf8525_probe()
- [Low] rtc: pcf8525_ts_apply_offset() duplicates rtc_add_offset() via
  private fields
--

commit 012a5ad85a9a7eb0efd7d87a0fa07d62230b403d
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

rtc: pcf8525: Add NXP PCF8525 RTC driver

This commit adds an I2C RTC driver for the NXP PCF8525 with alarm, external
and last-write timestamp, aging offset, and backup power switchover support.

> diff --git a/drivers/rtc/rtc-pcf8525.c b/drivers/rtc/rtc-pcf8525.c
> new file mode 100644
> index 0000000000000..48363898b241b
> --- /dev/null
> +++ b/drivers/rtc/rtc-pcf8525.c

[ ... ]

> +static int pcf8525_otp_refresh(struct pcf8525 *pcf8525)
> +{
> +	unsigned int val;
> +	int ret;
> +
> +	ret =3D regmap_clear_bits(pcf8525->regmap, PCF8525_REG_CLKOUT,
> +				PCF8525_CLKOUT_OTPR);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_set_bits(pcf8525->regmap, PCF8525_REG_CLKOUT,
> +			      PCF8525_CLKOUT_OTPR);
> +	if (ret)
> +		return ret;
> +
> +	/* The OTP refresh needs up to 100 ms; do not access the chip meanwhile=
. */
> +	msleep(PCF8525_OTP_REFRESH_MS);

[Severity: Medium]
Can concurrent I2C accesses reach the chip during the 100 ms OTP refresh
window?

CPU0                              CPU1
rtc_set_time()
  mutex_lock(&rtc->ops_lock)
  pcf8525_set_time()
    pcf8525_otp_refresh()
      msleep(100)
                                  timestamp1_show()
                                    pcf8525_ts_read()
                                      regmap_bulk_read()  <-- I2C access

rtc->ops_lock only serializes rtc_class_ops callbacks, and regmap only locks
around individual register transfers.  timestamp1_show(),
timestamp0_show()/timestamp0_store(), the threaded pcf8525_irq() handler,
and pcf8525_unmask_irqs_inta() after devm_rtc_register_device() can all
issue I2C accesses while pcf8525_otp_refresh() sleeps.

Accessing the chip during this window violates the hardware requirement and
can cause I2C errors or fail the OTP refresh with -ETIMEDOUT.  A chip-wide
mutex (or custom regmap lock) ordered inside rtc->ops_lock and held across
pcf8525_otp_refresh() would serialize all callers without deadlocking
devm_rtc_unregister_device().

[ ... ]

> +	refresh_otp =3D old_time[0] & PCF8525_SC_OSF;

[ ... ]

> +	/* The write cleared OSF, so refresh the OTP even if STOP failed. */
> +	if (!ret && refresh_otp) {
> +		int otp_ret =3D pcf8525_otp_refresh(pcf8525);
> +
> +		if (!ret2)
> +			ret2 =3D otp_ret;
> +	}

[Severity: Medium]
If pcf8525_otp_refresh() fails here, will a retry of pcf8525_set_time() skip
the OTP refresh?

The preceding bulk write to PCF8525_REG_100THS already cleared
PCF8525_SC_OSF in hardware.  If pcf8525_otp_refresh() fails with a transient
I2C error or -ETIMEDOUT, the next RTC_SET_TIME call reads OSF as 0 and
returns success while leaving OTP calibration unrefreshed.

Tracking a pending OTP-refresh flag in struct pcf8525 (or checking
PCF8525_CLKOUT_OTPR) would ensure a subsequent pcf8525_set_time() retries
the refresh.

[ ... ]

> +	switch (cmd) {
> +	case RTC_VL_READ:
> +		ret =3D regmap_read(pcf8525->regmap, PCF8525_REG_CTRL3, &val);
> +		if (ret)
> +			return ret;
> +
> +		if (val & PCF8525_CTRL3_BF)
> +			flags |=3D RTC_VL_BACKUP_SWITCH;
> +
> +		return put_user(flags, (unsigned int __user *)arg);

[Severity: Medium]
Should RTC_VL_READ also report PCF8525_SC_OSF and PCF8525_MN_VLF?

pcf8525_read_time() treats PCF8525_SC_OSF as invalid time and warns on
PCF8525_MN_VLF, but RTC_VL_READ only inspects PCF8525_CTRL3_BF.  After power
loss or brownout with backup power disabled or depleted, userspace querying
RTC_VL_READ receives 0 instead of RTC_VL_DATA_INVALID.

[ ... ]

> +/* The RTC core only applies the start-year offset to calendar reads. */
> +static time64_t pcf8525_ts_apply_offset(struct pcf8525 *pcf8525, time64_=
t ts)
> +{
> +	struct rtc_device *rtc =3D pcf8525->rtc;
> +
> +	if (!rtc->offset_secs)
> +		return ts;
> +
> +	if ((rtc->start_secs > rtc->range_min && ts >=3D rtc->start_secs) ||
> +	    (rtc->start_secs < rtc->range_min &&
> +	     ts <=3D rtc->start_secs + rtc->range_max - rtc->range_min))
> +		return ts;
> +
> +	return ts + rtc->offset_secs;
> +}

[Severity: Low]
Could pcf8525_ts_apply_offset() reuse a helper exported by the RTC core
instead of reaching into rtc->offset_secs and duplicating rtc_add_offset()?

No other RTC driver reads rtc->offset_secs, which is internal to
drivers/rtc/interface.c.  The duplicated comparison also copies the mixed
signed/unsigned arithmetic with timeu64_t rtc->range_max, which wraps if
start-year is set below 1870 and causes the offset to be skipped.

Exporting a time64_t offset helper from drivers/rtc/interface.c would avoid
both the layering violation and the duplicated arithmetic.

[ ... ]

> +static DEVICE_ATTR_RW(timestamp0);
> +static DEVICE_ATTR_RO(timestamp1);
> +
> +static struct attribute *pcf8525_attrs[] =3D {
> +	&dev_attr_timestamp0.attr,
> +	&dev_attr_timestamp1.attr,
> +	NULL
> +};

[Severity: Low]
Are these sysfs attributes missing Documentation/ABI/testing/ entries, and
does timestamp1 clash with existing RTC drivers?

Neither timestamp0 nor timestamp1 is documented in
Documentation/ABI/testing/sysfs-class-rtc.  In addition, rtc-pcf2127.c
exposes timestamp1 as a writable attribute for a second external tamper
timestamp pin, whereas here timestamp1 is read-only and reports the last
calendar write time.

[ ... ]

> +	pcf8525->regmap =3D devm_regmap_init_i2c(client, &pcf8525_regmap_cfg);

[Severity: Low]
Should pcf8525_probe() check i2c_check_functionality() for I2C_FUNC_I2C or
I2C_FUNC_SMBUS_I2C_BLOCK?

On an adapter that only supports I2C_FUNC_SMBUS_BYTE_DATA,
devm_regmap_init_i2c() falls back to regmap_smbus_byte, which has no bulk
read callback.  regmap_bulk_read() in pcf8525_read_time() then splits the
7-byte calendar read into single-byte SMBus reads, allowing torn calendar
values across rollovers.

[ ... ]

> +	/* Wakeup must be set up before registering so wakealarm is exposed. */
> +	if (irq > 0 && !(client->flags & I2C_CLIENT_WAKE)) {
> +		ret =3D devm_device_init_wakeup(dev);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does gating devm_device_init_wakeup() on irq > 0 hide the wakealarm sysfs
attribute in wakeup-only mode on non-OF platforms?

The I2C core sets I2C_CLIENT_WAKE from wakeup-source only for OF nodes, and
for ACPI only when irq > 0.  On an ACPI or software-node system with
wakeup-source and no INTA IRQ, skipping devm_device_init_wakeup() leaves
device_can_wakeup() false at registration time, so rtc_does_wakealarm() hid=
es
/sys/class/rtc/rtcN/wakealarm.

Conversely, because wakeup is initialized only from
device_property_read_bool(dev, "wakeup-source") without checking
client->flags & I2C_CLIENT_WAKE, a board-info client with I2C_CLIENT_WAKE
and irq <=3D 0 has RTC_FEATURE_ALARM cleared and wakeup-only alarm setup
skipped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207051209.1600=
357-1-shivprakash.gupta@nxp.com?part=3D2
