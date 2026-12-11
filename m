Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983574;
	b=CoOn1owTVG0y8bgYNpksV7S5SN5MLpkn46ycz2EhaYfe0qMJXs6OBEVbikyFR+xL6i5j
	 CYC86ZfS4u6SGCtXdz/y+MyU1SObiOPN3lnhfmYUDJCeMZGGivXBwZRX0cO9LNJ/oQPIB
	 JkC2m49qYaT61IEM638vo4OGTungMrH1pkpTqhHaFRqjmFxVkf0hbuUVmh1kX4FPgGieS
	 ApdgiW42uhfAfbYIqZcXi1++zHPdUwiquXAdtPN1vRfpoeUaC+Ah0W1lpyFVNJwJNbd1s
	 JG/tAuK/Nnbp2SgrT0brnDZxQc3WaNGOhKKqT3vjtyCfun/JsagvPlGiOtGSFHSewGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vtfEIHrtHXyvib8vZ1r3bvWqqmDMFTvyN3SCfumsjQM=;
	b=2TnwAP2Ktza7WZjm6CxZf+KDgrjmkixo99ylQ41tcxYoTOmaYJX+salUgUSYsqyb2l4u
	 lGcjSIdIk4JUVsV8vhnwvyaL4GJzTblMdgga0QObXvvp6MBacGZOiiFvjF1jYUjE7mTbS
	 bg6pEjVLW5avxyovjH8LaqWsEOgsGhPJyskBr+RQnmgebh67QHc5Y13NkqaqFrPTufIFi
	 It5ZL7vgkMQ1Cth+T3d/EFrfotE2GIPEaQIQ6X6T7SkQ2ZPIBoyw/776SrIx4SyXnUROX
	 nU3nYCkRjoxhO5JayTCdWxlkmRAoejSjxiWJ2rmgl1CNNVqB+7tdpzp+xBs2penOW7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzRkuLGD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB10606A31A;
	Fri, 11 Dec 2026 10:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzRkuLGD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819EE1F0092B;
	Fri, 11 Dec 2026 10:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983573;
	bh=vtfEIHrtHXyvib8vZ1r3bvWqqmDMFTvyN3SCfumsjQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TzRkuLGDGyzzJgGEF0JwP5dvZKvRhXeLPdyYGuE+McTktvLU9+pFyU5cv3l79YOUL
	 LRYwqFpnxaXYYUQ3qXEy/eYgvXmfp5GEp6EQIc6qLFcI2ktxRbls1ucaBDCYfOgH92
	 wjk3O3BCF8o4QggWIA6HMhBAB70uHrnR+ty+OIjOey9GVYap4LBYu+Hj2Ez3lco7Vq
	 jfwIlrXn+Mk0JbVuo5Yk3P3zW/ukzJSe8Oeq0GvW0sFxKTNiq7E7aNywiTAin+Ymvc
	 jeHY5Qo0rfs/PCK4ryry89UsWJvvwL1wvvhYZZeDgHHjzqUO6tOPut9lz/w+vsSl/6
	 1h+eFh1QZrkrg==
Message-ID: <sashiko-outbox-263037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: imx2_wdt: set the drvdata before requesting
 the IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-watchdog@vger.kernel.org
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261211091851.556369-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211091851.556369-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 10:06:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] watchdog: imx2_wdt: IRQ requested before clock enable and devm
  disable action
--

commit b8c3f11da7821032ef02eea979bdbbfb287c1bd1
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

watchdog: imx2_wdt: set the drvdata before requesting the IRQ

This commit moves watchdog_set_drvdata() ahead of platform_get_irq() and
devm_request_irq() in imx2_wdt_probe() so imx2_wdt_isr() does not
dereference a NULL driver_data pointer if an interrupt fires early.

> diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
> index 4240732b2c34f..58e82ae028ef4 100644
> --- a/drivers/watchdog/imx2_wdt.c
> +++ b/drivers/watchdog/imx2_wdt.c
> @@ -305,6 +305,8 @@ static int __init imx2_wdt_probe(struct platform_devi=
ce *pdev)
>
>  	wdev->data =3D of_device_get_match_data(dev);
>
> +	watchdog_set_drvdata(wdog, wdev);
> +
>  	ret =3D platform_get_irq(pdev, 0);
>  	if (ret > 0)
>  		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,

[Severity: High]
Can imx2_wdt_isr() now access IMX2_WDT_WICR before wdev->clk is enabled?

wdev->regmap is created with a NULL clk_id in devm_regmap_init_mmio_clk(),
so regmap does not manage the peripheral clock, and
clk_prepare_enable(wdev->clk) only runs after devm_request_irq().

If a bootloader-started watchdog has a pending pretimeout interrupt while
wdev->clk is gated off, imx2_wdt_isr() now gets a valid wdev and writes
IMX2_WDT_WICR with the clock off, causing a bus hang or external abort.

For the same ordering reason, devres teardown on probe failure or unbind
runs imx2_wdt_action() to disable wdev->clk before freeing the IRQ,
leaving imx2_wdt_isr() able to perform unclocked MMIO writes.

Moving platform_get_irq() and devm_request_irq() after
clk_prepare_enable(), devm_add_action_or_reset(), and
watchdog_set_drvdata() avoids the NULL pointer dereference while keeping
wdev->clk enabled for the entire lifetime of the IRQ handler.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211091851.5563=
69-1-yuanfuxie@stu.pku.edu.cn?part=3D1
