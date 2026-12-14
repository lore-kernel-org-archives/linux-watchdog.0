Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245555;
	b=hiTsOYqXDpm5+edoT+eIzI0+MjEcmR0CGocNnbKy/K+1M/3l+1O30t4MRVPN8FnaZFz5
	 iDGWBVOOU6+0W0zJNXUhFP9l0SxZabxDKdjLwEHjxqbc53THjxaPzjLnXeZXCpkWBP3ju
	 aPVF2UJcoQq6LaiarKYhLekmjI4oWLPG//6PFVyg2RuJvewjQ/trOOZNvGQ6AEc0JgRYU
	 mvrutkbLRtdCJnE/MBMpvPCZM2QBosxe0GyiYvYV6gO672ZoPM61VF8VVQSXAZ4T5F1Um
	 E5GW58obgzCV4wlWBVGeEoaw1EROIs/FcZalmGvuvb86C7K6j31wzMsi+7QgfPAYRTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rbOWTBL8OaqWmAdPitNCYFYAQRNDorwSKq01ezzjn1Q=;
	b=tthf3YVJteWOQqcNc6Mj1ysrWaqvQiHCSRiR0xoiUp1vffFrs10dwiNOL+RVRuLIs2IR
	 M6AFDEFSZVueLDbygQulxGLwIZUBAB6M/PLNcPceAUWd3FMANARjH0PMSBsXl18MSHFzs
	 Ac+WdGlK01oxzo3n0Fytvy1MfmGW13NaWvENaJCWwBDTYfWyj3tPQaHiR8Y45/W05gxPB
	 KpOS6Zr+bi9GmTG63ZgcZw5q03pEWmBd0UtuNQwGePxahabpiYBgIWe2i4+0jvfDj7VjK
	 RaPCVof1HgCMwJlU7LRh4F8/MmgRzdrEk4MOQEZJAJVAJCo5jn0GjZA/DSGHyrxqE0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyq0RRCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B53D606A31D;
	Mon, 14 Dec 2026 10:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyq0RRCA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96FE1F00936;
	Mon, 14 Dec 2026 10:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245555;
	bh=rbOWTBL8OaqWmAdPitNCYFYAQRNDorwSKq01ezzjn1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eyq0RRCAfuUL2gxcYFk/3s6GbO2n+HTM+eWG0BU+YXW9PVgdvD12RMNfPI4+tzW1R
	 PikoV4oq5ZgrauJvQ9+iqDVvQ8sAZt8MFISwyM9rijP9UBN1bcOrhBTEPk4ztdGyFK
	 FecN5yKlpQdiuGaKSMZ+fW5nUENJh3madiHaIKvBbj99eh0I1Oq0IX1u6GZUPHFXEP
	 ojfKFDfafvz0i3qSmj0sNouTG4YUzopNHUo8ecD1UTN+jw/rH1INss6BiKZCPl3P+5
	 KZiduoey7H1AjCCcjiNvpmfxdvhNTwg4fwReTHBrW6UIxl5vTUoph2sfhzLCp8eAYp
	 fahVtV1PiHEAg==
Message-ID: <sashiko-outbox-268341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/4] rtc: pcf8525: Add temperature sensor support via
 hwmon
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261214104116.8216-5-shivprakash.gupta@nxp.com>
References: <20261214104116.8216-1-shivprakash.gupta@nxp.com>
 <20261214104116.8216-5-shivprakash.gupta@nxp.com>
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
Date: Mon, 14 Dec 2026 10:52:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rtc: pcf8525: register hwmon device directly outside
  drivers/hwmon/
--

commit eb0bb22f3cac7e1a9ce17d1940f9161c734187ac
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

rtc: pcf8525: Add temperature sensor support via hwmon

This commit adds optional hwmon support to the PCF8525 RTC driver,
exposing the chip's temperature sensor and configurable measurement
interval via temp1_input and update_interval.

> diff --git a/drivers/rtc/rtc-pcf8525.c b/drivers/rtc/rtc-pcf8525.c
> index 4b975ea54ac08..9caadc2c78475 100644
> --- a/drivers/rtc/rtc-pcf8525.c
> +++ b/drivers/rtc/rtc-pcf8525.c

[ ... ]

> @@ -259,6 +264,157 @@ static int pcf8525_rtc_set_offset(struct device *de=
v, long offset)

[ ... ]

> +static void pcf8525_hwmon_register(struct device *dev, struct pcf8525 *p=
cf8525)
> +{
> +	struct device *hwmon_dev;
> +	int ret;
> +
> +	if (!IS_ENABLED(CONFIG_RTC_DRV_PCF8525_HWMON))
> +		return;
> +
> +	/* A cleared TEMP_RD_EN enables the digital readout in register 0x2e. */
> +	scoped_guard(mutex, &pcf8525->io_lock)
> +		ret =3D regmap_clear_bits(pcf8525->regmap, PCF8525_REG_CTRL5,
> +					PCF8525_CTRL5_TEMP_RD_EN);
> +	if (ret) {
> +		dev_warn(dev, "failed to enable temperature readout: %d\n", ret);
> +		return;
> +	}
> +
> +	hwmon_dev =3D devm_hwmon_device_register_with_info(dev, "pcf8525", pcf8=
525,
> +							 &pcf8525_hwmon_chip_info,
> +							 NULL);
> +	if (IS_ERR(hwmon_dev))
> +		dev_warn(dev, "failed to register hwmon device: %ld\n",
> +			 PTR_ERR(hwmon_dev));
> +}

[Severity: Low]
Should this hwmon registration and Kconfig option live in a separate
auxiliary device driver under drivers/hwmon/ instead of drivers/rtc/?

Under hwmon subsystem policy, new drivers registering hwmon devices
belong in drivers/hwmon/ to maintain subsystem layering and hwmon
maintainer review.  For chips whose primary function is not hardware
monitoring, the hwmon part should be an auxiliary driver there.

Since drivers/rtc/rtc-pcf8525.c is a new driver introduced in commit
"rtc: pcf8525: Add NXP PCF8525 RTC driver", the exemption for existing
drivers outside drivers/hwmon/ does not apply.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214104116.8216=
-1-shivprakash.gupta@nxp.com?part=3D4
