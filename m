Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723151;
	b=nQmqPGXKEdy1X/ECRyz5Bqy8HquRKFMvfSKTsPs+5MQ1ESULNFpp3sXQnHsRByVZHC6z
	 XiOxF9uqaF5HDSfIgzCSAk8AJcMj3ed52p+IxVOxzf1AAK1U2tiF55Ti5r8vAl85EuAD7
	 kOD1wQTd+qrF3JQfbnZ/740bCfgQ38SFMI0PQ2kZ+DpcnlSMMPQsnKQpWSOHlOoLoQ0Un
	 NZijFyDFFvQ4turhXkHdiyVU+GTvj6a08NoESDRbAbAc+TmAq+PZ0i1Jl5/bmWlYmuWXA
	 XHzb25zSr19veghedyxIyA/3ha4mduPq/rFU5GBNEo4mbNQD46DxNf33kH1hhRKG+jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723151;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SzKSAB07q49Injp3xp8bgzqbnaKQLZlzahbAbArMHdU=;
	b=PjJwD7WJryLXLDwB1u6wrIEKcrpojzia7/e2b5j4LcvvKxWl+Ca+g6y4r1Tbhc/Dg8oC
	 osCTVCy6u8pNBH8EjsJSyFbrY/FixE5GpYyK8+i7FBHGDRGK/A6ii9L56Ic9G6p+f2m/H
	 Y81zjvM50iP2FOx/07JaYJXbuV6W1rwA7OGnw5XcO9pu2ytdnwG7CpsQAsL3gRgYj+FPr
	 GYfc5/VCkZsm76geCwLb0xouSiGK9DNx+0gzFrAPkFFicNMnDYfIBp3K8lFokiC5XHgXQ
	 G7rNB+naEer9m8V8vMV92zLceZnl/NQR2LNLedXD3EEanR/GtDtyc53xNe44F/EDniA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz5e7eWc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8F9606A684;
	Thu, 31 Dec 2026 13:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz5e7eWc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB0D1F000E7;
	Thu, 31 Dec 2026 13:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798723150;
	bh=SzKSAB07q49Injp3xp8bgzqbnaKQLZlzahbAbArMHdU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cz5e7eWcdIth9OlRmxHv/F11UQ4Rzey485GmKEb/VuO0zsN0JpUFU+zJ8IMcXsNQm
	 6uX08O9AGj3L8d0+uAI9S15EPX1w/iZY7EOKyZ9Ws069STD3DxZCLIP7PuIDRwIPgq
	 JvNmoUvjReB8dQ65VhPwypS1qXrb+ycK8Yi2J7VvTL8LH2M2AH1qDK0oPI0lShutRa
	 RWpphaP9l1ZkW09j5CEaD84kPJTYmjICby37k+iAA6w5C9FZ15RP624dAAg5OQ+lfO
	 XpsGFcdTCimAaTQ/K5vLX+1SRuY9qceWJgI4aS4msbkTKQClDL7lTCtrLLTh0P28aZ
	 F2E/xUhEYYx7w==
Message-ID: <sashiko-outbox-293975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: imx2_wdt: Keep the configured timeout over
 deep suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Johannes Schneider" <johannes.schneider@leica-geosystems.com>
Cc: linux-watchdog@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261231130828.3643484-1-johannes.schneider@leica-geosystems.com>
References: <20261231130828.3643484-1-johannes.schneider@leica-geosystems.com>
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
Date: Thu, 31 Dec 2026 13:19:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] watchdog: imx2_wdt: imx2_wdt_suspend_timeout() breaks non-LPM
  SoCs on suspend
--

commit a459d10a27a5931cbd8b5c8a25798483d08ccd66
Author: Johannes Schneider <johannes.schneider@leica-geosystems.com>

watchdog: imx2_wdt: Keep the configured timeout over deep suspend

This commit adds imx2_wdt_suspend_timeout() so that imx2_wdt_suspend()
keeps the configured watchdog timeout instead of raising it to the 128 s
hardware maximum when entering PM_SUSPEND_MEM with WCR.WDZST set.

> diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
> index 8ab25505b69f2..7f6618244b93b 100644
> --- a/drivers/watchdog/imx2_wdt.c
> +++ b/drivers/watchdog/imx2_wdt.c

[ ... ]

> @@ -382,6 +383,21 @@ static void imx2_wdt_shutdown(struct platform_device=
 *pdev)
>  	}
>  }
> =20
> +/* The counter must not expire while the system sleeps */
> +static unsigned int imx2_wdt_suspend_timeout(struct watchdog_device *wdo=
g)
> +{
> +	struct imx2_wdt_device *wdev =3D watchdog_get_drvdata(wdog);
> +	u32 val;
> +
> +	regmap_read(wdev->regmap, IMX2_WDT_WCR, &val);
> +
> +	if (pm_suspend_target_state =3D=3D PM_SUSPEND_MEM &&
> +	    (val & IMX2_WDT_WCR_WDZST))
> +		return min(wdog->timeout, IMX2_WDT_MAX_TIME);
> +
> +	return IMX2_WDT_MAX_TIME;
> +}

[Severity: High]
Can this cause premature watchdog resets during PM_SUSPEND_MEM on SoCs that
do not halt the watchdog counter in suspend?

imx2_wdt_setup() sets IMX2_WDT_WCR_WDZST unconditionally, and PM_SUSPEND_MEM
does not guarantee that the platform enters a hardware low-power mode that
stops the counter.

On i.MX25, imx25_suspend_enter() in arch/arm/mach-imx/pm-imx25.c accepts
PM_SUSPEND_MEM but only calls cpu_do_idle() without putting the clock
controller into doze or stop mode, so the counter keeps running and a short=
er
timeout will reset the system during sleeps that previously succeeded.

imx2_wdt_suspend_timeout() also ignores wdev->no_ping, which imx2_wdt_probe=
()
clears for fsl,imx7d-wdt because i.MX7D does not halt the watchdog in
low-power mode.

Keeping the configured timeout should check wdev->no_ping and be restricted
to compatibles known to halt the watchdog counter during PM_SUSPEND_MEM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231130828.3643=
484-1-johannes.schneider@leica-geosystems.com?part=3D1
