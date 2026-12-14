Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271642;
	b=JeKA6v9WcaOrItP1v7yrlHTfnQ/6EQmE8bz/Pt/XaIeCGuvFMPBC4NoJjpNnBpNNWHFP
	 +mVM5KaVFFDf3Efl5S7SvtcftLIA+TSZU+7k2fKuidU0cDhIfxQy0KND+rFezoPTc1YQ3
	 P/MDVMzJZbHx0SaEyY2H9ulH0jx7J9xbFPWFXSB269PrPz5LhOvsLqM0u2whvhiTeWb6K
	 mO0hkNEBUBieT7gBlxhWTwPBZI2vk4O8FebBYyerhZNvMwJwXEn/DbZUz5Ft7Ybvr5mfw
	 id6Bd83Uhdbyf7xIud1LZRavj0tsqowVXuC4cOOqWJjG+spvkwi86TGEp/NwuXKkREw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271642;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r+Zopni3qXA9YUIMugLTukX1IzObrf0ij91QoH8JHwU=;
	b=5ilYm65XU/485S3MZVfFzoqFfL83+O9275eiffLq8Sf+s+7KS1pIO7tQrGHehZRdxhrT
	 Q0YGHjvYUsUCFmpWC6XYWc5o0Rd83ZHw+282pJrRyqJy/j+6/25zlI23+jgmjX9luuj+h
	 pkrV+qyEAxODwPqqFWBUZvpwJ/yctNjAn2x876pLN17pfSdwKvUsw7SVQ8f52aiG7dY4j
	 Dd6t/WuXmXU7xv/IQOIAiz4TpBZCxz1Ho75QNdhh8Dqaj2sKXQoam329F84CfQlJOb+Lk
	 CBaBbkQz9S5PsiPZm06+LzahH5rR1PtU9cG2IyAOo/ifXl0pL3/FNj3BKBRPEKSRyUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkKRFUTd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860FF606A31D
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 18:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkKRFUTd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B0B01F00936;
	Mon, 14 Dec 2026 18:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271642;
	bh=r+Zopni3qXA9YUIMugLTukX1IzObrf0ij91QoH8JHwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kkKRFUTdH4tXwJH+BdzKu5bU5ah4acwgoEbnIxLtBGsfgtYd3mY6IfzW8DbGglqEw
	 5S144UgwVJX89RuUDk31snbYnstzI64OEvIVbQ90UHvry6xDLbPGyBpNsBqKo7xzU8
	 HBNZNbteh1e5UcqSlnyz3YcIMCmzENpapg7JLzThnODvrayDdNu80yyvSPUC76V6Vb
	 1bvxBT2EX16U7kH3KC4u4Ir0pD4OijlQRxgxJ2+9CvFSFdv4/FUkpTzwmmOYAA0iZX
	 cJn8zqf3vVvnn9R0tfYFMulSqzHWAwzzxxaraQvUgvy/PY6UJ3DDptqwwisSeWHvdE
	 YIFsj1Bh0WzUw==
Message-ID: <sashiko-outbox-269223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: sp5100_tco: stop active timer across system
 sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrei Rusu de Castro" <arc@empyreal.works>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261214-sp5100-tco-sleep-4e81b2c9@empyreal.works>
References: <20261214-sp5100-tco-sleep-4e81b2c9@empyreal.works>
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
Date: Mon, 14 Dec 2026 18:07:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] watchdog: sp5100_tco: sp5100_tco_resume() omits non-efch_mmio
  PM re-enable
- [Medium] watchdog: sp5100_tco: sp5100_tco_reenable_mmio() ignores
  errors on resume
--

commit 4cffebfab03d68bb76615be8dd42491f17d30cc6
Author: Andrei Rusu de Castro <arc@empyreal.works>

watchdog: sp5100_tco: stop active timer across system sleep

This commit adds system-sleep suspend and resume callbacks to sp5100_tco so
an active watchdog timer is stopped before sleep and reconfigured and
restarted on wake.

> diff --git a/drivers/watchdog/sp5100_tco.c b/drivers/watchdog/sp5100_tco.c
> index 96ff3c5d116e3..c841eb7f680f9 100644
> --- a/drivers/watchdog/sp5100_tco.c
> +++ b/drivers/watchdog/sp5100_tco.c

