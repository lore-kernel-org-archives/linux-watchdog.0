Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337827;
	b=XILpqno65fMGN5MROiKgB/QPRa6Y/XKhDxGafxdKmGNQNTvBXSieaUeb0SuZaFsyp5Ym
	 g5fsgM8/8YTxRmNh9XODZ6Mn6EQvTnbKzKXodCro7Tl6ZBqn1B6X3HirF1Lpt774D8b39
	 A3PFaaBalIIUjEI1w+Cn3Osc/fXjA3A8UNm1CUhD1JfrdHKFXXnUagiWNpKviv/xCTc1y
	 ycA+5mosragkz3WuXyZn8+bQP9Rg/JZrKVNP3SsL1jeFoVqVY+PTyYuY/j5+7moPAMkIw
	 6NAPf1tg+/ffEh+9TMu7akXAxnmHnDynjp++Albpen0EbGQ+0sQtyR/fKzDtAJfIjjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wawu0sqxO5jp7yq/JhtZbvW59uDTlBE6qxwiMRQcitQ=;
	b=YSQfDjjYX6uLb236Ce3+t4BvYMIizgxZ7IpwtogxKN+m1o/ruer02U86d8992vqU3f5j
	 cD2aJ6sMkAAlRR7sLMH6GEAY+PHOtnwRcsA0wCqOgiRPs45IfnVj6mW90ZnN40NziQ9/p
	 MqubdlQN4WvB3agTaPhcEQpsVtR3Ek9celoa9XR4c0dBaVaW4DUx94JVbAWpTXmHrzMkA
	 bTfBiMVAbjVZcAHH+FZ/ZgirtYcjumnPAUMEn/pOoTKg3ppongoOWnylb5OJE60USpo7Y
	 Ccfhl6+NcFQo8sbSwcZ6pl1BPWjwDbyS2LN+Ut+gxHbq/FIdZpYG+WgbPF3HdzqPGeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTFoPG1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571EA606A324;
	Tue, 15 Dec 2026 12:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTFoPG1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBAB91F0156B;
	Tue, 15 Dec 2026 12:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337827;
	bh=wawu0sqxO5jp7yq/JhtZbvW59uDTlBE6qxwiMRQcitQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KTFoPG1mOaHFA9GsULnSFkCAcBKUuawYtvxCEV6fFYKIpxVRbS3SOKVm9b8GtxL4w
	 LXIvVD73s7ZQKULILbzOTLItH/Lus5ZS/cffA8bVxy1ZaS3K15uQKHITefmSSyAgmQ
	 XNGl5gOvS1Cd6xGmvkO5/XTbd4EY2GFUU3sd0X2p4Th5n/MUAYqF+mXIuc9sbUajL2
	 QbfJ3sc2uunF7zStdxJCUDsn1ctz1Xrculd9MofsRi4Vux4jCNkYwf6Uc4doklCctx
	 g1r4HHfsY3FaGQCtRkfhLU4dtHn1S392TduUzK/odjZ7TvHAtdU60MHdnhOzgv8+8l
	 S3MeK2KcNRhxg==
Message-ID: <sashiko-outbox-270591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] watchdog: imx2_wdt: Allow deferred probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: linux-watchdog@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215121708.2242505-3-stefan.ghetu@nxp.com>
References: <20261215121708.2242505-1-stefan.ghetu@nxp.com>
 <20261215121708.2242505-3-stefan.ghetu@nxp.com>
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
Date: Tue, 15 Dec 2026 12:30:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] watchdog: imx2_wdt: unbind/rebind crashes imx2_wdt_isr() on bad
  IRQ ordering
- [Medium] watchdog: imx2_wdt: sysfs unbind leaks watchdog_core_data and
  module refcount
--

commit 951d5af74ad00d398d60ed481d0f47f0d4b3c33f
Author: Alice Guo <alice.guo@nxp.com>

watchdog: imx2_wdt: Allow deferred probe

This commit switches imx2_wdt from module_platform_driver_probe() to
module_platform_driver() and removes __init from imx2_wdt_probe() so
deferred probing works when the watchdog clock is not yet ready.

> diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
> index 5edb9ef8c7cd6..a720362ab4fe5 100644
> --- a/drivers/watchdog/imx2_wdt.c
> +++ b/drivers/watchdog/imx2_wdt.c
[ ... ]
> @@ -472,6 +472,7 @@ static const struct of_device_id imx2_wdt_dt_ids[] =
=3D {
>  MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
> =20
>  static struct platform_driver imx2_wdt_driver =3D {
> +	.probe		=3D imx2_wdt_probe,
>  	.shutdown	=3D imx2_wdt_shutdown,
>  	.driver		=3D {
>  		.name	=3D DRIVER_NAME,
> @@ -480,7 +481,7 @@ static struct platform_driver imx2_wdt_driver =3D {
>  	},
>  };
> =20
> -module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
> +module_platform_driver(imx2_wdt_driver);

[Severity: High]
Does dropping module_platform_driver_probe() without setting
suppress_bind_attrs =3D true expose a NULL pointer dereference in
imx2_wdt_isr() on sysfs rebind?

module_platform_driver_probe() previously set suppress_bind_attrs =3D true,
blocking runtime unbind and rebind.  In imx2_wdt_probe(), devm_request_irq()
registers imx2_wdt_isr() before clk_prepare_enable(),
devm_add_action_or_reset(), and watchdog_set_drvdata().

Because the watchdog IRQ is level-triggered and unbind leaves
IMX2_WDT_WICR_WIE armed, a pretimeout asserted while unbound fires
immediately inside devm_request_irq() on rebind.  watchdog_get_drvdata() is
still NULL then, causing a NULL pointer dereference on wdev->regmap.

On sysfs unbind, LIFO devres teardown also runs imx2_wdt_action()
(clk_disable_unprepare()) before devm_free_irq(), so a pretimeout firing in
that window runs regmap_write_bits() with the watchdog clock gated and can
hang the bus on i.MX SoCs.

Setting .suppress_bind_attrs =3D true on imx2_wdt_driver.driver (or moving
devm_request_irq() after clock enable, devm_add_action_or_reset(), and
watchdog_set_drvdata()) avoids both regressions.

[Severity: Medium]
Can sysfs unbind now leak struct watchdog_core_data and a module reference
while the watchdog is running?

This hardware cannot be stopped once started, so when WDOG_HW_RUNNING is set
(such as at boot in imx2_wdt_probe() or after closing /dev/watchdog),
watchdog_dev.c holds an extra wd_data->dev and module reference.

On unbind, devm_watchdog_unregister_device() -> watchdog_cdev_unregister()
deletes the character device, cancels the keepalive timer and work (leaving
the hardware watchdog unpinged toward a reset), and drops only the initial
wd_data->dev reference without calling module_put().

With the character device gone and no open fd, watchdog_release() can never
run to drop the extra references, permanently leaking watchdog_core_data and
the module refcount.  Keeping .suppress_bind_attrs =3D true preserves defer=
red
probe without exposing this unbind path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215121708.2242=
505-1-stefan.ghetu@nxp.com?part=3D2
