Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421569;
	b=FDqfEDcLvzqLKWEyb1o4oxdVrr7OfNiPPwyutPrtpNy+l+bWxyXYDYJTVAm8rCUqVUoP
	 RBGd5HTGeLRaNvgaYfEDWjmgXDK9aCr5eTdmQTnXPIew0uro+QwJVDUc5mOYWlczJdcS2
	 9y0n+3MDPvvj+sm/Sdn2s78TMaNhYp8ARhJg3hZAUke+4PbrPWjTRJIdJQ7SZc5NlQbt0
	 hXioM4A93KeSIzQOyKj2pHgiaW8dPt84qUbvXhQJw4t/hhhwo351OgQ55KMVjez/6qhQW
	 h1c5tncWtLZdFFvwoqYS3SHJUoOy/gyPUQnteLkHvC8fLcnTz0TOhcDY/RmK9LwWPcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j2xY9NJBY15ZdbCuUoJIkDtON56aqbP71vXFc66UIEs=;
	b=imx0jAmrSHnB6b7RvmXm/p3dOISajWShvc9TOmwk1a+IHu7sNWdD1l7SO9LX9L9E2Vr8
	 6WLSHJgxhmssD8G4EpPsfxmRqodUHnDbg0iccR/2/DrARc82dvOcvNTdr6nYsEsv5pHHZ
	 eemRcKanI6URzW6MLogUTonZbbngehoB/VVFbr5VEFmdBpWOTpusoU95GqvoGzijBHdvv
	 sa1zdzhUKvqqe3TfNVM4MD2neacIeRacmNboN5LLjSZWpJax71wldxGGmEg1jacdzgAL8
	 9hVRkhzSPExNn1ukux5GyeBOYTWsQfprI/QBNDScLFHn7EjHlgmX0/IPzIsEnGS2DRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNczdN1Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08E0606A31D
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 11:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNczdN1Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56BC41F00936;
	Wed, 16 Dec 2026 11:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421569;
	bh=j2xY9NJBY15ZdbCuUoJIkDtON56aqbP71vXFc66UIEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZNczdN1Y5+H/AB/LCoDFJakzZFgnBZQBzSYc+zErfiYobD8ZiF2LNqY5ZCxzMoO1D
	 7vpZRurGS2NybF/Pb78DSAJWPLQIg5ET6Kx15dgc7Fbf65iVMdytGvPrwrtGc/qF5p
	 N73qTL+1wjRLGzUCRJle5N2s1tguOnrQi2xijqhaew1PTx3mmmVqoGaAAR282xTfbq
	 BINOyKODzlJThouxpan6qn71AeRYXQC7mD7BJ9Gbg7QCrS8Zk5lDLWFZrgXcWKtiuB
	 UviXr98B7m0AsZ7LyeR7eVBYbYYQfw2Im/PD0HflS7jpyxm4KAPZd3hcDnUGZGF6TH
	 D4s2w8Rn76x/w==
Message-ID: <sashiko-outbox-272918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] watchdog: renesas_wwdt: add support for R-Car Gen5
 SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261216113109.5510-6-wsa+renesas@sang-engineering.com>
References: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
 <20261216113109.5510-6-wsa+renesas@sang-engineering.com>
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
Date: Wed, 16 Dec 2026 11:46:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] watchdog: renesas_wwdt: brittle of_irq_count() gate in
  wwdt_probe()
--

commit 8da9fc2b00ff522d2070e765487c64b6e45a19f3
Author: Wolfram Sang <wsa+renesas@sang-engineering.com>

watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs

This commit adds the renesas,rcar-gen5-wwdt compatible string and gates
requesting the "error" interrupt on of_irq_count() returning more than
one interrupt.

> diff --git a/drivers/watchdog/renesas_wwdt.c b/drivers/watchdog/renesas_w=
wdt.c
> index 6204300e77853..648c91e5cdf9f 100644
> --- a/drivers/watchdog/renesas_wwdt.c
> +++ b/drivers/watchdog/renesas_wwdt.c

[ ... ]

> @@ -115,24 +116,26 @@ static int wwdt_probe(struct platform_device *pdev)
[ ... ]
> +	num_irqs =3D of_irq_count(dev->of_node);
> +
> +	if (num_irqs > 1 && !(val & WDTA0ERM)) {
> +		ret =3D platform_get_irq_byname(pdev, "error");

[Severity: Low]
Can gating the "error" IRQ on of_irq_count() silently hide missing or
unparseable interrupts on R-Car Gen3 and Gen4?

When firmware clears WDTA0ERM on Gen3/Gen4, wwdt_probe() previously
failed probe via platform_get_irq_byname() if the "error" IRQ was
missing or failed to parse.  With the num_irqs > 1 check, of_irq_count()
returning 0 or 1 skips registering wwdt_error_irq and lets probe succeed.

This also ties a named IRQ lookup to a positional DT count and returns 0
when CONFIG_OF_IRQ is disabled.  Encoding the single-IRQ property in
renesas_wwdt_ids match data for renesas,rcar-gen5-wwdt would keep strict
error reporting on Gen3/Gen4 and avoid the of_irq_count() dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216113109.5510=
-4-wsa+renesas@sang-engineering.com?part=3D2
