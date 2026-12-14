Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279135;
	b=HZpV+XsAGlsOPf7w5ToP2SrVlm6VDj6DGJoSCNLoBHG+wx5zwPueKvFdAZp73bnPwAUG
	 DNT5DivTb6zVHLfyOdCm90rqt9vp1jYIBADfj/QfLwG8hj1IKBRJHd+w7aa+oqxYhl/R9
	 UVqq55ANDUbrsx7CQuWKASk1AFWqSDuiegdtufqFZKJ/WOLkmnrH02i3tZsProNrXf8M2
	 y4+DBC7Hd3ZxuSHGbQaNlq/PoPk8Hu7Oda+jRSTWqZIl+cB3FSucQ2y/g9hNvCrrIpXJo
	 j8eCVl49Hx25giC9l1n+f2bAXyblDqIAQLIwCNutohqze3hmh5FKt4PtNmp/+ISu4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1U37xSX1ETJHQdtZlJmKxbU8TrX9FlZBGVHIs849H+4=;
	b=FnUdZwq1vxwP3O91wPl8t7nVU7sd7Cp/1Nd4z6qle/OkFDom0IlS+Iksd0i1jLV/J2PR
	 NoaorAuyUkIrt8PAjbAYq/qNanAQ3ySe6hHkeRoUdQoL70KUe/ge4mvd4G6PXX6d0sLbm
	 InyvJVflhE6FeynGyEo1q0V5vfTFeC0mnNlZ/NlmaT2jY5g24QInd7ph+/IxHJEiJFfnw
	 8fDdCLizIT+igwrxaAHW95KtUxw1hp6IM8Ma+6FgaAA9dyrNqUvz1INcEEW0Oo8/dXfVR
	 b3egCImPp9QB0V23Y09nidpjNP/VrqCG8obatn0ZDdtT5FWUD78p6il07BVF7le51xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUTN10zQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFA4606A31D
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 20:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUTN10zQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A451D1F00936;
	Mon, 14 Dec 2026 20:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279134;
	bh=1U37xSX1ETJHQdtZlJmKxbU8TrX9FlZBGVHIs849H+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TUTN10zQgsbIgD5su11tTof0vImMkidMSiuf7duzL1PUPgIr05ZahQ9HIx1InrqO5
	 WbTzSuQW/NV6q621HHVk7rlpm4Yg8ywfLN/tPdfCtGxenSo4zceQRIxprwrnjCjOdk
	 C9ROL9MeNfNC2cXlBNMW49AHwUiPXe1S8xP2Lw1ZAQdgJO4yijOfElNZZVNlsFlgLf
	 E48S8aWqXnuNErnQEJQ1R3mrLTySgdhRpgnSvOUVML0fkpf7zv0c00VyEzW2n7fNRj
	 RFO26hpgITqlCxQvo+suhjSb5VFtiAg9kX36U5ty5UJ/INClDLsRNKj1SNzZrzL1b2
	 btobfDxVrcidw==
Message-ID: <sashiko-outbox-269416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] watchdog: sp5100_tco: stop active timer across
 system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrei Rusu de Castro" <arc@empyreal.works>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261214-sp5100-tco-sleep-v2-8f1d4a70@empyreal.works>
References: <20261214-sp5100-tco-sleep-4e81b2c9@empyreal.works>
 <sashiko-outbox-269223@kernel.org>
 <226c0702-6239-4974-aeb0-24ad1bed460d@roeck-us.net>
 <20261214-sp5100-tco-sleep-v2-8f1d4a70@empyreal.works>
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
Date: Mon, 14 Dec 2026 20:12:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: sp5100_tco: sp5100_tco_reenable() unconditionally
  sets WDT_TMREN
--

commit 420c0555b27dad2cf10a13cb7a34b661dba34685
Author: Andrei Rusu de Castro <arc@empyreal.works>

watchdog: sp5100_tco: stop active timer across system sleep

This commit adds system-sleep suspend and resume callbacks to sp5100_tco to
stop an active watchdog across sleep and re-enable and restore the watchdog
hardware on wake.

> diff --git a/drivers/watchdog/sp5100_tco.c b/drivers/watchdog/sp5100_tco.c
> index 88f38a3e40213..abdbeba93c7aa 100644
> --- a/drivers/watchdog/sp5100_tco.c
> +++ b/drivers/watchdog/sp5100_tco.c

[ ... ]

> +static int sp5100_tco_reenable(struct device *dev, struct sp5100_tco *tc=
o)
> +{
> +	int ret =3D 0;
> +	u8 val;
> +
> +	if (tco->tco_reg_layout =3D=3D efch_mmio)
> +		return sp5100_tco_reenable_mmio(dev);
> +
> +	if (!request_muxed_region(SP5100_IO_PM_INDEX_REG,
> +				  SP5100_PM_IOPORTS_SIZE, "sp5100_tco")) {
> +		dev_err(dev, "I/O address 0x%04x already in use\n",
> +			SP5100_IO_PM_INDEX_REG);
> +		return -EBUSY;
> +	}
> +
> +	if (tco->tco_reg_layout =3D=3D efch) {
> +		val =3D sp5100_tco_read_pm_reg8(EFCH_PM_DECODEEN);
> +		if (!(val & EFCH_PM_DECODEEN_WDT_TMREN))
> +			sp5100_tco_update_pm_reg8(EFCH_PM_DECODEEN, 0xff,
> +						  EFCH_PM_DECODEEN_WDT_TMREN);
> +
> +		val =3D sp5100_tco_read_pm_reg8(EFCH_PM_DECODEEN);
> +		if (!(val & EFCH_PM_DECODEEN_WDT_TMREN)) {
> +			dev_err(dev, "Failed to enable the timer\n");
> +			ret =3D -EFAULT;
> +			goto out;
> +		}
> +	}
> +
> +	tco_timer_enable(tco);

[Severity: Medium]
Should sp5100_tco_reenable() set and require EFCH_PM_DECODEEN_WDT_TMREN
unconditionally on all efch devices?

In sp5100_tco_setupdevice(), efch systems where firmware leaves
EFCH_PM_DECODEEN_WDT_TMREN clear fall back to the ACPI MMIO alias
(0xfed80b00) without setting that bit, except when the HP t630 DMI quirk
matches.

Commit b4683ae48a6c ("watchdog: sp5100_tco: Enable the timer on HP t630 Thin
Client") kept that restriction because EFCH_PM_DECODEEN_WDT_TMREN enables
FCH decoding at 0xfeb00000, where firmware can place another PCI device BAR.

On resume, setting EFCH_PM_DECODEEN_WDT_TMREN on non-quirked efch systems
either enables decoding at unreserved 0xfeb00000 or, if the bit stays clear,
aborts resume with -EFAULT before tco_timer_enable() and leaves an active
watchdog stopped on wake.

Recording during probe whether EFCH_PM_DECODEEN_WDT_TMREN is needed (when
EFCH_PM_WDT_ADDR is used or the DMI quirk matched) and only restoring it on
resume in those cases would match probe behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-sp5100-tco=
-sleep-v2-8f1d4a70@empyreal.works?part=3D1
