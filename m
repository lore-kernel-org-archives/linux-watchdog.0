Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241031;
	b=s6IU+2QeqY3XiWalyZjJ71ExvqwnpIRqfkKqY8TSzhbwj1bCSN0nlhjXAllF4yu2fkZ4
	 et8zdtXKGh8/FBQjUkKqdoCR4mVrsCu2XX3wWDtCEm0TFaq1/RApWexAVPkLyNIOZ5Hxs
	 cpbTlGZLcQG+GUCFoF9uF8S8jatbbITAEVmeLvdhm9RkKMGeVLWVeIqEzFELoFEAnfbdV
	 SLj351hdShalUpxsStRj+X279KjQ//Y9E0o3eVUrD+utlfHy/6qbsk5WbEQarTf2w3FZg
	 66wm60/J3CqKAHS+GjzcqMn01W+FlqGVf/U6gyZcu+WYdiz3DtCbtTqVI43t3IszUrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241031;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1p0erSbwrQSzv9p91EhttS7Pb714ujde5LtbbHwziFI=;
	b=pWRUrYKc/QhisluzFcW1zvaEzCDy3JuXqnpcEEU3meJlgxzpzLud3RO4hcMlNb0dAKq9
	 AlXzepynWq+6GTLMgHwdipJvVh1TGZ57b4mDPJD93jMrFKmPfq6+Wt0tSx2dkdyw4fQY4
	 qIDJTwQZGMpdugCbQgLZDDTxgraOnNuyeYKX/VjK4emrAV8xxYL8wFZzP/TDnXKELbEcS
	 U3CD4xs6uWOHt2KB7oEx+Ek3yX30avoIvlQb+JkudSOE2HS6ZI+3xvR5EdSxUhLCWcJHN
	 yObxPqziUtxwHaHLmVD0s+oOi01XKOLvnzSNroJBXkRmH6qXiNusU8ogOSYvHLpbNHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiEd31oY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E187606A31D;
	Mon, 14 Dec 2026 09:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiEd31oY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FD471F01563;
	Mon, 14 Dec 2026 09:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241031;
	bh=1p0erSbwrQSzv9p91EhttS7Pb714ujde5LtbbHwziFI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jiEd31oYWB9MzIIWwSfoMgvKJiIOoaLwZyxE9H1sHpWzwjJOmPkMgpcyKY0eaPX3x
	 w0e0rUpcaVD+SH7EylDixU5xgM6jMhvVUMfQAlMYJPflkNEn4QbNQTJUiODyGLkYGl
	 SJw6XVg+HBA3ZOEfjZkD5+H2gBjfYTICF0Q7JwoJTC/R3EiUkPmVcIlvx/Iw5GGll1
	 ZNA5xa/H3A7sfUZl+A/QcxPrIJnKgkyyZDFjVHBHq8ZBIQqqe38RPWJBnkm4rBcOiv
	 L+UFtGQwilPMQL6qj052J1HRftaSX2rWoGS0SsIbZ8sVuPcxi5A0kYVC+Sto/oJTs5
	 lu7vXaoLONZ2g==
Message-ID: <sashiko-outbox-268193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: imx2_wdt: Allow deferred probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: linux-watchdog@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261214092625.1991339-1-stefan.ghetu@nxp.com>
References: <20261214092625.1991339-1-stefan.ghetu@nxp.com>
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
Date: Mon, 14 Dec 2026 09:37:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] watchdog: imx2_wdt Fixes tag cites wrapper commit 1cb9204cc6e2
- [Low] watchdog: imx2_wdt_probe() logs spurious dev_err() on
  -EPROBE_DEFER
--

commit b87b92e9e8f4d6fad1c0490c285ef40029374c9e
Author: Alice Guo <alice.guo@nxp.com>

> watchdog: imx2_wdt: Allow deferred probe
>
> The driver is registered with module_platform_driver_probe(), which
> tries to probe the device only once at registration time and discards
> the probe function afterwards. If a resource such as the watchdog
> clock is not yet available, devm_clk_get() returns -EPROBE_DEFER and
> the device is never probed again.
>
> This is seen on i.MX8MQ when the CCM clock driver is probed after the
> watchdog driver, leaving the system without a watchdog.
>
> Switch to module_platform_driver() and drop the __init annotation from
> the probe function so that deferred probing works.
>
> Fixes: 1cb9204cc6e2 ("watchdog: convert drivers/watchdog/* to use module_=
platform_driver_probe")
> Signed-off-by: Alice Guo <alice.guo@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

[Severity: Low]
Should the Fixes tag point to bb2fd8a844d3 ("watchdog: Driver for the
watchdog timer on Freescale IMX2 (and later) processors.") instead?

Commit 1cb9204cc6e2 ("watchdog: convert drivers/watchdog/* to use
module_platform_driver_probe") only replaced manual module_init() and
module_exit() wrappers around platform_driver_probe().  The __init
annotation and platform_driver_probe() registration that prevent deferred
probing were already present from the original driver commit.

> diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
> index f3655f2a391cc..17444a632df9e 100644
> --- a/drivers/watchdog/imx2_wdt.c
> +++ b/drivers/watchdog/imx2_wdt.c

[ ... ]

> @@ -475,6 +475,7 @@ static const struct of_device_id imx2_wdt_dt_ids[] =
=3D {
>  MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
> =20
>  static struct platform_driver imx2_wdt_driver =3D {
> +	.probe		=3D imx2_wdt_probe,
>  	.shutdown	=3D imx2_wdt_shutdown,
>  	.driver		=3D {
>  		.name	=3D DRIVER_NAME,
> @@ -483,7 +484,7 @@ static struct platform_driver imx2_wdt_driver =3D {
>  	},
>  };
> =20
> -module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
> +module_platform_driver(imx2_wdt_driver);

[Severity: Low]
With deferred probing enabled, will imx2_wdt_probe() now log a spurious
error whenever devm_clk_get() returns -EPROBE_DEFER?

drivers/watchdog/imx2_wdt.c:imx2_wdt_probe() {
	...
	wdev->clk =3D devm_clk_get(dev, NULL);
	if (IS_ERR(wdev->clk)) {
		dev_err(dev, "can't get Watchdog clock\n");
		return PTR_ERR(wdev->clk);
	}
	...
}

Each deferred probe attempt during a normal boot will print a misleading
error message and leave the deferral reason out of
/sys/kernel/debug/devices_deferred.  Using dev_err_probe() here would
suppress the log on -EPROBE_DEFER and record the deferral reason.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214092625.1991=
339-1-stefan.ghetu@nxp.com?part=3D1
