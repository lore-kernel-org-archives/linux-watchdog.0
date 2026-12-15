Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352621;
	b=fS+8LN1chcXu7H8YBfVP07cv/173KYvFpdtEE0p27UUJBeCk7/CflOtOtFkRy3e1IiRM
	 V8SLp0S8Y/hNWwadXxyPPs1/x5JS09dTph4TKHUI+KfiIMwTSncFmsXey7oCmgPc4gXS5
	 TfZgqPf+MtVTTPUDsBmSjxta8iaulPF4Lt64efC51de8GxFQdsX1Gg/1sYXxOQJpVJ5HN
	 lef1GA34xi7BOfH1L2csjbahaUHcIHidph5EWfeziaBtlyJo2FemtMbKnrxbhoiGKGBPQ
	 K/VARCPrZK57T/eoErLBqT0uPWbYZ49XYzlDg/jMnscR2GpJkfYIRp1T3Xe/60f9kuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5pr6NVX8hmhQUWy8C4rw2NO2/ZvN9zlX07VZEYaGTg8=;
	b=LtawgeTAvI2Jf0ylr4YCk5o4JZbpJvdfEPejFl/sULbkdPtAHYtpt5oz2Oc3OpfF2SKs
	 MuOkbwgTW77ouMvco8xUdAFVdfiJLbL70ocQUyy4SmqfvbwBSiiejL3XI02CvNgVoHWGk
	 CMIPUtGRQGJYStKRSgXHG6RBXq+aXPm+Bt16Jt2i31/E3hl2xBsIKJegd90MTZWejMsAa
	 TA/lk7cyNVhix6tO0ZmrIDXRxdBSNXixAq59Vq7OX2A2Upqchro8ccerfnKbaItLgIc6y
	 5OnF0x2QwV1NhEnuh3JZNryU42wWKV0IdTU+ws1n+9ntqlnTvdWPoOnzHurOIe/i82Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI6IfLPt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB3E606A31F
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 16:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI6IfLPt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 109221F00936;
	Tue, 15 Dec 2026 16:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352621;
	bh=5pr6NVX8hmhQUWy8C4rw2NO2/ZvN9zlX07VZEYaGTg8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HI6IfLPt6dB1RyscKnNQej+7ltqeGm8rWaZxrruLyUQJK/AO/qJVgd+TvKF8Vo28H
	 QnQmYHXPbxSKGz4oyI+CjCwMhCUmuyU8pPX9dTiZNhcYZDl00MMh3WVUmDe+OyLlkM
	 k8GhAjNTpgQEdt2FBIrCk2YsBWbkCCCuy78NDk9w9mbWZlY9KvZWhKWLlQPXY2uI6I
	 UxN9sKTs+STRTBiGD6NDohMQQ4VOC+2Qw2bLrI4NFpaqQQGpmW+VtuVlSqcg9i14cg
	 Ds+ISvHVjfgCveIk2slGP6BQFXpP6CETZivjhgi0ETNVFWisY+I9t9t22IO/gNJ9K+
	 WXUNVzGQ1ZIGw==
Message-ID: <sashiko-outbox-271082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/6] watchdog: w83627hf_wdt: Convert to platform
 driver model
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Louvel" <paul.louvel@bootlin.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261215-w83627hf_wdt-improvements-v6-2-5c8f4498d1aa@bootlin.com>
References: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
 <20261215-w83627hf_wdt-improvements-v6-2-5c8f4498d1aa@bootlin.com>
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
Date: Tue, 15 Dec 2026 16:37:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] watchdog: w83627hf_wdt: GCC W=3D1 -Wformat-truncation warning in
  wdt_probe()
- [Low] watchdog: w83627hf_wdt: redundant initialising dev_info() in
  wdt_probe()
--

commit 48fe97c638ad74f30e10a0bcb7a2301679af893b
Author: Paul Louvel <paul.louvel@bootlin.com>

watchdog: w83627hf_wdt: Convert to platform driver model

This commit converts the w83627hf_wdt watchdog driver to the platform driver
model, moving device initialization into wdt_probe() with devm helpers and
dev_err_probe() error reporting.

> diff --git a/drivers/watchdog/w83627hf_wdt.c b/drivers/watchdog/w83627hf_=
wdt.c
> index 1099a2e5f7e36..db35b5a92fc44 100644
> --- a/drivers/watchdog/w83627hf_wdt.c
> +++ b/drivers/watchdog/w83627hf_wdt.c

[ ... ]

> @@ -463,6 +457,58 @@ static int wdt_find(int addr)
>  	return ret;
>  }
> =20
> +static int wdt_probe(struct platform_device *pdev)
> +{
> +	const struct platform_device_id *id =3D platform_get_device_id(pdev);
> +	struct device *dev =3D &pdev->dev;
> +	struct watchdog_device *wdd;
> +	struct w83627hf_data *data;
> +	enum chips chip;
> +	int ret;
> +
> +	dev_info(dev, "WDT driver initialising\n");

[Severity: Low]
As reported by Guenter Roeck on v1 [1], should this initialising log line
be dropped as noise?  wdt_probe() already logs a dev_info() message when
initialization succeeds.

> +
> +	if (!id)
> +		return dev_err_probe(dev, -EINVAL, "failed to get chip id\n");
> +
> +	chip =3D id->driver_data;
> +
> +	data =3D devm_kzalloc(dev, sizeof(*data), GFP_KERNEL);
> +	if (!data)
> +		return -ENOMEM;
> +
> +	data->info.options =3D WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING | WDIOF_M=
AGICCLOSE;
> +	snprintf(data->info.identity, sizeof(data->info.identity), "%s Watchdog=
",
> +		 id->name);

[Severity: Low]
As reported by kernel test robot on v3 [2], does this snprintf() trigger a
GCC -Wformat-truncation warning under W=3D1 builds (and fail the build with
CONFIG_WERROR=3Dy)?

id->name is char[24] (PLATFORM_NAME_SIZE), so GCC computes up to 33 bytes
for "%s Watchdog" plus the NUL terminator into the 32-byte
data->info.identity buffer.  Using scnprintf() or bounding the format
precision (for example "%.22s Watchdog") avoids the warning.

[1] https://lore.kernel.org/r/e063aa8e-abb2-4142-b70c-1c3c1dba6ff1@roeck-us=
.net
[2] https://lore.kernel.org/r/202610080027.3OsJDwfo-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-w83627hf_w=
dt-improvements-v6-0-5c8f4498d1aa@bootlin.com?part=3D2
