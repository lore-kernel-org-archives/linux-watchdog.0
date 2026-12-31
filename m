Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706135;
	b=4SAiE/IavSoD96un0HPIWhbOf/VfpLnA9UyHLIeNaJQg30L8cr1QWvYnJYBrPFR7w52Y
	 xwvKQq2QrEuUHJpyDJEMhLfk8F8o0IP00BVuRSSppWDKSYBL4f5AJDYy0k79yCXDbOXHH
	 Y9ayh4LE+M+RFdgXKiGBLOTectPpFBwwiw0phrEjB3WLpEQIQNPd/KrDvT9RgPhFVyPHq
	 8L3PjwKuFl/S56MuygYeFJ+tzEKLPbB6NTJI8P8ojFndG5tgd05z55W1TOIS3qdqrxAcy
	 ltsZ2JM1TONSiEAMHUD5lW6eYwsYR5PvM0CsYv1yGnDDfsivyWo2KN3jE+nsF4ptLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ffNC0YnCgvDTJJYI1hKi2l5lN0fhrhJIlou7XIiyuSU=;
	b=t2bLhgG2jsyYDh3x/3O3zdy712zHsYdnx3y1m7GFSGnsL+XRtPBhKeDmpwHD/M4uPgTd
	 znjVfqps8My+FgnaiYmfM5tlxxO2ATj0LUnzdzi+JNSem47sGn5PxxSrNibDrs/3NGUoM
	 fZuQCAx5N5wPxXT1a/+/AUi7Q5rLyWroBEibiaTYErk+SisSZYJhBvj68YdaIubSxTD3U
	 GQtW+DUrfBFe1ZYySM72DC18jqPONsjD0GBBn1I/ywkff3ZVgyc2xUjFMCbh1NGGG12Sa
	 DzhEVuOmw2DvUZSyHrCzc9BeDTI+9xD1lHLJlHpW1OlW60FG+XPsWsFHJAD+P5P6utQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfMMvRgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEAF6606A6A2;
	Thu, 31 Dec 2026 08:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfMMvRgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A0431F000E7;
	Thu, 31 Dec 2026 08:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706135;
	bh=ffNC0YnCgvDTJJYI1hKi2l5lN0fhrhJIlou7XIiyuSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VfMMvRgmdtka6HYZ1JzGyMD6va24KwjlXJjWlsauPbzpJ4PCJQ2m9EfOa3KjyNK9l
	 ISMRVIQXGxVQUwR+kKo7i/DQGinPeIVqGa1GeTqFrTW/MVUgxdpa3HuQE52UQVLfke
	 MhOL8WIqVTmw9Hg3l1Sqo4NFk3w/YlXynbwlJ2KZOSA3wUjhKUQC4NVx6iRf/RA9Zt
	 0jgJYi5pfBecAqg+ECaO5p5kMASdzrpBbJFvsBgqEGQT8FeVYvkcmHkrCnEj+z2XCS
	 5lEzKAop7u16s2IUslbIAyuULTS+WC8NGFpCs8kEpimGS2BFgbpl6cePrWxtocRyid
	 3RMCi+59dctgw==
Message-ID: <sashiko-outbox-293738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/4] rtc: pcf8525: Add NXP PCF8525 RTC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261231082247.1969688-3-shivprakash.gupta@nxp.com>
References: <20261231082247.1969688-1-shivprakash.gupta@nxp.com>
 <20261231082247.1969688-3-shivprakash.gupta@nxp.com>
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
Date: Thu, 31 Dec 2026 08:35:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: pcf8525: pcf8525_set_time() restarts already-stopped
  clock on error
--

commit 30f17cce841d4388df25406e090a8e0f5984b62a
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

rtc: pcf8525: Add NXP PCF8525 RTC driver

This commit adds a driver for the NXP PCF8525 I2C RTC with calendar,
alarm, backup power switchover, aging offset, and timestamp capture
support, and exports rtc_time64_add_offset() from the RTC core.

> diff --git a/drivers/rtc/rtc-pcf8525.c b/drivers/rtc/rtc-pcf8525.c
> new file mode 100644
> index 0000000000000..1123a13f40ff8
> --- /dev/null
> +++ b/drivers/rtc/rtc-pcf8525.c

[ ... ]

> +static int pcf8525_set_time(struct device *dev, struct rtc_time *tm)
> +{

[ ... ]

> +	ret =3D regmap_set_bits(pcf8525->regmap, PCF8525_REG_CTRL1,
> +			      PCF8525_CTRL1_STOP);
> +	if (ret) {
> +		pcf8525_restart_clock(dev, pcf8525);
> +		return ret;
> +	}
> +
> +	ret =3D regmap_write(pcf8525->regmap, PCF8525_REG_RESET,
> +			   PCF8525_RESET_CPR_CMD);
> +	if (!ret) {
> +		buf[0] =3D 0;
> +		buf[1] =3D bin2bcd(tm->tm_sec);
> +		buf[2] =3D bin2bcd(tm->tm_min);
> +		buf[3] =3D bin2bcd(tm->tm_hour);
> +		buf[4] =3D bin2bcd(tm->tm_mday);
> +		buf[5] =3D normalized.tm_wday;
> +		buf[6] =3D bin2bcd(tm->tm_mon + 1);
> +		buf[7] =3D bin2bcd(tm->tm_year - 100);
> +
> +		ret =3D regmap_bulk_write(pcf8525->regmap, PCF8525_REG_100THS,
> +					buf, sizeof(buf));
> +		pcf8525->calendar_uncertain =3D ret !=3D 0;
> +	}
> +
> +	ret2 =3D pcf8525_restart_clock(dev, pcf8525);

[Severity: Medium]
Can pcf8525_set_time() clear a pre-existing PCF8525_CTRL1_STOP bit on
error and resume a stale clock?

If the RTC enters pcf8525_set_time() already stopped with OSF clear
(e.g. after a prior write whose restart failed) and the STOP or CPR
write fails, pcf8525_restart_clock() still clears PCF8525_CTRL1_STOP
without updating the calendar.

Because pcf8525_read_calendar() relies on PCF8525_CTRL1_STOP to set
RTC_VL_DATA_INVALID when OSF and calendar_uncertain are clear, later
pcf8525_read_time() calls will accept the stale time as valid instead
of returning -EINVAL.

Reading PCF8525_REG_CTRL1 first and only restarting the clock when the
calendar write succeeded or STOP was originally clear would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231082247.1969=
688-1-shivprakash.gupta@nxp.com?part=3D2