[ ... ]

> +static void sp5100_tco_reenable_mmio(struct device *dev)
> +{
> +	void __iomem *addr;
> +
> +	if (!request_mem_region_muxed(EFCH_PM_ACPI_MMIO_PM_ADDR,
> +				      EFCH_PM_ACPI_MMIO_PM_SIZE,
> +				      "sp5100_tco")) {
> +		dev_warn(dev, "Memory region 0x%08x busy, timer not re-enabled\n",
> +			 EFCH_PM_ACPI_MMIO_PM_ADDR);
> +		return;
> +	}
> +
> +	addr =3D ioremap(EFCH_PM_ACPI_MMIO_PM_ADDR, EFCH_PM_ACPI_MMIO_PM_SIZE);
> +	if (addr) {
> +		efch_update_pm_reg8(addr, EFCH_PM_DECODEEN, 0xff,
> +				    EFCH_PM_DECODEEN_WDT_TMREN);
> +		tco_timer_enable_mmio(addr);
> +		iounmap(addr);
> +	}
> +
> +	release_mem_region(EFCH_PM_ACPI_MMIO_PM_ADDR, EFCH_PM_ACPI_MMIO_PM_SIZE=
);
> +}

[Severity: Medium]
Should sp5100_tco_reenable_mmio() propagate errors to sp5100_tco_resume()
instead of returning void?

If request_mem_region_muxed() or ioremap() fails (the latter without even
logging a warning), or if firmware locks EFCH_PM_DECODEEN_WDT_TMREN clear
(which sp5100_tco_setupdevice_mmio() checks by reading the register back),
sp5100_tco_resume() still programs tco->tcobase and returns 0.

When tco->tcobase maps EFCH_PM_WDT_ADDR with decode off, writes are dropped
while the PM core sees a successful resume.  On the alternate ACPI MMIO
window, skipping tco_timer_enable_mmio() risks starting the timer without
1-second resolution and triggering an immediate reset.

sp5100_tco_resume() also skips the SP5100_WDT_DISABLED check that
sp5100_tco_timer_init() performs on SP5100_WDT_CONTROL.  Returning an error
from sp5100_tco_reenable_mmio() and checking SP5100_WDT_DISABLED before
programming tco->tcobase would report these failures to the PM core.

> +
> +static int sp5100_tco_resume(struct device *dev)
> +{
> +	struct sp5100_tco *tco =3D dev_get_drvdata(dev);
> +	u32 val;
> +
> +	if (tco->tco_reg_layout =3D=3D efch_mmio)
> +		sp5100_tco_reenable_mmio(dev);
> +
> +	val =3D readl(SP5100_WDT_CONTROL(tco->tcobase));
> +	if (action)
> +		val |=3D SP5100_WDT_ACTION_RESET;
> +	else
> +		val &=3D ~SP5100_WDT_ACTION_RESET;
> +	writel(val, SP5100_WDT_CONTROL(tco->tcobase));
> +
> +	tco_timer_set_timeout(&tco->wdd, tco->wdd.timeout);
> +
> +	if (watchdog_active(&tco->wdd))
> +		return tco_timer_start(&tco->wdd);
> +
> +	return tco_timer_stop(&tco->wdd);
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(sp5100_tco_pm_ops, sp5100_tco_suspend,
> +				sp5100_tco_resume);

[Severity: Medium]
Does sp5100_tco_resume() also need to re-enable PM and PCI watchdog registe=
rs
for the sp5100, sb800, and efch layouts?

DEFINE_SIMPLE_DEV_PM_OPS wires sp5100_tco_resume() for S3 and S4 restore on
all layouts.  At probe, sp5100_tco_setupdevice() calls tco_timer_enable() to
set 1-second resolution, clear the disable bit, and enable MMIO decode (plus
PCI config decode on sp5100, which has no pci_driver to restore it).

Here, only efch_mmio re-enables PM registers on wake.  If S3 or S4 resets
those registers on sp5100, sb800, or efch, restarting the timer can arm it =
at
a shorter default resolution and trigger a spurious reset on wake, or leave
an active watchdog silently non-functional.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-sp5100-tco=
-sleep-4e81b2c9@empyreal.works?part=3D1
